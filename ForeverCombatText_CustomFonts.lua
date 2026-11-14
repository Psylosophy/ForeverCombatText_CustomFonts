local ADDON_NAME = ...
local DEFAULT_FONT_DIR = "Interface\\AddOns\\ForeverCombatText_CustomFonts\\Fonts\\"

local PRESET_FONTS = {
    { key = "alfaslabone", label = "Alfa Slab One", path = DEFAULT_FONT_DIR .. "AlfaSlabOne-Regular.ttf" },
    { key = "bignoodletitling", label = "Big Noodle Titling", path = DEFAULT_FONT_DIR .. "big_noodle_titling.ttf" },
    { key = "bignoodletitlingoblique", label = "Big Noodle Titling Oblique", path = DEFAULT_FONT_DIR .. "big_noodle_titling_oblique.ttf" },
    { key = "pepsi", label = "PEPSI", path = DEFAULT_FONT_DIR .. "PEPSI_pl.ttf" },
    { key = "righteous", label = "Righteous", path = DEFAULT_FONT_DIR .. "Righteous-Regular.ttf" },
    { key = "zerocool", label = "Zero Cool", path = DEFAULT_FONT_DIR .. "ZeroCool.ttf" },
}

local customFontPaths = {}
local hookedGetFontPath = false
local uiFrame
local debugWindow = nil
local debugLogLines = {}
local debugEditBox = nil
local fontsAreLoaded = false
local RefreshListFunc = nil
local ADDON_NAME = ...
local DEFAULT_FONT_DIR = "Interface\\AddOns\\ForeverCombatText_CustomFonts\\Fonts\\"

local PRESET_FONTS = {
    { key = "alfaslabone", label = "Alfa Slab One", path = DEFAULT_FONT_DIR .. "AlfaSlabOne-Regular.ttf" },
    { key = "bignoodletitling", label = "Big Noodle Titling", path = DEFAULT_FONT_DIR .. "big_noodle_titling.ttf" },
    { key = "bignoodletitlingoblique", label = "Big Noodle Titling Oblique", path = DEFAULT_FONT_DIR .. "big_noodle_titling_oblique.ttf" },
    { key = "pepsi", label = "PEPSI", path = DEFAULT_FONT_DIR .. "PEPSI_pl.ttf" },
    { key = "righteous", label = "Righteous", path = DEFAULT_FONT_DIR .. "Righteous-Regular.ttf" },
    { key = "zerocool", label = "Zero Cool", path = DEFAULT_FONT_DIR .. "ZeroCool.ttf" },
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

local function TestFontPath(path)
    if not path or path == "" then return false end
    local testString = UIParent:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
    local success = pcall(function()
        testString:SetFont(path, 12, "OUTLINE")
    end)
    testString:Hide()
    return success == true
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

local function LoadAllSavedFonts()
    if fontsAreLoaded then return end
    local db = EnsureDB()

    if not db.seeded or #db.fonts == 0 then
        db.fonts = {}
        for _, preset in ipairs(PRESET_FONTS) do
            table.insert(db.fonts, {
                key = preset.key,
                label = preset.label,
                path = preset.path,
            })
        end
        db.seeded = true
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
        currentDb.seeded = true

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
    preferredIndex = STATICDIALOG_NUM_DIALOGS,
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

    local f = CreateFrame("Frame", "FCTCustomFontsFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(560, 620)
    f:SetPoint("CENTER")
    f:SetMovable(true)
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

    local statusText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusText:SetPoint("TOPLEFT", nameBox, "BOTTOMLEFT", -4, -8)
    statusText:SetTextColor(0.7, 0.7, 0.7)
    statusText:SetText("Note: Reload UI after adding a new .ttf file before registering, or it will fail!")

    local previewBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    previewBg:SetSize(524, 75)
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

    local previewSample = previewBg:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    previewSample:SetPoint("CENTER", previewBg, "CENTER", 0, -4)
    previewSample:SetText("|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r")

    local selectedEntry = nil
    local RefreshList -- forward declaration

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

    local scrollFrame = CreateFrame("ScrollFrame", "FCTCustomFontsScroll", f, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", listLabel, "BOTTOMLEFT", 0, -4)
    scrollFrame:SetPoint("BOTTOMRIGHT", infoText, "TOPRIGHT", 0, -4)

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(505, 170)
    scrollFrame:SetScrollChild(scrollChild)

    local rowPool = {}

    local function UpdatePreview(entry)
        selectedEntry = entry
        if not entry then
            previewTitle:SetText("Live Number Preview: None Selected")
            previewSample:SetFont(STANDARD_TEXT_FONT, 22, "OUTLINE")
            previewSample:SetText("|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r")
            applyBtn:Disable()
            renameBtn:Disable()
            if RefreshList then RefreshList() end
            return
        end

        -- Force direct application of path with size and flag retention
        local success, err = pcall(function()
            previewSample:SetFont(entry.path, 22, "OUTLINE")
        end)

        if success then
            previewTitle:SetText(string.format("Live Preview: |cff00ccff%s|r", entry.label))
            previewSample:SetText("|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r")
            statusText:SetText(string.format("Previewing '%s'. Click 'Apply' to use.", entry.label))
            applyBtn:Enable()
            renameBtn:Enable()
        else
            previewSample:SetFont(STANDARD_TEXT_FONT, 22, "OUTLINE")
            previewSample:SetText("|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r")
            previewTitle:SetText("Live Preview: |cffff4444Failed to load file!|r")
            statusText:SetText(string.format("|cffff4444Error: %s|r", tostring(err)))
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

        RegisterWithFCT(newKey, newName, selectedEntry.path)

        nameBox:SetText("")
        RefreshList()
        UpdatePreview(selectedEntry)
        statusText:SetText(string.format("|cff33ff59Renamed '%s' to '%s'.|r", oldLabel, newName))
        PrintChat(string.format("Renamed font '%s' to '%s' (Key: %s).", oldLabel, newName, newKey))
    end)

    RefreshList = function()
        for _, row in ipairs(rowPool) do row:Hide() end

        local currentDb = EnsureDB()
        local fonts = currentDb.fonts or {}
        scrollChild:SetHeight(math.max(170, #fonts * 28))

        local FCT = GetFCTInstance()
        local activeKey = FCT and FCT.db and FCT.db.fontFace or nil

        for i, entry in ipairs(fonts) do
            local row = rowPool[i]
            if not row then
                row = CreateFrame("Button", nil, scrollChild)
                row:SetSize(505, 26)

                row.bg = row:CreateTexture(nil, "BACKGROUND")
                row.bg:SetAllPoints(row)
                row.bg:Hide()

                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")

                row.statusIcon = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                row.statusIcon:SetPoint("LEFT", row, "LEFT", 6, 0)

                row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
                row.label:SetPoint("LEFT", row.statusIcon, "RIGHT", 8, 0)
                row.label:SetJustifyH("LEFT")
                row.label:SetWidth(340)

                row.delBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
                row.delBtn:SetSize(55, 20)
                row.delBtn:SetPoint("RIGHT", row, "RIGHT", -4, 0)
                row.delBtn:SetText("Remove")
                SetTooltip(row.delBtn, "Permanently removes this custom font entry from the list.")

                rowPool[i] = row
            end

            row:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, -((i - 1) * 28))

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
        RegisterWithFCT(key, label, fullPath)

        nameBox:SetText("")
        pathBox:SetText("")
        RefreshList()
        UpdatePreview(entry)
        PrintChat("Registered new font: " .. label)
    end)

    f:SetScript("OnShow", function()
        RefreshList()
        SyncCheckbox()
        local currentDb = EnsureDB()
        if not selectedEntry and currentDb.fonts[1] then
            UpdatePreview(currentDb.fonts[1])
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

local function LoadAllSavedFonts()
    if fontsAreLoaded then return end
    local db = EnsureDB()

    if not db.seeded or #db.fonts == 0 then
        db.fonts = {}
        for _, preset in ipairs(PRESET_FONTS) do
            table.insert(db.fonts, {
                key = preset.key,
                label = preset.label,
                path = preset.path,
            })
        end
        db.seeded = true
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


--------------------------------------------------------------------------------
-- Debug Console Window
--------------------------------------------------------------------------------
local function CreateDebugWindow()
    if debugWindow then return debugWindow end

    win.TitleText:SetText("Forever Combat Text - Debug Console")

    scrollArea:SetScrollChild(editBox)
    debugEditBox = editBox

    debugWindow = win
    return win
end

--------------------------------------------------------------------------------
-- In-Game Manager UI (/fctfonts)
--------------------------------------------------------------------------------
local function CreateManagerUI()
    if uiFrame then return uiFrame end

    f.TitleText:SetText("Forever Combat Text — Custom Font Manager")

    local function SetTooltip(btn, text)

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

    local nameLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    nameLabel:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -62)
    nameLabel:SetText("Display Name:")

    local pathLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    pathLabel:SetPoint("TOPLEFT", nameLabel, "TOPLEFT", 210, 0)
    pathLabel:SetText("Font Filename (in Fonts\\ folder):")

    local statusText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusText:SetPoint("TOPLEFT", nameBox, "BOTTOMLEFT", -4, -8)
    statusText:SetTextColor(0.7, 0.7, 0.7)
    statusText:SetText("Note: Reload UI after adding a new .ttf file before registering, or it will fail!")

    local previewTitle = previewBg:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    previewTitle:SetPoint("TOPLEFT", previewBg, "TOPLEFT", 10, -6)
    previewTitle:SetText("Live Number Preview: None Selected")


    local selectedEntry = nil
    local RefreshList -- forward declaration

    local listLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    listLabel:SetPoint("TOPLEFT", previewBg, "BOTTOMLEFT", 2, -8)
    listLabel:SetText("Registered Custom Fonts (Click to Preview):")

    local infoText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    infoText:SetPoint("BOTTOMLEFT", addBtn, "TOPLEFT", 2, 6)
    infoText:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -18, 6)
    infoText:SetJustifyH("LEFT")
    infoText:SetTextColor(0.9, 0.8, 0.3)
    infoText:SetText("Tip: Target an enemy with nameplates on, select a font, then click Apply.")

    local rowPool = {}

    local function UpdatePreview(entry)
        selectedEntry = entry
        if not entry then

        end

        local success = pcall(function()
            previewSample:SetFont(entry.path, 22, "OUTLINE")
        end)

        if success then
            previewTitle:SetText(string.format("Live Preview: |cff00ccff%s|r", entry.label))
            previewSample:SetText("|cffffd11914,820|r   |cffff661942,950!|r   |cff33ff59+8,410|r")
            statusText:SetText(string.format("Previewing '%s'. Click 'Apply' to use.", entry.label))
            applyBtn:Enable()
            renameBtn:Enable()
        else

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

        RegisterWithFCT(newKey, newName, selectedEntry.path)

        nameBox:SetText("")
        RefreshList()
        UpdatePreview(selectedEntry)
        statusText:SetText(string.format("|cff33ff59Renamed '%s' to '%s'.|r", oldLabel, newName))
        PrintChat(string.format("Renamed font '%s' to '%s' (Key: %s).", oldLabel, newName, newKey))
    end)

    RefreshList = function()
        for _, row in ipairs(rowPool) do row:Hide() end

        local currentDb = EnsureDB()
        local fonts = currentDb.fonts or {}
        scrollChild:SetHeight(math.max(170, #fonts * 28))

        local FCT = GetFCTInstance()
        local activeKey = FCT and FCT.db and FCT.db.fontFace or nil

        for i, entry in ipairs(fonts) do

                row.bg = row:CreateTexture(nil, "BACKGROUND")
                row.bg:SetAllPoints(row)
                row.bg:Hide()

                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")

                row.statusIcon = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                row.statusIcon:SetPoint("LEFT", row, "LEFT", 6, 0)

                row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
                row.label:SetPoint("LEFT", row.statusIcon, "RIGHT", 8, 0)
                row.label:SetJustifyH("LEFT")
                row.label:SetWidth(340)

                rowPool[i] = row
            end

            row:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, -((i - 1) * 28))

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

                -- Also prevent deleting active font if desired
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
        RegisterWithFCT(key, label, fullPath)

        nameBox:SetText("")
        pathBox:SetText("")
        RefreshList()
        UpdatePreview(entry)
        PrintChat("Registered new font: " .. label)
    end)

    f:SetScript("OnShow", function()
        RefreshList()
        SyncCheckbox()
        local currentDb = EnsureDB()
        if not selectedEntry and currentDb.fonts[1] then
            UpdatePreview(currentDb.fonts[1])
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




        panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText("Forever Combat Text - Custom Fonts")

    local description =
        panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    description:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    description:SetText(
        "Manage custom fonts and font packs for Forever Combat Text."
    )

    openButton:SetSize(180, 26)
    openButton:SetPoint("TOPLEFT", description, "BOTTOMLEFT", 0, -20)
    openButton:SetText("Open Font Manager")

    openButton:SetScript("OnClick", function()
        OpenFontManager()
    end)
