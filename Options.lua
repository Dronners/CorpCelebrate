-- CorpCelebrate options panel: Esc > Options > AddOns > CorpCelebrate
-- One tick box per persona. Ticked personas' lines are mixed into one list.

local _, ns = ...

local PANEL_NAME = "CorpCelebrate"
local ROW_HEIGHT = 40
local TOP_LIST_Y = -68
local FOOTER_HEIGHT = 44

function ns.BuildOptions()
    if ns.optionsCategory then return true end
    if not (CreateFrame and Settings and Settings.RegisterCanvasLayoutCategory
            and Settings.RegisterAddOnCategory) then
        return false
    end

    local panel = CreateFrame("Frame")
    panel.name = PANEL_NAME

    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText(PANEL_NAME)

    local intro = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    intro:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    intro:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
    intro:SetJustifyH("LEFT")
    intro:SetText("Tick the personas you want in the mix. /corpwin, /corpwipe, /corploot, /corppull and /corpafk "
        .. "pick at random from every ticked persona. If nothing is ticked, the default persona is used.")

    local scrollFrame = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", 16, TOP_LIST_Y)
    scrollFrame:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -34, FOOTER_HEIGHT)

    local content = CreateFrame("Frame", nil, scrollFrame)
    local totalHeight = math.max(1, #ns.personaOrder * ROW_HEIGHT)
    content:SetSize(560, totalHeight)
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

        local preview = CreateFrame("Button", nil, content, "UIPanelButtonTemplate")
        preview:SetSize(80, 22)
        preview:SetPoint("TOPRIGHT", content, "TOPRIGHT", -4, rowY - 4)
        preview:SetText("Preview")
        preview:SetScript("OnClick", function() ns.PreviewPersona(id) end)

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

    local tickAll = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
    tickAll:SetSize(120, 22)
    tickAll:SetPoint("BOTTOMLEFT", 16, 12)
    tickAll:SetText("Tick all")
    tickAll:SetScript("OnClick", function() ns.SetAllPersonas(true) end)

    local defaultOnly = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
    defaultOnly:SetSize(120, 22)
    defaultOnly:SetPoint("LEFT", tickAll, "RIGHT", 8, 0)
    defaultOnly:SetText("Default only")
    defaultOnly:SetScript("OnClick", function() ns.ResetPersonas() end)

    -- Settings are saved as soon as a box is clicked, so commit has nothing to do.
    panel.OnCommit = function() end
    panel.OnDefault = function() ns.ResetPersonas() end
    panel.OnRefresh = Refresh
    panel:SetScript("OnShow", Refresh)
    ns.RefreshOptions = Refresh

    local category = Settings.RegisterCanvasLayoutCategory(panel, PANEL_NAME)
    Settings.RegisterAddOnCategory(category)
    ns.optionsCategory = category
    Refresh()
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
