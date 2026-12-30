-- CorpCelebrate options: Esc > Options > AddOns > CorpCelebrate
--   Main page:  who sees automatic lines (nobody, just you, your group), and which personas are in the mix.
--   Automation: the detail. Which events post, how often, and where.

local _, ns = ...

local PANEL_NAME = "CorpCelebrate"
local AUTO_PANEL_NAME = "Automation"
local ROW_HEIGHT = 40
local GROUP_HEIGHT = 32 -- a group heading in the persona list
local GROUP_INDENT = 12
local FOOTER_HEIGHT = 44
local PREVIEW_HEIGHT = 48 -- room above the footer for a previewed line

local LABEL_CLICK_WIDTH = 200

-- Every page registers a refresh function; settings changes refresh them all.
local refreshers = {}
function ns.RefreshOptions()
    for _, refresh in ipairs(refreshers) do refresh() end
end

local function AddTitle(panel, text, intro)
    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText(text)

    local body = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    body:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    body:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
    body:SetJustifyH("LEFT")
    body:SetText(intro)
    return title, body
end

local function AddCheckbox(parent, x, y, labelText, onClick)
    local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    cb:SetPoint("TOPLEFT", x, y)
    cb:SetScript("OnClick", function(self) onClick(self:GetChecked() and true or false) end)
    local label = cb:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    label:SetPoint("LEFT", cb, "RIGHT", 4, 1)
    label:SetText(labelText)
    cb.label = label
    cb:SetHitRectInsets(0, -LABEL_CLICK_WIDTH, 0, 0) -- clicking the words works too
    return cb
end

local function AddButton(parent, width, text, onClick)
    local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    button:SetSize(width, 22)
    button:SetText(text)
    button:SetScript("OnClick", onClick)
    return button
end

local function AddHeading(parent, y, text)
    local heading = parent:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    heading:SetPoint("TOPLEFT", 0, y)
    heading:SetText(text)
    return heading
end

-- A setting with - and + either side: [-] 20% [+]. list runs in the order + moves
-- through it. Returns the frame and a function that redraws it.
local function AddStepper(parent, width, list, get, set, format)
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetSize(width, 22)
    local function IndexOf(value)
        for i, v in ipairs(list) do if v == value then return i end end
        return 1
    end
    local function Step(by)
        local value = list[IndexOf(get()) + by]
        if value then set(value) end
    end
    local minus = AddButton(frame, 24, "-", function() Step(-1) end)
    minus:SetPoint("LEFT", frame, "LEFT", 0, 0)
    local plus = AddButton(frame, 24, "+", function() Step(1) end)
    plus:SetPoint("RIGHT", frame, "RIGHT", 0, 0)
    local value = frame:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    value:SetPoint("CENTER", frame, "CENTER", 0, 0)

    return frame, function(enabled)
        local i = IndexOf(get())
        value:SetText(format(list[i]))
        minus:SetEnabled(enabled and i > 1)
        plus:SetEnabled(enabled and i < #list)
        frame:SetAlpha(enabled and 1 or 0.4)
    end
end

---------------------------------------------------------------------------
-- "Automatic posting: Off / Just me / My group", at the top of the Automation page
---------------------------------------------------------------------------

local MODES = {
    { id = "off",   label = "Off",
      status = "Nothing posts by itself. You can still type /corpwin, /corpwipe, /corploot, /corppull, /corpafk, /corpfire, /corpding or /corpwelcome." },
    { id = "test",  label = "Just me (try it out)",
      status = "Automatic lines show only in your own chat window. Nobody else sees anything. Choose My group to share them." },
    { id = "group", label = "My group",
      status = "Automatic lines go to your group's chat. If others have CorpCelebrate, "
        .. "|r|cffffd100only one of you posts|r|cff999999." }, -- gold, then back to the grey the rest is shown in
}

-- Returns its lowest piece of text (to anchor the rest of the page to) and a refresh function.
local function AddModeChoice(panel, above)
    local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    heading:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -14)
    heading:SetText("Automatic posting")

    local radios, previous = {}, nil
    for _, mode in ipairs(MODES) do
        local radio = CreateFrame("CheckButton", nil, panel, "UIRadioButtonTemplate")
        radio:SetSize(16, 16)
        if previous then
            radio:SetPoint("LEFT", previous, "RIGHT", 24, 0)
        else
            radio:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -8)
        end
        local label = radio:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
        label:SetPoint("LEFT", radio, "RIGHT", 5, 0)
        label:SetText(mode.label)
        radio:SetHitRectInsets(0, mode.id == "test" and -130 or -40, -4, -4)
        radio:SetScript("OnClick", function() ns.SetMode(mode.id) end)
        radios[mode.id] = radio
        previous = label
    end

    local status = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    status:SetPoint("TOPLEFT", radios[MODES[1].id], "BOTTOMLEFT", 0, -8)
    status:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
    status:SetJustifyH("LEFT")

    return status, function()
        local current = ns.GetMode()
        for _, mode in ipairs(MODES) do
            radios[mode.id]:SetChecked(mode.id == current)
            if mode.id == current then status:SetText("|cff999999" .. mode.status .. "|r") end
        end
    end
end

---------------------------------------------------------------------------
-- Main page
---------------------------------------------------------------------------

local function OpenCategory(category)
    local id = category and ((category.GetID and category:GetID()) or category.ID)
    return id and Settings.OpenToCategory and pcall(Settings.OpenToCategory, id) or false
end

local function PersonaSummary()
    local ticked, default = 0, nil
    for _, id in ipairs(ns.personaOrder) do
        if ns.IsPersonaEnabled(id) then ticked = ticked + 1 end
        if ns.personas[id].enabledByDefault then default = default or ns.personas[id].name end
    end
    local suffix = ns.IsPerCharacterPersonas and ns.IsPerCharacterPersonas() and " (this character)" or ""
    if ticked == 0 then return "none ticked, so " .. (default or "the default") .. " is used" .. suffix end
    return string.format("%d of %d ticked%s", ticked, #ns.personaOrder, suffix)
end

local function BuildMainPage()
    local panel = CreateFrame("Frame")
    panel.name = PANEL_NAME

    local _, above = AddTitle(panel, PANEL_NAME, "Corporate jargon for your boss kills, wipes, loot, level-ups and ready checks.")

    local minimap
    if ns.GetAuto then
        local automation = AddButton(panel, 120, "Automation...", function()
            if not OpenCategory(ns.automationCategory) then
                ns.Print("open Esc > Options > AddOns > " .. PANEL_NAME .. " > " .. AUTO_PANEL_NAME .. ".")
            end
        end)
        automation:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -34, -12) -- level with the title

        if ns.SetMinimapButtonShown then
            minimap = AddCheckbox(panel, 0, 0, "Minimap button", ns.SetMinimapButtonShown)
            minimap:ClearAllPoints()
            minimap:SetPoint("RIGHT", automation, "LEFT", -130, 0) -- leaves room for the words
            minimap:SetHitRectInsets(0, -110, 0, 0) -- and stops short of the button
        end
    end

    local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    heading:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -16)
    heading:SetText("Personas: who does the talking?")
    local summary = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    summary:SetPoint("LEFT", heading, "RIGHT", 10, 0)

    local scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -8)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -34, FOOTER_HEIGHT + PREVIEW_HEIGHT)

    local content = CreateFrame("Frame", nil, scrollFrame)
    content:SetSize(560, 1)
    scrollFrame:SetScrollChild(content)

    local function SyncContentWidth()
        if scrollFrame.GetWidth then
            local w = scrollFrame:GetWidth()
            if w and w > 0 then content:SetWidth(w) end
        end
    end
    scrollFrame:SetScript("OnSizeChanged", SyncContentWidth)

    -- Previewed lines show here as well as in chat, which this window can cover.
    local previewText = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    previewText:SetPoint("TOPLEFT", scrollFrame, "BOTTOMLEFT", 0, -6)
    previewText:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
    previewText:SetJustifyH("LEFT")
    previewText:SetText("|cff999999Click Preview to see a sample line here. Only you see it.|r")

    local checkboxes, refreshGroups = {}, {}
    local rowY = 0

    local function AddPersonaRow(id)
        local persona = ns.personas[id]

        local preview = AddButton(content, 80, "Preview", function()
            previewText:SetText(ns.PreviewPersona(id) or "")
        end)
        preview:SetPoint("TOPRIGHT", content, "TOPRIGHT", -4, rowY - 4)

        local cb = AddCheckbox(content, GROUP_INDENT, rowY, persona.name
            .. (persona.enabledByDefault and "  |cff999999(default)|r" or ""),
            function(on) ns.SetPersonaEnabled(id, on) end)
        cb.label:ClearAllPoints()
        cb.label:SetPoint("TOPLEFT", cb, "TOPRIGHT", 4, -2)

        local desc = cb:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        desc:SetPoint("TOPLEFT", cb.label, "BOTTOMLEFT", 0, -3)
        desc:SetPoint("RIGHT", preview, "LEFT", -8, 0)
        desc:SetJustifyH("LEFT")
        desc:SetText(persona.description or "")

        checkboxes[id] = cb
        rowY = rowY - ROW_HEIGHT
    end

    local function AddGroup(group)
        local label = content:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        label:SetPoint("TOPLEFT", 4, rowY - 10)
        local function CountTicked()
            local n = 0
            for _, id in ipairs(group.ids) do if ns.IsPersonaEnabled(id) then n = n + 1 end end
            return n
        end
        -- Ticks the whole group, or unticks it once they're all ticked.
        local toggle = AddButton(content, 100, "", function()
            ns.SetPersonas(group.ids, CountTicked() < #group.ids)
        end)
        toggle:SetPoint("TOPRIGHT", content, "TOPRIGHT", -4, rowY - 6)
        refreshGroups[#refreshGroups + 1] = function()
            local n = CountTicked()
            label:SetText(string.format("|cffffffff%s|r  |cff999999%d of %d|r", group.label, n, #group.ids))
            toggle:SetText(n < #group.ids and "Tick group" or "Untick group")
        end
        rowY = rowY - GROUP_HEIGHT
        for _, id in ipairs(group.ids) do AddPersonaRow(id) end
        rowY = rowY - 6
    end

    for _, group in ipairs(ns.PersonaGroups()) do AddGroup(group) end
    content:SetHeight(math.max(1, -rowY))

    local tickAll = AddButton(panel, 120, "Tick all", function() ns.SetAllPersonas(true) end)
    tickAll:SetPoint("BOTTOMLEFT", 16, 12)
    local untickAll = AddButton(panel, 120, "Untick all", function() ns.SetAllPersonas(false) end)
    untickAll:SetPoint("LEFT", tickAll, "RIGHT", 8, 0)
    local perChar
    if ns.SetPerCharacterPersonas then
        perChar = AddCheckbox(panel, 0, 0, "Separate for this character", function(on)
            ns.SetPerCharacterPersonas(on)
        end)
        perChar:ClearAllPoints()
        perChar:SetPoint("LEFT", untickAll, "RIGHT", 16, 0)
    end

    local function Refresh()
        SyncContentWidth()
        summary:SetText("|cff999999" .. PersonaSummary() .. "|r")
        if perChar then perChar:SetChecked(ns.IsPerCharacterPersonas()) end
        if minimap then minimap:SetChecked(ns.IsMinimapButtonShown()) end
        for id, cb in pairs(checkboxes) do
            cb:SetChecked(ns.IsPersonaEnabled(id))
        end
        for _, refresh in ipairs(refreshGroups) do refresh() end
    end

    -- Settings are saved as soon as something is clicked, so commit has nothing to do.
    panel.OnCommit = function() end
    panel.OnDefault = function() ns.ResetPersonas() end
    panel.OnRefresh = Refresh
    panel:SetScript("OnShow", Refresh)
    refreshers[#refreshers + 1] = Refresh
    return panel
end

-- One persona for the thank-you whispers, if wanted; the main page's ticks are for the group.
local function AddWhisperVoice(area, y, refreshParts)
    local ok, dropdown = pcall(CreateFrame, "DropdownButton", nil, area, "WowStyle1DropdownTemplate")
    if not (ok and dropdown and dropdown.SetupMenu) then return y end
    local SAME = "Same as group chat"

    local label = area:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    label:SetPoint("TOPLEFT", 4, y - 8)
    label:SetText("Whisper as")
    dropdown:SetPoint("LEFT", label, "RIGHT", 10, 0)
    dropdown:SetWidth(220)

    local function IsVoice(id) return ns.GetAuto("whisperAs") == id end
    local function SetVoice(id) ns.SetAuto("whisperAs", id) end
    dropdown:SetupMenu(function(_, root)
        root:CreateRadio(SAME, IsVoice, SetVoice, "group")
        for _, group in ipairs(ns.PersonaGroups()) do
            local submenu = root:CreateButton(group.label)
            for _, id in ipairs(group.ids) do
                submenu:CreateRadio(ns.personas[id].name, IsVoice, SetVoice, id)
            end
        end
    end)
    refreshParts[#refreshParts + 1] = function()
        local persona = ns.personas[ns.GetAuto("whisperAs")]
        dropdown:OverrideText(persona and persona.name or SAME)
    end
    return y - 36
end

---------------------------------------------------------------------------
-- Automation page
---------------------------------------------------------------------------

-- Column centres, measured from the right edge.
local FIRST_X, CHANCE_X, STEPPER_WIDTH = -190, -56, 104

local function BuildAutomationPage()
    local panel = CreateFrame("Frame")
    panel.name = AUTO_PANEL_NAME

    local _, intro = AddTitle(panel, AUTO_PANEL_NAME, "Choose what CorpCelebrate posts about by itself, how often, and where.")
    local status, refreshMode = AddModeChoice(panel, intro)

    -- Everything below scrolls, so it fits however tall the text wraps or the window is.
    local scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", status, "BOTTOMLEFT", 0, -16)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -34, FOOTER_HEIGHT)
    local area = CreateFrame("Frame", nil, scrollFrame)
    area:SetSize(560, 1)
    scrollFrame:SetScrollChild(area)
    local function SyncWidth()
        local w = scrollFrame.GetWidth and scrollFrame:GetWidth()
        if w and w > 0 then area:SetWidth(w) end
    end
    scrollFrame:SetScript("OnSizeChanged", SyncWidth)

    local refreshParts = { SyncWidth, refreshMode }
    local y = 0

    local function AddColumn(x, text)
        local column = area:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        column:SetPoint("TOP", area, "TOPRIGHT", x, y)
        column:SetText(text)
    end
    AddHeading(area, y, "Post about")
    AddColumn(FIRST_X, "Always the first")
    AddColumn(CHANCE_X, "Chance after that")
    y = y - 20

    -- Bags run from big to small, so + makes a line more likely.
    local odds = {}
    for i = #ns.AUTO_ODDS, 1, -1 do odds[#odds + 1] = ns.AUTO_ODDS[i] end

    for _, trigger in ipairs(ns.AUTO_TRIGGERS) do
        local id = trigger.id
        local cb = AddCheckbox(area, 0, y, trigger.label, function(on) ns.SetAuto("triggers", id, on) end)
        local first = CreateFrame("CheckButton", nil, area, "UICheckButtonTemplate")
        first:SetPoint("TOP", area, "TOPRIGHT", FIRST_X, y)
        first:SetScript("OnClick", function(self) ns.SetAuto("first", id, self:GetChecked() and true or false) end)
        local chance, refreshChance = AddStepper(area, STEPPER_WIDTH, odds,
            function() return ns.GetAuto("odds", id) end,
            function(n) ns.SetAuto("odds", id, n) end,
            function(n) return ns.OddsPercent(n) .. "%" end)
        chance:SetPoint("TOP", area, "TOPRIGHT", CHANCE_X, y - 5)
        refreshParts[#refreshParts + 1] = function()
            local on = ns.GetAuto("triggers", id)
            cb:SetChecked(on)
            first:SetChecked(ns.GetAuto("first", id))
            first:SetEnabled(on) -- an unticked event's other settings do nothing, so grey them out
            first:SetAlpha(on and 1 or 0.4)
            refreshChance(on)
        end
        y = y - 30
    end

    y = y - 14

    AddHeading(area, y, "Post in")
    y = y - 20
    for _, place in ipairs(ns.AUTO_PLACES) do
        local id = place.id
        local cb = AddCheckbox(area, 0, y, place.label, function(on) ns.SetAuto("places", id, on) end)
        refreshParts[#refreshParts + 1] = function() cb:SetChecked(ns.GetAuto("places", id)) end
        y = y - 30
    end
    y = y - 14

    AddHeading(area, y, "When someone else posts first")
    y = y - 20
    local notes = AddCheckbox(area, 0, y, "Tell me why my line wasn't posted",
        function(on) ns.SetAuto("notes", on) end)
    refreshParts[#refreshParts + 1] = function() notes:SetChecked(ns.GetAuto("notes")) end
    local notesNote = area:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    notesNote:SetPoint("LEFT", notes.label, "RIGHT", 10, 0)
    notesNote:SetText("|cff999999Only you see it|r")
    y = y - 44

    -- Whispers, not group posts, and with no chance to set: one per person every half hour (Thanks.lua).
    AddHeading(area, y, "Say thanks")
    y = y - 20
    local thanks = AddCheckbox(area, 0, y, "Whisper a thank-you to strangers who buff you",
        function(on) ns.SetAuto("thanks", on) end)
    refreshParts[#refreshParts + 1] = function() thanks:SetChecked(ns.GetAuto("thanks")) end
    local thanksNote = area:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    thanksNote:SetPoint("LEFT", thanks.label, "RIGHT", 10, 0)
    thanksNote:SetText("|cff999999Spam protection built in|r")
    y = y - 30
    local gifts = AddCheckbox(area, 0, y, "Whisper a thank-you to anyone who trades you food, water or a healthstone",
        function(on) ns.SetAuto("gifts", on) end)
    refreshParts[#refreshParts + 1] = function() gifts:SetChecked(ns.GetAuto("gifts")) end
    y = y - 30
    local favours = AddCheckbox(area, 0, y, "Whisper a thank-you for resurrections, summons and opened lockboxes",
        function(on) ns.SetAuto("favours", on) end)
    refreshParts[#refreshParts + 1] = function() favours:SetChecked(ns.GetAuto("favours")) end
    y = y - 34
    y = AddWhisperVoice(area, y, refreshParts)
    area:SetHeight(-y)

    local defaults = AddButton(panel, 120, "Defaults", function() ns.ResetAuto() end)
    defaults:SetPoint("BOTTOMLEFT", 16, 12)

    local function Refresh()
        for _, part in ipairs(refreshParts) do part() end
    end

    panel.OnCommit = function() end
    panel.OnDefault = function() ns.ResetAuto() end
    panel.OnRefresh = Refresh
    panel:SetScript("OnShow", Refresh)
    refreshers[#refreshers + 1] = Refresh
    return panel
end

---------------------------------------------------------------------------
-- Registration
---------------------------------------------------------------------------

function ns.BuildOptions()
    if ns.optionsCategory then return true end
    if not (CreateFrame and Settings and Settings.RegisterCanvasLayoutCategory
            and Settings.RegisterAddOnCategory) then
        return false
    end

    local category = Settings.RegisterCanvasLayoutCategory(BuildMainPage(), PANEL_NAME)
    ns.optionsCategory = category

    if ns.GetAuto then
        local autoPanel = BuildAutomationPage()
        if Settings.RegisterCanvasLayoutSubcategory then
            ns.automationCategory = Settings.RegisterCanvasLayoutSubcategory(category, autoPanel, AUTO_PANEL_NAME)
        else
            -- Older settings code without sub-pages: give Automation its own entry.
            ns.automationCategory = Settings.RegisterCanvasLayoutCategory(autoPanel, PANEL_NAME .. " " .. AUTO_PANEL_NAME)
            Settings.RegisterAddOnCategory(ns.automationCategory)
        end
    end

    Settings.RegisterAddOnCategory(category)
    ns.RefreshOptions()
    return true
end

function ns.OpenOptions()
    if not ns.BuildOptions() then return false end
    if not OpenCategory(ns.optionsCategory) then
        ns.Print("open Esc > Options > AddOns > " .. PANEL_NAME .. ".")
    end
    return true
end
