@echo off
setlocal
rem ---------------------------------------------------------------------------
rem  Patch_ForeverCombatText.bat
rem  Run from:  ...\Interface\AddOns\ForeverCombatText_CustomFonts
rem  Patches:   ...\Interface\AddOns\ForeverCombatText\Core.lua
rem  Pass /nopause to skip the final "press any key" prompt.
rem ---------------------------------------------------------------------------
set "SCRIPT_FILE=%~f0"
set "SCRIPT_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:SCRIPT_FILE); $m='#'+'#PS_CODE'+'#'+'#'; $i=$t.LastIndexOf($m); if($i -lt 0){Write-Host '[ERROR] Embedded script not found.' -ForegroundColor Red; exit 1}; Invoke-Expression $t.Substring($i)"
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="0" (echo Finished: no errors.) else (echo Finished WITH ERRORS - exit code %RC%. Core.lua was not modified.)
if /i not "%~1"=="/nopause" pause
exit /b %RC%
##PS_CODE##
$ErrorActionPreference = 'Stop'
function Fail($m) { Write-Host "[ERROR] $m" -ForegroundColor Red; exit 1 }
function Warn($m) { Write-Host "[WARN]  $m" -ForegroundColor Yellow }
function Info($m) { Write-Host "[INFO]  $m" }
function Ok($m)   { Write-Host "[OK]    $m" -ForegroundColor Green }

$insertText = '_G.ForeverCombatText = addon'
$reInsert   = '^\s*_G\.ForeverCombatText\s*=\s*addon\s*$'
$reDecl     = '^(\s*)local fontPaths = \{(\s*)$'
$reReturn   = '^(\s*)return fontPaths\[self\.db\.fontFace\] or STANDARD_TEXT_FONT(\s*)$'
$reDeclNew  = '^\s*addon\.fontPaths\s*=\s*\{'
$reRetNew   = 'return\s+addon\.fontPaths\[self\.db\.fontFace\]'

# ---- locate folders and file ------------------------------------------------
$scriptDir = $env:SCRIPT_DIR.TrimEnd('\')
$addonsDir = Split-Path -Parent $scriptDir
if ((Split-Path -Leaf $scriptDir) -ne 'ForeverCombatText_CustomFonts') {
    Warn "This script is running from '$scriptDir', not from a folder named 'ForeverCombatText_CustomFonts'."
}
if ((Split-Path -Leaf $addonsDir) -ne 'AddOns') {
    Warn "The parent folder is '$addonsDir', which is not named 'AddOns'."
}
$targetDir = Join-Path $addonsDir 'ForeverCombatText'
$core      = Join-Path $targetDir 'Core.lua'
Info "Target file: $core"

if (-not (Test-Path -LiteralPath $targetDir -PathType Container)) {
    Fail "Folder not found: $targetDir`n        Is ForeverCombatText installed next to ForeverCombatText_CustomFonts?"
}
if (-not (Test-Path -LiteralPath $core -PathType Leaf)) {
    Fail "File not found: $core"
}

# ---- read file (keep BOM / line endings exactly as they are) ------------------
try { $bytes = [IO.File]::ReadAllBytes($core) }
catch { Fail "Cannot read Core.lua: $($_.Exception.Message)" }
if ($bytes.Length -eq 0) { Fail 'Core.lua is empty.' }

$hasBom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
$offset = 0; if ($hasBom) { $offset = 3 }
$strictUtf8 = New-Object System.Text.UTF8Encoding($false, $true)
try { $text = $strictUtf8.GetString($bytes, $offset, $bytes.Length - $offset) }
catch { Fail 'Core.lua is not valid UTF-8. Aborting so the file is not corrupted.' }

$lines = New-Object 'System.Collections.Generic.List[string]'
$lines.AddRange([string[]]($text -split "`n"))
$cr = ''; if ($lines[0].EndsWith("`r")) { $cr = "`r" }
Info ("Read {0} lines ({1} line endings)." -f $lines.Count, $(if ($cr) { 'Windows CRLF' } else { 'Unix LF' }))

# ---- already patched? --------------------------------------------------------
$hasInsert = @($lines | Where-Object { $_ -match $reInsert }).Count
$hasDecl   = @($lines | Where-Object { $_ -match $reDeclNew }).Count
$hasRet    = @($lines | Where-Object { $_ -match $reRetNew }).Count
if ($hasInsert -gt 0 -and $hasDecl -gt 0 -and $hasRet -gt 0) {
    Warn 'Core.lua already contains all three changes. Nothing to do.'
    exit 0
}
if ($hasInsert -gt 0 -or $hasDecl -gt 0 -or $hasRet -gt 0) {
    Fail ("Core.lua is only PARTLY patched (insert: {0}, addon.fontPaths declaration: {1}, addon.fontPaths lookup: {2}).`n        Restore the original Core.lua (or a .bak copy) and run this again." -f $hasInsert, $hasDecl, $hasRet)
}

# ---- find the lines to change by their text (line numbers do not matter) ---------
if ($lines.Count -lt 2) { Fail "Core.lua has only $($lines.Count) line(s); cannot insert below line 2." }

$declIdx = @(); $retIdx = @()
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match $reDecl)   { $declIdx += $i }
    if ($lines[$i] -match $reReturn) { $retIdx  += $i }
}
if ($declIdx.Count -eq 0) {
    Fail "Could not find the line 'local fontPaths = {' in Core.lua. The addon version may differ; nothing was changed."
}
if ($declIdx.Count -gt 1) {
    Fail ("Found 'local fontPaths = {{' on {0} lines ({1}). Not sure which to change; nothing was changed." -f $declIdx.Count, (($declIdx | ForEach-Object { $_ + 1 }) -join ', '))
}
if ($retIdx.Count -eq 0) {
    Fail "Could not find the line 'return fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT' in Core.lua. The addon version may differ; nothing was changed."
}
if ($retIdx.Count -gt 1) {
    Fail ("Found 'return fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT' on {0} lines ({1}). Not sure which to change; nothing was changed." -f $retIdx.Count, (($retIdx | ForEach-Object { $_ + 1 }) -join ', '))
}
$declAt = $declIdx[0]; $retAt = $retIdx[0]
# index of each line after the new line has been inserted at index 2
$declNew = $declAt; if ($declAt -ge 2) { $declNew++ }
$retNew  = $retAt;  if ($retAt  -ge 2) { $retNew++ }
$mDecl = [regex]::Match($lines[$declAt], $reDecl)
$mRet  = [regex]::Match($lines[$retAt],  $reReturn)
Info ("Found 'local fontPaths = {{' on line {0}." -f ($declAt + 1))
Info ("Found 'return fontPaths[...]' on line {0}." -f ($retAt + 1))
if (($lines[0] + $lines[1]) -notmatch '\baddon\b') {
    Warn "Lines 1-2 do not mention 'addon'. '$insertText' needs 'addon' to be defined by then, or it will assign nil."
}

# other uses of the bare local name would break once the local no longer exists
for ($i = 0; $i -lt $lines.Count; $i++) {
    $n = $i + 1
    if ($i -eq $declAt -or $i -eq $retAt) { continue }
    if ($lines[$i] -match '(?<![\w.])fontPaths\b') {
        Warn ("Line {0} still uses the bare name 'fontPaths': {1}" -f $n, $lines[$i].Trim())
    }
}

# ---- apply (replacements first, then the insert below line 2) -----------------------
$lines[$declAt] = $mDecl.Groups[1].Value + 'addon.fontPaths = {' + $mDecl.Groups[2].Value
$lines[$retAt]  = $mRet.Groups[1].Value + 'return addon.fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT' + $mRet.Groups[2].Value
$lines.Insert(2, $insertText + $cr)

$body = (New-Object System.Text.UTF8Encoding($false)).GetBytes([string]::Join("`n", $lines))
if ($hasBom) { $out = [byte[]](0xEF, 0xBB, 0xBF) + $body } else { $out = $body }

# ---- write to a temp file, verify it, back up, then swap it in ---------------------
$tmp = "$core.new"
try { [IO.File]::WriteAllBytes($tmp, $out) }
catch { Fail "Cannot write temporary file '$tmp': $($_.Exception.Message)`n        Check folder permissions (try running as administrator)." }

try {
    $chk = New-Object 'System.Collections.Generic.List[string]'
    $chk.AddRange([string[]]($strictUtf8.GetString([IO.File]::ReadAllBytes($tmp), $offset, $out.Length - $offset) -split "`n"))
    $okInsert = ($chk[2] -match $reInsert)
    $okDecl   = ($chk[$declNew] -match $reDeclNew)
    $okRet    = ($chk[$retNew] -match $reRetNew)
    if (-not ($okInsert -and $okDecl -and $okRet -and $chk.Count -eq $lines.Count)) {
        Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
        Fail 'Verification of the patched copy failed. Core.lua was not modified.'
    }
} catch {
    Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
    Fail "Verification failed: $($_.Exception.Message)"
}

$bak = "$core.bak"
if (Test-Path -LiteralPath $bak) { $bak = "$core.bak_" + (Get-Date -Format 'yyyyMMdd_HHmmss') }
try {
    Copy-Item -LiteralPath $core -Destination $bak
    Ok "Backup created: $bak"
} catch {
    Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
    Fail "Cannot create backup: $($_.Exception.Message)`n        Core.lua was not modified."
}

try { Move-Item -LiteralPath $tmp -Destination $core -Force }
catch {
    Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
    Fail "Cannot replace Core.lua: $($_.Exception.Message)`n        The file may be read-only or locked (close WoW) or need administrator rights. Core.lua was not modified."
}

Ok 'Line 3: inserted  _G.ForeverCombatText = addon   (new line below line 2)'
Ok ("Line {0}: local fontPaths = {{  ->  addon.fontPaths = {{   (now line {1})" -f ($declAt + 1), ($declNew + 1))
Ok ("Line {0}: return fontPaths[...]  ->  return addon.fontPaths[...]   (now line {1})" -f ($retAt + 1), ($retNew + 1))
Ok 'Core.lua patched successfully.'
exit 0
