-- The button on the edge of the minimap. Drag it to move it; the main options page hides it.
-- Clicks and tooltip are shared with the Addon Compartment entry (CorpCelebrate.lua).

local ADDON_NAME, ns = ...

local ICON = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Icon"
local DEFAULT_ANGLE = 200 -- degrees anticlockwise from the right: lower left
local OUTSIDE = 5         -- how far past the minimap's edge the button's centre sits

local button

local function Saved()
    local db = ns.GetDB()
    if type(db.minimap) ~= "table" then db.minimap = {} end
    return db.minimap
end

local function Place()
    local angle = math.rad(tonumber(Saved().angle) or DEFAULT_ANGLE)
    local x, y = math.cos(angle), math.sin(angle)
    local w, h = Minimap:GetWidth() / 2 + OUTSIDE, Minimap:GetHeight() / 2 + OUTSIDE
    local shape = GetMinimapShape and GetMinimapShape() or "ROUND" -- set by add-ons that reshape the minimap
    if shape ~= "ROUND" then -- follow the square edge
        local stretch = 1 / math.max(math.abs(x), math.abs(y))
        x, y = x * stretch, y * stretch
    end
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", x * w, y * h)
end

local function FollowCursor()
    local mx, my = Minimap:GetCenter()
    local px, py = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    if not (mx and px and scale and scale > 0) then return end
    Saved().angle = math.deg(math.atan2(py / scale - my, px / scale - mx)) % 360
    Place()
end

local function StopDragging(self) self:SetScript("OnUpdate", nil) end

local function ShowTip(self) CorpCelebrate_OnAddonCompartmentEnter(ADDON_NAME, self) end

function ns.IsMinimapButtonShown() return not Saved().hide end

function ns.SetMinimapButtonShown(on)
    Saved().hide = not on or nil
    if button then button:SetShown(on and true or false) end
    if ns.RefreshOptions then ns.RefreshOptions() end
end

function ns.BuildMinimapButton()
    if button or not (Minimap and CreateFrame) then return end
    button = CreateFrame("Button", "CorpCelebrateMinimapButton", Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:RegisterForClicks("AnyUp")
    button:RegisterForDrag("LeftButton")
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ICON)
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER")
    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(50, 50)
    border:SetPoint("TOPLEFT")

    button:SetScript("OnClick", function(self, mouse)
        CorpCelebrate_OnAddonCompartmentClick(ADDON_NAME, mouse)
        if mouse == "RightButton" then ShowTip(self) end -- the tooltip says which mode is on
    end)
    button:SetScript("OnEnter", ShowTip)
    button:SetScript("OnLeave", CorpCelebrate_OnAddonCompartmentLeave)
    button:SetScript("OnDragStart", function(self)
        CorpCelebrate_OnAddonCompartmentLeave()
        self:SetScript("OnUpdate", FollowCursor)
    end)
    button:SetScript("OnDragStop", StopDragging)
    button:SetScript("OnHide", StopDragging)

    Place()
    button:SetShown(ns.IsMinimapButtonShown())
end
