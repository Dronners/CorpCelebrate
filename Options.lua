-- CorpCelebrate options: Esc > Options > AddOns > CorpCelebrate
--   Main page:  one tick box per persona; ticked personas' lines are mixed into one list.
--   Automation: post automatically on boss kills, wipes, loot rolls and ready checks.

local _, ns = ...

local PANEL_NAME = "CorpCelebrate"
local AUTO_PANEL_NAME = "Automation"
local ROW_HEIGHT = 40
local TOP_LIST_Y = -68
local FOOTER_HEIGHT = 44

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

-- The next value after current in a list, wrapping round.
local function NextIn(list, current)
    for i, v in ipairs(list) do
        if v == current then return list[i % #list + 1] end
    end
    return list[1]
end

---------------------------------------------------------------------------
-- Main page: personas
---------------------------------------------------------------------------

local function BuildPersonaPage()
    local panel = CreateFrame("Frame")
    panel.name = PANEL_NAME

    AddTitle(panel, PANEL_NAME, "Tick the personas you want in the mix. /corpwin, /corpwipe, /corploot, /corppull "
        .. "and /corpafk pick at random from every ticked persona. If nothing is ticked, the default persona is used.")

    local scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", 16, TOP_LIST_Y)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -34, FOOTER_HEIGHT)

    local content = CreateFrame("Frame", nil, scrollFrame)
    content:SetSize(560, math.max(1, #ns.personaOrder * ROW_HEIGHT))
    scrollFrame:SetScrollChild(content)

    local function SyncContentWidth()
        if scrollFrame.GetWidth then
            local w = scrollFrame:GetWidth()
            if w and w > 0 then content:SetWidth(w) end
        end
    end
    scrollFrame:SetScript("OnSizeChanged", SyncContentWidth)

    local checkboxes = {}
    local rowY = 0

    for _, id in ipairs(ns.personaOrder) do
        local persona = ns.personas[id]

        local preview = AddButton(content, 80, "Preview", function() ns.PreviewPersona(id) end)
        preview:SetPoint("TOPRIGHT", content, "TOPRIGHT", -4, rowY - 4)

        local cb = CreateFrame("CheckButton", nil, content, "UICheckButtonTemplate")
        cb:SetPoint("TOPLEFT", 0, rowY)
        cb:SetScript("OnClick", function(self)
            ns.SetPersonaEnabled(id, self:GetChecked() and true or false)
        end)

        local label = cb:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        label:SetPoint("TOPLEFT", cb, "TOPRIGHT", 4, -2)
        label:SetText(persona.name)

        local desc = cb:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        desc:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -3)
        desc:SetPoint("RIGHT", preview, "LEFT", -8, 0)
        desc:SetJustifyH("LEFT")
        desc:SetText(string.format("%s  (%d lines)", persona.description or "", ns.CountLines(id)))

        checkboxes[id] = cb
        rowY = rowY - ROW_HEIGHT
    end

    local function Refresh()
        SyncContentWidth()
        for id, cb in pairs(checkboxes) do
            cb:SetChecked(ns.IsPersonaEnabled(id))
        end
    end

    local tickAll = AddButton(panel, 120, "Tick all", function() ns.SetAllPersonas(true) end)
    tickAll:SetPoint("BOTTOMLEFT", 16, 12)
    local defaultOnly = AddButton(panel, 120, "Default only", function() ns.ResetPersonas() end)
    defaultOnly:SetPoint("LEFT", tickAll, "RIGHT", 8, 0)

    -- Settings are saved as soon as something is clicked, so commit has nothing to do.
    panel.OnCommit = function() end
    panel.OnDefault = function() ns.ResetPersonas() end
    panel.OnRefresh = Refresh
    panel:SetScript("OnShow", Refresh)
    refreshers[#refreshers + 1] = Refresh
    return panel
end

---------------------------------------------------------------------------
-- Automation page
---------------------------------------------------------------------------

local function BuildAutomationPage()
    local panel = CreateFrame("Frame")
    panel.name = AUTO_PANEL_NAME

    local _, intro = AddTitle(panel, AUTO_PANEL_NAME, "Post a line automatically when something happens, in party, "
        .. "raid or instance chat. Solo outdoors nothing is posted. If others in your group run CorpCelebrate, "
        .. "only one of you posts.")

    -- Everything below the intro scrolls, so it fits however tall the intro wraps or the window is.
    local scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", intro, "BOTTOMLEFT", 0, -10)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -34, FOOTER_HEIGHT)
    local area = CreateFrame("Frame", nil, scrollFrame)
    area:SetSize(560, 1)
    scrollFrame:SetScrollChild(area)
    scrollFrame:SetScript("OnSizeChanged", function()
        local w = scrollFrame.GetWidth and scrollFrame:GetWidth()
        if w and w > 0 then area:SetWidth(w) end
    end)

    local refreshParts = {}
    local y = 0

    local master = AddCheckbox(area, 0, y, "Post automatically", function(on) ns.SetAuto("enabled", on) end)
    refreshParts[#refreshParts + 1] = function() master:SetChecked(ns.GetAuto("enabled")) end
    local testY = y - 30 -- the test mode box goes here; made last so the boxes above keep their order
    y = y - 70

    AddHeading(area, y, "When")
    y = y - 22
    for _, trigger in ipairs(ns.AUTO_TRIGGERS) do
        local id = trigger.id
        local cb = AddCheckbox(area, 0, y, trigger.label .. "  |cff999999(" .. trigger.command .. ")|r",
            function(on) ns.SetAuto("triggers", id, on) end)
        local chance = AddButton(area, 110, "", function()
            ns.SetAuto("odds", id, NextIn(ns.AUTO_ODDS, ns.GetAuto("odds", id)))
        end)
        chance:SetPoint("TOPRIGHT", area, "TOPRIGHT", -4, y - 3)
        local first = CreateFrame("CheckButton", nil, area, "UICheckButtonTemplate")
        first:SetPoint("RIGHT", chance, "LEFT", -120, 0)
        first:SetScript("OnClick", function(self) ns.SetAuto("first", id, self:GetChecked() and true or false) end)
        local firstLabel = first:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        firstLabel:SetPoint("LEFT", first, "RIGHT", 2, 1)
        firstLabel:SetText("Always the first")
        -- Long trigger names are cut short rather than running into "Always the first".
        cb.label:SetPoint("RIGHT", first, "LEFT", -8, 0)
        cb.label:SetJustifyH("LEFT")
        if cb.label.SetWordWrap then cb.label:SetWordWrap(false) end
        refreshParts[#refreshParts + 1] = function()
            cb:SetChecked(ns.GetAuto("triggers", id))
            first:SetChecked(ns.GetAuto("first", id))
            local odds = ns.GetAuto("odds", id)
            chance:SetText(string.format("Chance: %d%%", ns.OddsPercent(odds)))
        end
        y = y - 30
    end

    local note = area:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    note:SetPoint("TOPLEFT", 4, y)
    note:SetPoint("RIGHT", area, "RIGHT", -4, 0)
    note:SetJustifyH("LEFT")
    note:SetText("\"Always the first\" means the first of its kind in each dungeon or raid. 20% works like "
        .. "drawing from a bag of five with one winner: each miss takes one out (25%, 33%, 50%, then certain), so it "
        .. "always posts by the fifth, then the bag refills.")
    y = y - 34

    AddHeading(area, y, "Where")
    y = y - 22
    for _, place in ipairs(ns.AUTO_PLACES) do
        local id = place.id
        local cb = AddCheckbox(area, 0, y, place.label, function(on) ns.SetAuto("places", id, on) end)
        refreshParts[#refreshParts + 1] = function() cb:SetChecked(ns.GetAuto("places", id)) end
        y = y - 30
    end
    y = y - 12

    local cooldownLabel = AddHeading(area, y, "At most one line of each kind every")
    local cooldown = AddButton(area, 110, "", function()
        ns.SetAuto("cooldown", NextIn(ns.AUTO_COOLDOWNS, ns.GetAuto("cooldown")))
    end)
    cooldown:SetPoint("LEFT", cooldownLabel, "RIGHT", 10, 0)
    area:SetHeight(-y + 40)
    refreshParts[#refreshParts + 1] = function()
        cooldown:SetText(string.format("%d seconds", ns.GetAuto("cooldown")))
    end

    local test = AddCheckbox(area, 0, testY, "Test mode: automatic lines show only in your chat window",
        function(on) ns.SetAuto("test", on) end)
    refreshParts[#refreshParts + 1] = function() test:SetChecked(ns.GetAuto("test")) end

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

    local category = Settings.RegisterCanvasLayoutCategory(BuildPersonaPage(), PANEL_NAME)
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
    local category = ns.optionsCategory
    local id = (category.GetID and category:GetID()) or category.ID
    local ok = Settings.OpenToCategory and pcall(Settings.OpenToCategory, id)
    if not ok then
        ns.Print("open Esc > Options > AddOns > " .. PANEL_NAME .. ".")
    end
    return true
end
