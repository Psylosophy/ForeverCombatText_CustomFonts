local ADDON_NAME = ...
local DEFAULT_FONT_DIR = "Interface\\AddOns\\ForeverCombatText_CustomFonts\\Fonts\\"

local PRESET_FONTS = {
	{ key = "audiowide", label = "Audiowide", path = DEFAULT_FONT_DIR .. "Audiowide-Regular.ttf" },
    { key = "alfaslabone", label = "Alfa Slab One", path = DEFAULT_FONT_DIR .. "AlfaSlabOne-Regular.ttf" },
	{ key = "anton", label = "Anton", path = DEFAULT_FONT_DIR .. "Anton.ttf" },
    { key = "bangers", label = "Bangers", path = DEFAULT_FONT_DIR .. "Bangers-Regular.ttf" },
	{ key = "bebasnue", label = "Bebas Neue", path = DEFAULT_FONT_DIR .. "BebasNeue-Regular.ttf" },
    { key = "bignoodletitling", label = "Big Noodle Titling", path = DEFAULT_FONT_DIR .. "big_noodle_titling.ttf" },
    { key = "bignoodletitlingoblique", label = "Big Noodle Titling Oblique", path = DEFAULT_FONT_DIR .. "big_noodle_titling_oblique.ttf" },
	{ key = "chopsic", label = "Chopsic", path = DEFAULT_FONT_DIR .. "Chopsic.ttf" },
	{ key = "chakrapetchbold", label = "Chakra Petch Bold", path = DEFAULT_FONT_DIR .. "ChakraPetch-Bold.ttf" },
	{ key = "cloisterblack", label = "Cloister Black", path = DEFAULT_FONT_DIR .. "CloisterBlack.ttf" },
	{ key = "cinzelbold", label = "Cinzel Bold", path = DEFAULT_FONT_DIR .. "Cinzel-Bold.ttf" },
    { key = "diediedie", label = "DIE DIE DIE", path = DEFAULT_FONT_DIR .. "diediedie.ttf" },
    { key = "expressway", label = "Expressway", path = DEFAULT_FONT_DIR .. "expressway.ttf" },
    { key = "homespun", label = "Homespun", path = DEFAULT_FONT_DIR .. "homespun.ttf" },
    { key = "lifecraft", label = "LifeCraft", path = DEFAULT_FONT_DIR .. "LifeCraft_Font.ttf" },
	{ key = "medievalsharpbold", label = "Medieval Sharp Bold", path = DEFAULT_FONT_DIR .. "MedievalSharp-Bold.ttf" },
	{ key = "onepiece", label = "One Piece", path = DEFAULT_FONT_DIR .. "onepiecefont.ttf" },
    { key = "pepsi", label = "PEPSI", path = DEFAULT_FONT_DIR .. "PEPSI_pl.ttf" },
    { key = "pftempestaseven", label = "PF Tempesta Seven", path = DEFAULT_FONT_DIR .. "pf_tempesta_seven.ttf" },
	{ key = "pirataone", label = "Pirata One", path = DEFAULT_FONT_DIR .. "PirataOne-Regular.ttf" },
    { key = "prototype", label = "Prototype", path = DEFAULT_FONT_DIR .. "Prototype.ttf" },
	{ key = "readway", label = "Readway", path = DEFAULT_FONT_DIR .. "readway-regular.ttf" },
    { key = "righteous", label = "Righteous", path = DEFAULT_FONT_DIR .. "Righteous-Regular.ttf" },
    { key = "robotobold", label = "Roboto Bold", path = DEFAULT_FONT_DIR .. "Roboto-Bold.ttf" },
	{ key = "speedrush", label = "Speed Rush", path = DEFAULT_FONT_DIR .. "Speed-Rush-Regular.ttf" },
	{ key = "Uncial Antiqua", label = "Uncial Antiqua", path = DEFAULT_FONT_DIR .. "UncialAntiqua-Regular.ttf" },
    { key = "visitor", label = "Visitor", path = DEFAULT_FONT_DIR .. "visitor1.ttf" },
    { key = "zerocool", label = "Zero Cool", path = DEFAULT_FONT_DIR .. "ZeroCool.ttf" },
	{ key = "oldlondon", label = "Old London", path = DEFAULT_FONT_DIR .. "OldLondon.ttf" },
	{ key = "sanguinefrost", label = "Sanguine Frost", path = DEFAULT_FONT_DIR .. "SanguineFrost.ttf" },
	{ key = "almendraregular", label = "Almendra Regular", path = DEFAULT_FONT_DIR .. "Almendra-Regular.ttf" },
	{ key = "almendrabold", label = "Almendra Bold", path = DEFAULT_FONT_DIR .. "Almendra-Bold.ttf" },
	{ key = "germaniaone", label = "Germania One", path = DEFAULT_FONT_DIR .. "GermaniaOne-Regular.ttf" },
	{ key = "grenzegotisch", label = "Grenze Gotisch", path = DEFAULT_FONT_DIR .. "GrenzeGotisch-VariableFont_wght.ttf" },
	{ key = "metalmania", label = "MetalMania", path = DEFAULT_FONT_DIR .. "MetalMania-Regular.ttf" },
	{ key = "newrocker", label = "New Rocker", path = DEFAULT_FONT_DIR .. "NewRocker-Regular.ttf" },
	{ key = "unifrakturmaguntia", label = "Unifraktur Maguntia", path = DEFAULT_FONT_DIR .. "UnifrakturMaguntia-Regular.ttf" },
	{ key = "blackmustang", label = "Black Mustang", path = DEFAULT_FONT_DIR .. "BlackMustang.ttf" },
	{ key = "fightingspirit2", label = "Fighting Spirit", path = DEFAULT_FONT_DIR .. "FightingSpirit2.otf" },
	{ key = "fightingspirit2bold", label = "Fighting Spirit Bold", path = DEFAULT_FONT_DIR .. "FightingSpirit2bold.otf" },
	{ key = "supersquad", label = "Super Squad", path = DEFAULT_FONT_DIR .. "SuperSquad.ttf" },
	{ key = "oups", label = "Oups", path = DEFAULT_FONT_DIR .. "Oups.ttf" },
	{ key = "oupsclean", label = "Oups Clean", path = DEFAULT_FONT_DIR .. "Oups_Clean.ttf" },
	{ key = "oupsoutline", label = "Oups Outline", path = DEFAULT_FONT_DIR .. "Oups_Outline.ttf" },
	{ key = "badabboom", label = "BADABBOOM", path = DEFAULT_FONT_DIR .. "BADABBOOM.ttf" },
	{ key = "helpme", label = "Help Me", path = DEFAULT_FONT_DIR .. "HelpMe.ttf" },
	{ key = "sectar", label = "Sectar", path = DEFAULT_FONT_DIR .. "Sectar.ttf" },
	{ key = "sectarblack", label = "Sectar Black", path = DEFAULT_FONT_DIR .. "Sectar_SP_Back.ttf" },
	{ key = "moonstar", label = "Moonstar", path = DEFAULT_FONT_DIR .. "Moonstar.ttf" },
	{ key = "revamped", label = "Revamped", path = DEFAULT_FONT_DIR .. "Revamped.ttf" },
	{ key = "elegant", label = "Elegant", path = DEFAULT_FONT_DIR .. "ELEGANT.ttf" },
	{ key = "harrypotter", label = "Harry Potter", path = DEFAULT_FONT_DIR .. "HarryPotter.ttf" },
	{ key = "lumos", label = "Lumos", path = DEFAULT_FONT_DIR .. "Lumos.ttf" },
	{ key = "highjersey", label = "High Jersey", path = DEFAULT_FONT_DIR .. "HighJersey.ttf" },
	{ key = "theorientalsilence", label = "The Oriental Silence", path = DEFAULT_FONT_DIR .. "TheOrientalSilence.ttf" },
	{ key = "bubblegun", label = "Bubblegun", path = DEFAULT_FONT_DIR .. "bubblegun.ttf" },
	{ key = "goodbrush", label = "Good Brush", path = DEFAULT_FONT_DIR .. "GoodBrush.ttf" },

}

local customFontPaths = {}
local hookedGetFontPath = false
local uiFrame
local debugWindow = nil
local debugLogLines = {}
local debugEditBox = nil
local fontsAreLoaded = false
local RefreshListFunc = nil

local function PrintChat(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff00ccffForever Combat Text (Fonts):|r " .. tostring(msg))
end

local function EnsureDB()
    if not _G.ForeverCombatTextCustomFontsDB then
        _G.ForeverCombatTextCustomFontsDB = { fonts = {}, debugMode = false, seeded = false }
    end
    local db = _G.ForeverCombatTextCustomFontsDB
    if type(db.fonts) ~= "table" then
        db.fonts = {}
    end
    if db.debugMode == nil then
        db.debugMode = false
    end
    return db
end

local function UpdateDebugWindowDisplay()
    if not debugEditBox then return end
    if #debugLogLines > 200 then
        table.remove(debugLogLines, 1)
    end
    debugEditBox:SetText(table.concat(debugLogLines, "\n"))
    debugEditBox:SetCursorPosition(debugEditBox:GetNumLetters())
end

local function PrintDebug(msg)
    local timestamp = date("%H:%M:%S")
    local formatted = string.format("[%s] %s", timestamp, tostring(msg))
    table.insert(debugLogLines, formatted)
    UpdateDebugWindowDisplay()

    local db = EnsureDB()
    if db.debugMode == true then
        DEFAULT_CHAT_FRAME:AddMessage("|cff00ffcc[FCT Fonts Debug]:|r " .. tostring(msg))
    end
end

local function NormalizePath(input)
    local path = strtrim(input or "")
    if path == "" then return "" end
    if not path:find("\\") and not path:find("/") then
        path = DEFAULT_FONT_DIR .. path
    else
        path = path:gsub("/", "\\")
    end
    return path
end

local function MakeKey(label)
    local key = label:lower():gsub("[^a-z0-9]", "")
    if key == "" then
        key = "customfont" .. tostring(time())
    end
    return key
end

-- "Interface\AddOns\...\Fonts\Anton.ttf" -> "Anton.ttf" (keeps status messages short).
local function FileName(path)
    path = path or ""
    return path:match("[^\\/]+$") or path
end

local function SamePath(a, b)
    if not a or not b then return false end
    return (a:lower():gsub("/", "\\")) == (b:lower():gsub("/", "\\"))
end

-- FontString:SetFont() silently fails (returns false) for custom addon fonts on
-- this client, but a Font object (CreateFont) accepts the same file. Every custom
-- font is therefore loaded into a Font object and applied via SetFontObject().
local fontObjectCache = {}

local function GetCustomFontObject(path, size)
    if not path or path == "" then return nil, "empty path" end
    size = size or 22
    local cacheKey = path:lower() .. "|" .. size
    if fontObjectCache[cacheKey] then return fontObjectCache[cacheKey] end

    local name = "FCTCustomFontObj" .. (path:gsub("[^%w]", "")) .. size
    local obj = _G[name] or CreateFont(name)
    local called, ret = pcall(obj.SetFont, obj, path, size, "OUTLINE")
    if not called then return nil, tostring(ret) end
    if not SamePath(obj:GetFont(), path) then
        return nil, string.format("client did not accept the font file (SetFont returned %s)", tostring(ret))
    end
    fontObjectCache[cacheKey] = obj
    return obj
end

local function TestFontPath(path)
    local obj, err = GetCustomFontObject(path, 22)
    if obj then return true end
    return false, err
end
local function GetFCTInstance()
    if _G.ForeverCombatText then return _G.ForeverCombatText end
    for _, v in pairs(_G) do
        if type(v) == "table" and type(v.fontOptions) == "table" and type(v.GetFontPath) == "function" then
            _G.ForeverCombatText = v
            return v
        end
    end
    return nil
end

local function RegisterWithFCT(key, label, path)
    local FCT = GetFCTInstance()
    if not FCT then
        PrintDebug("WARNING: ForeverCombatText instance not found yet.")
        return false
    end

    customFontPaths[key] = path
    PrintDebug(string.format("-> Registering font to FCT dropdown: Key='%s', Label='%s', Path='%s'", key, label, path))

    if type(FCT.fontOptions) == "table" then
        local found = false
        for _, opt in ipairs(FCT.fontOptions) do
            if opt.key == key then
                opt.label = label
                found = true
                break
            end
        end
        if not found then
            table.insert(FCT.fontOptions, { key = key, label = label })
            PrintDebug("   [Success] Injected '" .. key .. "' into FCT.fontOptions table.")
        end
    else
        PrintDebug("   [WARNING] FCT.fontOptions table is missing!")
    end

    if not hookedGetFontPath and type(FCT.GetFontPath) == "function" then
        local origGetFontPath = FCT.GetFontPath
        FCT.GetFontPath = function(self)
            local selectedKey = self.db and self.db.fontFace
            if selectedKey and customFontPaths[selectedKey] then
                return customFontPaths[selectedKey]
            end
            return origGetFontPath(self)
        end
        hookedGetFontPath = true
        PrintDebug("-> Successfully hooked ForeverCombatText:GetFontPath().")
    end

    return true
end

-- Keeps the saved font list alphabetical (case-insensitive by display name).
-- Sorts in place, so existing references to entries stay valid.
local function SortFonts(db)
    table.sort(db.fonts, function(a, b)
        local la, lb = (a.label or ""):lower(), (b.label or ""):lower()
        if la ~= lb then return la < lb end
        return (a.key or "") < (b.key or "")
    end)
end

-- Presets that shipped before preset tracking existed (v0.1.0 / v0.1.1). Used to
-- migrate old saved lists without re-adding presets the user already removed.
local LEGACY_PRESET_KEYS = {
    "alfaslabone", "bignoodletitling", "bignoodletitlingoblique",
    "pepsi", "righteous", "zerocool",
}

-- Adds any preset the user has never been offered before. A preset is "offered"
-- once, then tracked in db.knownPresets, so removing one stays permanent and
-- newly shipped presets still show up automatically. Returns how many were added.
local function SyncPresets(db)
    if type(db.knownPresets) ~= "table" then
        db.knownPresets = {}
        if db.seeded and #db.fonts > 0 then
            for _, key in ipairs(LEGACY_PRESET_KEYS) do
                db.knownPresets[key] = true
            end
        end
    end

    local added = 0
    for _, preset in ipairs(PRESET_FONTS) do
        if not db.knownPresets[preset.key] then
            local exists = false
            for _, entry in ipairs(db.fonts) do
                if entry.key == preset.key
                    or (entry.path and entry.path:lower() == preset.path:lower())
                    or (entry.label and entry.label:lower() == preset.label:lower()) then
                    exists = true
                    break
                end
            end
            if not exists then
                table.insert(db.fonts, { key = preset.key, label = preset.label, path = preset.path })
                added = added + 1
            end
            db.knownPresets[preset.key] = true
        end
    end

    db.seeded = true
    return added
end

local function LoadAllSavedFonts()
    if fontsAreLoaded then return end
    local db = EnsureDB()

    local added = SyncPresets(db)
    SortFonts(db)
    if added > 0 then
        PrintChat(string.format("Added %d new preset font%s to your list.", added, added == 1 and "" or "s"))
    end

    for _, entry in ipairs(db.fonts) do
        customFontPaths[entry.key] = entry.path
        RegisterWithFCT(entry.key, entry.label, entry.path)
    end

    fontsAreLoaded = true
end

--------------------------------------------------------------------------------
-- Popup Confirmation Dialog for Reset
--------------------------------------------------------------------------------
StaticPopupDialogs["FCT_CUSTOM_FONTS_RESET_CONFIRM"] = {
    text = "Are you sure you want to reset your custom fonts list back to the default presets?",
    button1 = "Yes",
    button2 = "No",
    OnAccept = function()
        local currentDb = EnsureDB()
        currentDb.fonts = {}
        for _, preset in ipairs(PRESET_FONTS) do
            table.insert(currentDb.fonts, {
                key = preset.key,
                label = preset.label,
                path = preset.path,
            })
        end
        SortFonts(currentDb)
        currentDb.seeded = true
        currentDb.knownPresets = {}
        for _, preset in ipairs(PRESET_FONTS) do
            currentDb.knownPresets[preset.key] = true
        end

        customFontPaths = {}
        for _, entry in ipairs(currentDb.fonts) do
            customFontPaths[entry.key] = entry.path
            RegisterWithFCT(entry.key, entry.label, entry.path)
        end

        if RefreshListFunc then
            RefreshListFunc()
        end
        PrintChat("Reset custom fonts list back to default presets.")
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
}

--------------------------------------------------------------------------------
-- Debug Console Window
--------------------------------------------------------------------------------
local function CreateDebugWindow()
    if debugWindow then return debugWindow end

    local win = CreateFrame("Frame", "FCTCustomFontsDebugWin", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(650, 400)
    win:SetPoint("CENTER", 50, -50)
    win:SetMovable(true)
    win:SetClampedToScreen(true)
    win:EnableMouse(true)
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", win.StartMoving)
    win:SetScript("OnDragStop", win.StopMovingOrSizing)
    win:SetFrameStrata("FULLSCREEN_DIALOG")
    win:Hide()

    win.TitleText:SetText("Forever Combat Text - Debug Console")

    local scrollArea = CreateFrame("ScrollFrame", "FCTFontsDebugScroll", win, "UIPanelScrollFrameTemplate")
    scrollArea:SetPoint("TOPLEFT", win, "TOPLEFT", 12, -32)
    scrollArea:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -30, 42)

    local editBox = CreateFrame("EditBox", nil, scrollArea)
    editBox:SetMultiLine(true)
    editBox:SetMaxLetters(99999)
    editBox:EnableMouse(true)
    editBox:SetAutoFocus(false)
    editBox:SetFontObject("GameFontHighlightSmall")
    editBox:SetWidth(590)
    editBox:SetScript("OnEscapePressed", function() win:Hide() end)

    scrollArea:SetScrollChild(editBox)
    debugEditBox = editBox

    local clearBtn = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
    clearBtn:SetSize(90, 22)
    clearBtn:SetPoint("BOTTOMLEFT", win, "BOTTOMLEFT", 12, 12)
    clearBtn:SetText("Clear Log")
    clearBtn:SetScript("OnClick", function()
        debugLogLines = {}
        UpdateDebugWindowDisplay()
    end)

    debugWindow = win
    return win
end

--------------------------------------------------------------------------------
-- In-Game Manager UI (/fctfonts)
--------------------------------------------------------------------------------
local function CreateManagerUI()
    if uiFrame then return uiFrame end

    -- Layout constants. Everything inside the window is sized from these so
    -- nothing can be wider than the window itself.
    local FRAME_WIDTH = 560
    local FRAME_HEIGHT = 620
    local PADDING = 18
    local CONTENT_WIDTH = FRAME_WIDTH - PADDING * 2      -- 524
    -- UIPanelScrollFrameTemplate draws its scrollbar OUTSIDE the scroll frame's
    -- right edge, so the scroll frame must stop short to keep the bar in the window.
    local SCROLLBAR_SPACE = 26
    local LIST_WIDTH = CONTENT_WIDTH - SCROLLBAR_SPACE   -- 498
    local ROW_HEIGHT = 26
    local ROW_SPACING = 28
    local SCROLL_STEP = ROW_SPACING * 2                  -- two rows per wheel notch

    local f = CreateFrame("Frame", "FCTCustomFontsFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(FRAME_WIDTH, FRAME_HEIGHT)
    f:SetPoint("CENTER")
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetFrameStrata("DIALOG")
    f:Hide()

    f.TitleText:SetText("Forever Combat Text — Custom Font Manager")

    local function SetTooltip(btn, text)
        btn:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(text, 1, 1, 1, 1, true)
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
    end

    local debugCheckbox = CreateFrame("CheckButton", "FCTFontsDebugCheck", f, "InterfaceOptionsCheckButtonTemplate")
    debugCheckbox:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -32)
    debugCheckbox.Text:SetText("Debug Mode")
    SetTooltip(debugCheckbox, "Enables or disables verbose debug console logging and chat outputs.")

    local function SyncCheckbox()
        local currentDb = EnsureDB()
        debugCheckbox:SetChecked(currentDb.debugMode == true)
    end
    SyncCheckbox()

    debugCheckbox:SetScript("OnClick", function(self)
        local currentDb = EnsureDB()
        currentDb.debugMode = self:GetChecked() and true or false
        PrintChat("Debug mode " .. (currentDb.debugMode and "|cff33ff59ENABLED|r" or "|cffff4444DISABLED|r"))
    end)

    local debugWinBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    debugWinBtn:SetSize(65, 22)
    debugWinBtn:SetPoint("LEFT", debugCheckbox.Text, "RIGHT", 15, 0)
    debugWinBtn:SetText("Logs")
    SetTooltip(debugWinBtn, "Opens the Debug Console window to view recorded diagnostic logs.")
    debugWinBtn:SetScript("OnClick", function()
        local win = CreateDebugWindow()
        if win:IsShown() then win:Hide() else win:Show(); UpdateDebugWindowDisplay() end
    end)

    local nameLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    nameLabel:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -62)
    nameLabel:SetText("Display Name:")

    local nameBox = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
    nameBox:SetSize(190, 22)
    nameBox:SetPoint("TOPLEFT", nameLabel, "BOTTOMLEFT", 4, -4)
    nameBox:SetAutoFocus(false)

    local pathLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    pathLabel:SetPoint("TOPLEFT", nameLabel, "TOPLEFT", 210, 0)
    pathLabel:SetText("Font Filename (in Fonts\\ folder):")

    local pathBox = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
    pathBox:SetSize(280, 22)
    pathBox:SetPoint("TOPLEFT", pathLabel, "BOTTOMLEFT", 4, -4)
    pathBox:SetAutoFocus(false)

    -- Fixed width and height: long messages wrap onto a second line (and are
    -- truncated after that) instead of running off the right edge of the window
    -- or pushing the preview box and list down.
    local statusText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusText:SetPoint("TOPLEFT", nameBox, "BOTTOMLEFT", -4, -8)
    statusText:SetSize(CONTENT_WIDTH, 26)
    statusText:SetJustifyH("LEFT")
    statusText:SetJustifyV("TOP")
    statusText:SetWordWrap(true)
    if statusText.SetMaxLines then statusText:SetMaxLines(2) end
    statusText:SetTextColor(0.7, 0.7, 0.7)
    statusText:SetText("Note: Reload UI after adding a new .ttf file before registering, or it will fail!")

    local previewBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    previewBg:SetSize(CONTENT_WIDTH, 75)
    previewBg:SetPoint("TOPLEFT", statusText, "BOTTOMLEFT", 0, -8)
    previewBg:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })

    local previewTitle = previewBg:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    previewTitle:SetPoint("TOPLEFT", previewBg, "TOPLEFT", 10, -6)
    previewTitle:SetText("Live Number Preview: None Selected")

    -- Created without a template layer to allow raw custom font file rendering
    local previewSample = previewBg:CreateFontString(nil, "OVERLAY")
    previewSample:SetPoint("CENTER", previewBg, "CENTER", 0, -4)
    previewSample:SetFont(STANDARD_TEXT_FONT, 22, "OUTLINE")
    previewSample:SetText("|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r")

    local selectedEntry = nil
    local RefreshList -- forward declaration
    local ScrollToEntry -- forward declaration

    local listLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    listLabel:SetPoint("TOPLEFT", previewBg, "BOTTOMLEFT", 2, -8)
    listLabel:SetText("Registered Custom Fonts (Click to Preview):")

    -- Bottom Action Buttons Setup
    local addBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    addBtn:SetSize(85, 24)
    addBtn:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 18, 14)
    addBtn:SetText("Register")
    SetTooltip(addBtn, "Registers a new custom font using the specified Display Name and Filename.")

    local renameBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    renameBtn:SetSize(75, 24)
    renameBtn:SetPoint("LEFT", addBtn, "RIGHT", 4, 0)
    renameBtn:SetText("Rename")
    renameBtn:Disable()
    SetTooltip(renameBtn, "Renames the Display Name and updates the key of the selected font.")

    local applyBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    applyBtn:SetSize(75, 24)
    applyBtn:SetPoint("LEFT", renameBtn, "RIGHT", 4, 0)
    applyBtn:SetText("Apply")
    applyBtn:Disable()
    SetTooltip(applyBtn, "Applies the currently selected custom font to Forever Combat Text.")

    local resetBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    resetBtn:SetSize(75, 24)
    resetBtn:SetPoint("LEFT", applyBtn, "RIGHT", 4, 0)
    resetBtn:SetText("Reset")
    SetTooltip(resetBtn, "Resets the font list back to default presets via a confirmation popup.")
    resetBtn:SetScript("OnClick", function()
        StaticPopup_Show("FCT_CUSTOM_FONTS_RESET_CONFIRM")
    end)

    local reloadBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    reloadBtn:SetSize(75, 24)
    reloadBtn:SetPoint("LEFT", resetBtn, "RIGHT", 4, 0)
    reloadBtn:SetText("Reload UI")
    SetTooltip(reloadBtn, "Reloads the user interface (/reload). Essential after adding .ttf files.")
    reloadBtn:SetScript("OnClick", function()
        ReloadUI()
    end)

    local infoText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    infoText:SetPoint("BOTTOMLEFT", addBtn, "TOPLEFT", 2, 6)
    infoText:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -18, 6)
    infoText:SetJustifyH("LEFT")
    infoText:SetTextColor(0.9, 0.8, 0.3)
    infoText:SetText("Tip: Target an enemy with nameplates on, select a font, then click Apply.")

    -- The scroll frame stops SCROLLBAR_SPACE short of the right padding so its
    -- scrollbar sits inside the window, and its bottom stays above the tip text
    -- (the old -4 offset made the list overlap it).
    local scrollFrame = CreateFrame("ScrollFrame", "FCTCustomFontsScroll", f, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", listLabel, "BOTTOMLEFT", -2, -6)
    scrollFrame:SetPoint("BOTTOMRIGHT", infoText, "TOPRIGHT", -SCROLLBAR_SPACE, 6)

    local scrollBar = scrollFrame.ScrollBar or _G["FCTCustomFontsScrollScrollBar"]
    if scrollBar then
        -- The template's default step is half the visible height, which jumps
        -- most of the list in one notch. Use a fixed, row-based step instead
        -- (also used by the scrollbar's up/down arrows).
        scrollBar.scrollStep = SCROLL_STEP
    end

    local function SetScrollOffset(offset)
        local maxScroll = scrollFrame:GetVerticalScrollRange() or 0
        offset = math.max(0, math.min(maxScroll, offset))
        if scrollBar then
            scrollBar:SetValue(offset) -- keeps the scrollbar thumb in sync
        else
            scrollFrame:SetVerticalScroll(offset)
        end
    end

    scrollFrame:EnableMouseWheel(true)
    scrollFrame:SetScript("OnMouseWheel", function(self, delta)
        SetScrollOffset(self:GetVerticalScroll() - delta * SCROLL_STEP)
    end)

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(LIST_WIDTH, ROW_SPACING)
    scrollFrame:SetScrollChild(scrollChild)

    -- Scrolls just enough to bring an entry fully into view (used after a font is
    -- registered or renamed, since sorting can move it out of sight). Deferred one
    -- frame so the scroll range reflects the list's new height first.
    ScrollToEntry = function(target)
        C_Timer.After(0, function()
            local fonts = EnsureDB().fonts or {}
            for i, entry in ipairs(fonts) do
                if entry == target then
                    scrollFrame:UpdateScrollChildRect()
                    local top = (i - 1) * ROW_SPACING
                    local bottom = top + ROW_HEIGHT
                    local current = scrollFrame:GetVerticalScroll()
                    local viewHeight = scrollFrame:GetHeight()
                    if top < current then
                        SetScrollOffset(top)
                    elseif bottom > current + viewHeight then
                        SetScrollOffset(bottom - viewHeight)
                    end
                    return
                end
            end
        end)
    end

    local rowPool = {}

    -- One preview FontString per font path, created once with the font's Font object
    -- and then only shown/hidden (never re-fonted).
    local previewCache = {}
    local SAMPLE_TEXT = "|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r"

    local function HideAllPreviews()
        previewSample:Hide()
        for _, fs in pairs(previewCache) do fs:Hide() end
    end

    local function ShowFallbackPreview()
        HideAllPreviews()
        previewSample:SetText(SAMPLE_TEXT)
        previewSample:Show()
    end

    local function ShowCustomPreview(path)
        local fs = previewCache[path]
        if not fs then
            local fo, foErr = GetCustomFontObject(path, 22)
            if not fo then
                PrintDebug("Preview font object FAILED for: " .. tostring(path) .. " -> " .. tostring(foErr))
                return false, tostring(foErr)
            end
            fs = previewBg:CreateFontString(nil, "OVERLAY")
            fs:SetPoint("CENTER", previewBg, "CENTER", 0, -4)
            -- Very wide fonts get truncated inside the box instead of spilling out.
            fs:SetWidth(CONTENT_WIDTH - 20)
            fs:SetWordWrap(false)
            local objOk, objErr = pcall(fs.SetFontObject, fs, fo)
            if not objOk then
                fs:Hide()
                PrintDebug("Preview SetFontObject FAILED for: " .. tostring(path) .. " -> " .. tostring(objErr))
                return false, tostring(objErr)
            end
            local textOk, textErr = pcall(fs.SetText, fs, SAMPLE_TEXT)
            if not textOk then
                fs:Hide()
                PrintDebug("Preview SetText FAILED for: " .. tostring(path) .. " -> " .. tostring(textErr))
                return false, tostring(textErr)
            end
            previewCache[path] = fs
        end
        HideAllPreviews()
        fs:Show()
        PrintDebug("Preview font applied: " .. path)
        return true
    end

    local function UpdatePreview(entry)
        selectedEntry = entry
        if not entry then
            previewTitle:SetText("Live Number Preview: None Selected")
            ShowFallbackPreview()
            applyBtn:Disable()
            renameBtn:Disable()
            if RefreshList then RefreshList() end
            return
        end

        local fontOk, fontErr = TestFontPath(entry.path)
        if not fontOk then
            PrintDebug(string.format("Font test failed: %s -> %s", entry.path, tostring(fontErr)))
            ShowFallbackPreview()
            previewTitle:SetText("Live Preview: |cffff4444Font file invalid or missing!|r")
            statusText:SetText(string.format("|cffff4444Cannot load '%s' (%s). Check the file exists with that exact name, then fully restart the game.|r", FileName(entry.path), tostring(fontErr)))
            applyBtn:Disable()
            renameBtn:Disable()
            if RefreshList then RefreshList() end
            return
        end

        local previewOk, previewErr = ShowCustomPreview(entry.path)
        if previewOk then
            previewTitle:SetText(string.format("Live Preview: |cff00ccff%s|r", entry.label))
            statusText:SetText(string.format("Previewing '%s'. Click 'Apply' to use.", entry.label))
            applyBtn:Enable()
            renameBtn:Enable()
        else
            ShowFallbackPreview()
            previewTitle:SetText("Live Preview: |cffff4444Failed to load file!|r")
            statusText:SetText(string.format("|cffff4444Error: Failed to load '%s' (%s).|r", FileName(entry.path), tostring(previewErr)))
            applyBtn:Disable()
            renameBtn:Disable()
        end
        if RefreshList then RefreshList() end
    end

    applyBtn:SetScript("OnClick", function()
        if not selectedEntry then return end
        local FCT = GetFCTInstance()
        if not FCT or not FCT.db then
            statusText:SetText("|cffff4444Error: ForeverCombatText addon instance not found!|r")
            return
        end

        FCT.db.fontFace = selectedEntry.key
        statusText:SetText(string.format("|cff33ff59Successfully applied '%s' to Forever Combat Text!|r", selectedEntry.label))
        PrintChat("Active combat text font changed to: " .. selectedEntry.label)
        if FCT.Preview then
            pcall(function() FCT:Preview() end)
        end
        if RefreshList then RefreshList() end
    end)

    renameBtn:SetScript("OnClick", function()
        if not selectedEntry then return end

        local FCT = GetFCTInstance()
        local activeKey = FCT and FCT.db and FCT.db.fontFace or nil
        if activeKey == selectedEntry.key then
            statusText:SetText("|cffff4444Error: Cannot rename the currently active font! Switch fonts first.|r")
            return
        end

        local newName = strtrim(nameBox:GetText() or "")
        if newName == "" then
            statusText:SetText("|cffff4444Please enter a new Display Name in the box above to rename.|r")
            return
        end

        local currentDb = EnsureDB()
        for _, existing in ipairs(currentDb.fonts) do
            if existing.label:lower() == newName:lower() and existing ~= selectedEntry then
                statusText:SetText("|cffff4444A font with this Display Name already exists!|r")
                return
            end
        end

        local oldLabel = selectedEntry.label
        local oldKey = selectedEntry.key
        local newKey = MakeKey(newName)

        customFontPaths[oldKey] = nil
        if FCT and type(FCT.fontOptions) == "table" then
            for idx = #FCT.fontOptions, 1, -1 do
                if FCT.fontOptions[idx].key == oldKey then
                    table.remove(FCT.fontOptions, idx)
                end
            end
        end

        selectedEntry.label = newName
        selectedEntry.key = newKey
        SortFonts(currentDb)

        RegisterWithFCT(newKey, newName, selectedEntry.path)

        nameBox:SetText("")
        RefreshList()
        UpdatePreview(selectedEntry)
        ScrollToEntry(selectedEntry)
        statusText:SetText(string.format("|cff33ff59Renamed '%s' to '%s'.|r", oldLabel, newName))
        PrintChat(string.format("Renamed font '%s' to '%s' (Key: %s).", oldLabel, newName, newKey))
    end)

    RefreshList = function()
        for _, row in ipairs(rowPool) do row:Hide() end

        local currentDb = EnsureDB()
        local fonts = currentDb.fonts or {}
        -- Exact content height, so the scroll range matches the rows that exist.
        scrollChild:SetHeight(math.max(ROW_SPACING, #fonts * ROW_SPACING))

        local FCT = GetFCTInstance()
        local activeKey = FCT and FCT.db and FCT.db.fontFace or nil

        for i, entry in ipairs(fonts) do
            local row = rowPool[i]
            if not row then
                row = CreateFrame("Button", nil, scrollChild)
                row:SetHeight(ROW_HEIGHT)

                row.bg = row:CreateTexture(nil, "BACKGROUND")
                row.bg:SetAllPoints(row)
                row.bg:Hide()

                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")

                row.delBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
                row.delBtn:SetSize(55, 20)
                row.delBtn:SetPoint("RIGHT", row, "RIGHT", -4, 0)
                row.delBtn:SetText("Remove")
                SetTooltip(row.delBtn, "Permanently removes this custom font entry from the list.")

                -- Fixed width so labels line up whether the row says [OK] or [FAIL].
                row.statusIcon = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                row.statusIcon:SetPoint("LEFT", row, "LEFT", 6, 0)
                row.statusIcon:SetWidth(40)
                row.statusIcon:SetJustifyH("LEFT")

                -- Label stretches up to the Remove button and is cut off with "..."
                -- if too long, instead of wrapping out of its 26px row.
                row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
                row.label:SetPoint("LEFT", row.statusIcon, "RIGHT", 4, 0)
                row.label:SetPoint("RIGHT", row.delBtn, "LEFT", -8, 0)
                row.label:SetJustifyH("LEFT")
                row.label:SetWordWrap(false)

                rowPool[i] = row
            end

            -- Rows span the full list width, so they always match the scroll area.
            local yOffset = -((i - 1) * ROW_SPACING)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, yOffset)
            row:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", 0, yOffset)

            local isActive = (activeKey == entry.key)
            local isSelected = (selectedEntry == entry)

            if isActive then
                row.bg:SetColorTexture(0.1, 0.4, 0.15, 0.6)
                row.bg:Show()
                row.label:SetText(entry.label .. " |cff33ff59(Active)|r")
                row.label:SetTextColor(0.3, 1, 0.4, 1)
            elseif isSelected then
                row.bg:SetColorTexture(0.15, 0.35, 0.5, 0.5)
                row.bg:Show()
                row.label:SetText(entry.label)
                row.label:SetTextColor(0, 0.9, 1, 1)
            else
                row.bg:Hide()
                row.label:SetText(entry.label)
                row.label:SetTextColor(1, 1, 1, 1)
            end

            local isLoaded = TestFontPath(entry.path)
            if isLoaded then
                row.statusIcon:SetText("|cff33ff59[OK]|r")
            else
                row.statusIcon:SetText("|cffff4444[FAIL]|r")
            end

            row.label:SetText(entry.label .. (isActive and " |cff33ff59(Active)|r" or ""))

            row:SetScript("OnClick", function()
                UpdatePreview(entry)
            end)

            row.delBtn:SetScript("OnClick", function()
                local currDb = EnsureDB()

                local fctInst = GetFCTInstance()
                if fctInst and fctInst.db and fctInst.db.fontFace == entry.key then
                    statusText:SetText("|cffff4444Error: Cannot remove the currently active font! Switch fonts first.|r")
                    return
                end

                table.remove(currDb.fonts, i)
                customFontPaths[entry.key] = nil

                if fctInst and type(fctInst.fontOptions) == "table" then
                    for idx = #fctInst.fontOptions, 1, -1 do
                        if fctInst.fontOptions[idx].key == entry.key then
                            table.remove(fctInst.fontOptions, idx)
                        end
                    end
                end

                if selectedEntry == entry then UpdatePreview(nil) end
                RefreshList()
                statusText:SetText("Removed font entry: " .. entry.label)
            end)

            row:Show()
        end
    end

    RefreshListFunc = RefreshList

    addBtn:SetScript("OnClick", function()
        local label = strtrim(nameBox:GetText() or "")
        local rawPath = strtrim(pathBox:GetText() or "")
        if label == "" or rawPath == "" then
            statusText:SetText("|cffff4444Please provide both a Display Name and Filename.|r")
            return
        end

        local currentDb = EnsureDB()

        for _, existing in ipairs(currentDb.fonts) do
            if existing.label:lower() == label:lower() then
                statusText:SetText("|cffff4444A font with this Display Name already exists!|r")
                return
            end
        end

        local fullPath = NormalizePath(rawPath)

        if not TestFontPath(fullPath) then
            statusText:SetText("|cffff4444Error: File not found! Did you reload UI after adding the .ttf file?|r")
            return
        end

        local key = MakeKey(label)
        local entry = { key = key, label = label, path = fullPath }
        table.insert(currentDb.fonts, entry)
        SortFonts(currentDb)
        RegisterWithFCT(key, label, fullPath)

        nameBox:SetText("")
        pathBox:SetText("")
        RefreshList()
        UpdatePreview(entry)
        ScrollToEntry(entry)
        PrintChat("Registered new font: " .. label)
    end)

    f:SetScript("OnShow", function()
        RefreshList()
        SyncCheckbox()

        local FCT = GetFCTInstance()
        if FCT and FCT.Preview then
            pcall(function() FCT:Preview() end)
        end

        local currentDb = EnsureDB()
        if not selectedEntry and currentDb.fonts[1] then
            UpdatePreview(currentDb.fonts[1])
        elseif selectedEntry then
            UpdatePreview(selectedEntry)
        end
    end)

    uiFrame = f
    return f
end

--------------------------------------------------------------------------------
-- Forever Combat Text Settings Integration
--------------------------------------------------------------------------------

local function OpenFontManager()
    local frame = CreateManagerUI()
    frame:Show()
end

local function InjectFCTButton()
    local panel = _G.ForeverCombatTextOptions

    if not panel then
        return
    end

    if panel.FCTCustomFontsInjected then
        return
    end

    panel.FCTCustomFontsInjected = true

    local btn = CreateFrame(
        "Button",
        "FCTCustomFontsOpenButton",
        panel,
        "UIPanelButtonTemplate"
    )

    btn:SetSize(180, 26)
    btn:SetPoint("TOPLEFT", panel, "TOPLEFT", 250, -710)
    btn:SetText("Custom Fonts")

    btn:SetScript("OnClick", function()
        OpenFontManager()
    end)

    PrintDebug("Injected Custom Fonts button into Forever Combat Text settings.")
end

local function HookFCTOptions()
    local FCT = GetFCTInstance()

    if not FCT then
        return
    end

    if FCT.__CustomFontsHooked then
        return
    end

    FCT.__CustomFontsHooked = true

    if type(FCT.InitializeOptions) == "function" then
        hooksecurefunc(FCT, "InitializeOptions", function()
            C_Timer.After(0, InjectFCTButton)
        end)
    end

    C_Timer.After(2, InjectFCTButton)
end

-- Help / guide section for the settings panel: what to change in Forever Combat
-- Text's Core.lua, and how to add custom fonts. It sits in a scroll frame so it
-- stays usable on small windows and low UI scales.
local function CreateHelpSection(panel, anchor)
    local CODE = "|cff7fd4ff"
    local HEADING = _G.GameFontNormalMed3 and "GameFontNormalMed3" or "GameFontNormalLarge"
    local SCROLLBAR_SPACE = 30   -- UIPanelScrollFrameTemplate draws its bar outside the frame
    local SCROLL_STEP = 40

    local scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -24)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -SCROLLBAR_SPACE, 12)

    local content = CreateFrame("Frame", nil, scrollFrame)
    content:SetSize(1, 1)
    scrollFrame:SetScrollChild(content)

    scrollFrame:EnableMouseWheel(true)
    local scrollBar = scrollFrame.ScrollBar
    if scrollBar then scrollBar.scrollStep = SCROLL_STEP end
    scrollFrame:SetScript("OnMouseWheel", function(self, delta)
        local maxScroll = self:GetVerticalScrollRange() or 0
        local offset = math.max(0, math.min(maxScroll, self:GetVerticalScroll() - delta * SCROLL_STEP))
        if scrollBar then
            scrollBar:SetValue(offset) -- keeps the scrollbar thumb in sync
        else
            self:SetVerticalScroll(offset)
        end
    end)

    local blocks = {}
    local function AddBlock(template, text, gapAbove)
        local fs = content:CreateFontString(nil, "OVERLAY", template)
        fs:SetJustifyH("LEFT")
        fs:SetJustifyV("TOP")
        fs:SetSpacing(2)
        fs:SetText(text)
        blocks[#blocks + 1] = { fs = fs, gap = gapAbove or 0 }
    end

    local function code(text)
        return CODE .. text .. "|r"
    end

    -- 1. Core.lua changes ------------------------------------------------------
    AddBlock(HEADING, "1. Required changes to Forever Combat Text", 0)
    AddBlock("GameFontHighlight",
        "Custom Fonts needs three small changes in " .. code("Core.lua") ..
        " in the Forever Combat Text folder (" .. code("Interface\\AddOns\\ForeverCombatText\\Core.lua") ..
        ") before it can work.", 8)
    AddBlock("GameFontHighlight",
        "|cffffd100Easiest:|r download " .. code("Patch_ForeverCombatText.bat") ..
        " from this add-on's CurseForge page, put it in the " .. code("ForeverCombatText_CustomFonts") ..
        " folder and double-click it. It finds the lines, saves a backup as " .. code("Core.lua.bak") ..
        " and applies all three changes.", 8)
    AddBlock("GameFontHighlight",
        "|cffffd100By hand:|r open " .. code("Core.lua") ..
        " in a text editor (such as Notepad) and make these changes:", 8)
    AddBlock("GameFontHighlight",
        "a) Add a new line directly below line 2:\n" ..
        "      " .. code("_G.ForeverCombatText = addon"), 8)
    AddBlock("GameFontHighlight",
        "b) Change this line:\n" ..
        "      " .. code("local fontPaths = {") .. "\n" ..
        "to:\n" ..
        "      " .. code("addon.fontPaths = {"), 8)
    AddBlock("GameFontHighlight",
        "c) Change this line:\n" ..
        "      " .. code("return fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT") .. "\n" ..
        "to:\n" ..
        "      " .. code("return addon.fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT"), 8)
    AddBlock("GameFontHighlight",
        "Save the file, then restart the game (or type " .. code("/reload") ..
        "). Updating Forever Combat Text replaces " .. code("Core.lua") ..
        ", so repeat these changes after each update.", 8)

    -- 2. Adding custom fonts ---------------------------------------------------
    AddBlock(HEADING, "2. How to add custom fonts", 22)
    AddBlock("GameFontHighlight",
        "1) Copy your " .. code(".ttf") .. " font file into the add-on's Fonts folder:\n" ..
        "      " .. code(DEFAULT_FONT_DIR), 8)
    AddBlock("GameFontHighlight",
        "2) |cffffd100Fully restart the game.|r WoW only reads new font files at startup, so " ..
        code("/reload") .. " and the Reload UI button are not enough.", 8)
    AddBlock("GameFontHighlight",
        "3) Open the Font Manager (the button above, or " .. code("/fctfonts") ..
        ") and fill in:\n" ..
        "      |cffffd100Display Name|r - the name shown in the list and in Forever Combat Text's font dropdown\n" ..
        "      |cffffd100Font Filename|r - the file name, for example " .. code("MyFont.ttf") ..
        ". A plain file name is looked up in the Fonts folder; a full path is also accepted.", 8)
    AddBlock("GameFontHighlight",
        "4) Click |cffffd100Register|r. The font appears in the list marked |cff33ff59[OK]|r if the game can load it, " ..
        "or |cffff4444[FAIL]|r if not. Click a font to preview it, then click |cffffd100Apply|r to use it.", 8)
    AddBlock("GameFontHighlight",
        "If a font shows |cffff4444[FAIL]|r, check the file name and extension (watch for a doubled " ..
        code(".ttf.ttf") .. "), that the file is a valid TrueType font, and that you restarted the game.", 8)

    local function Layout()
        local width = scrollFrame:GetWidth()
        if not width or width < 50 then return end
        content:SetWidth(width)
        local y = 0
        for _, block in ipairs(blocks) do
            y = y + block.gap
            block.fs:ClearAllPoints()
            block.fs:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
            block.fs:SetWidth(width)
            y = y + block.fs:GetStringHeight()
        end
        content:SetHeight(y + 4)
        scrollFrame:UpdateScrollChildRect()
    end

    scrollFrame:SetScript("OnSizeChanged", Layout)
    -- The panel only gets its final size when the settings window shows it, and
    -- text heights are only reliable once the width has been applied, so lay out
    -- on show and once more a frame later.
    panel:HookScript("OnShow", function()
        Layout()
        C_Timer.After(0, Layout)
    end)
    C_Timer.After(0, Layout)
end

local function CreateSettingsCategory()
    local panel = CreateFrame("Frame")

    local title =
        panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText("Forever Combat Text - Custom Fonts")

    local description =
        panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    description:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    description:SetText(
        "Manage custom fonts and font packs for Forever Combat Text."
    )

    local openButton = CreateFrame(
        "Button",
        nil,
        panel,
        "UIPanelButtonTemplate"
    )

    openButton:SetSize(180, 26)
    openButton:SetPoint("TOPLEFT", description, "BOTTOMLEFT", 0, -20)
    openButton:SetText("Open Font Manager")

    openButton:SetScript("OnClick", function()
        OpenFontManager()
    end)

    CreateHelpSection(panel, openButton)

    local category = Settings.RegisterCanvasLayoutCategory(
        panel,
        "Forever Combat Text - Custom Fonts"
    )

    Settings.RegisterAddOnCategory(category)
end

--------------------------------------------------------------------------------
-- Initialization Events
--------------------------------------------------------------------------------
local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
        EnsureDB()
    elseif event == "PLAYER_LOGIN" then
        LoadAllSavedFonts()
        CreateSettingsCategory()
    end
end)

SLASH_FCTCUSTOMFONTS1 = "/fctfonts"
SlashCmdList["FCTCUSTOMFONTS"] = function(msg)
    msg = strtrim(msg or ""):lower()
    local currentDb = EnsureDB()

    if msg == "debug" then
        currentDb.debugMode = not currentDb.debugMode
        PrintChat("Debug mode " .. (currentDb.debugMode and "|cff33ff59ENABLED|r" or "|cffff4444DISABLED|r"))
        if uiFrame and uiFrame:IsShown() and FCTFontsDebugCheck then
            FCTFontsDebugCheck:SetChecked(currentDb.debugMode == true)
        end
        return
    end

    local frame = CreateManagerUI()
    if frame:IsShown() then frame:Hide() else frame:Show() end
end
