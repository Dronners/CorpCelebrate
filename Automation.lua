-- CorpCelebrate automation: post a line on game events. Off until the player turns it on.
--
--   Boss killed                    -> celebrations  (ENCOUNTER_END, success)
--   Boss wipe / whole group dead   -> wipes         (ENCOUNTER_END, failed / group scan)
--   Loot roll on blue or better    -> loot          (START_LOOT_ROLL)
--   Ready check                    -> pulls         (READY_CHECK)
--
-- If several people in the group run CorpCelebrate, each copy waits a random
-- moment, then tells the others it's answering this event with a hidden add-on
-- message. Copies that hear that first stay quiet, so the group gets one line.

local _, ns = ...

local PREFIX = "CorpCeleb"
local MIN_GAP = 10                       -- seconds; also how long another copy's claim holds
local DELAY_MIN, DELAY_SPREAD = 0.5, 2.0 -- random wait before answering an event
local LOOT_MIN_QUALITY = 3               -- 3 = blue (rare), 4 = purple (epic)

ns.AUTO_TRIGGERS = {
    { id = "win",  key = "celebrations", label = "Boss killed",                         command = "/corpwin" },
    { id = "wipe", key = "wipes",        label = "Boss wipe, or the whole group dead",  command = "/corpwipe" },
    { id = "loot", key = "loot",         label = "Loot roll on a blue or better item",  command = "/corploot" },
    { id = "pull", key = "pulls",        label = "Ready check",                         command = "/corppull" },
}
ns.AUTO_PLACES = {
    { id = "world",   label = "Open world (party and raid chat only)" },
    { id = "dungeon", label = "Dungeons" },
    { id = "raid",    label = "Raids" },
    { id = "pvp",     label = "Battlegrounds and arenas" },
}
ns.AUTO_CHANCES = { 100, 75, 50, 25 }
ns.AUTO_COOLDOWNS = { 10, 30, 60, 120 }

local DEFAULTS = {
    enabled  = false,
    triggers = { win = true, wipe = true, loot = true, pull = true },
    chance   = { win = 100, wipe = 100, loot = 50, pull = 50 },
    places   = { world = true, dungeon = true, raid = true, pvp = false },
    cooldown = 30,
}

local TRIGGER_BY_ID = {}
for _, t in ipairs(ns.AUTO_TRIGGERS) do TRIGGER_BY_ID[t.id] = t end

---------------------------------------------------------------------------
-- Settings: CorpCelebrateDB.auto holds only what the player has changed
---------------------------------------------------------------------------

local function AutoDB()
    local db = ns.GetDB()
    if type(db.auto) ~= "table" then db.auto = {} end
    for _, section in ipairs({ "triggers", "chance", "places" }) do
        if type(db.auto[section]) ~= "table" then db.auto[section] = {} end
    end
    return db.auto
end

-- ns.GetAuto("enabled"), ns.GetAuto("chance", "loot")
function ns.GetAuto(section, key)
    local auto = AutoDB()
    if key == nil then
        if auto[section] ~= nil then return auto[section] end
        return DEFAULTS[section]
    end
    if auto[section][key] ~= nil then return auto[section][key] end
    return DEFAULTS[section][key]
end

-- ns.SetAuto("enabled", true), ns.SetAuto("places", "raid", false)
function ns.SetAuto(section, key, value)
    local auto = AutoDB()
    if value == nil then
        auto[section] = key
    else
        auto[section][key] = value
    end
    if ns.RefreshOptions then ns.RefreshOptions() end
end

function ns.ResetAuto()
    ns.GetDB().auto = nil
    if ns.RefreshOptions then ns.RefreshOptions() end
end

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------

local function Now() return GetTime and GetTime() or 0 end

local function After(delay, fn)
    if C_Timer and C_Timer.After then C_Timer.After(delay, fn) else fn() end
end

function ns.CurrentPlace()
    if not IsInInstance then return "world" end
    local inInstance, instanceType = IsInInstance()
    if not inInstance then return "world" end
    if instanceType == "raid" then return "raid" end
    if instanceType == "pvp" or instanceType == "arena" then return "pvp" end
    return "dungeon"
end

local function IsMe(sender)
    local me = UnitName and UnitName("player")
    return me ~= nil and sender ~= nil and (sender == me or sender:match("^[^%-]+") == me)
end

-- Unit tokens for everyone in the group, including the player.
local function GroupUnits()
    local units = {}
    local raidSize, partySize
    if GetNumGroupMembers then
        local n = GetNumGroupMembers()
        if IsInRaid and IsInRaid() then raidSize = n else partySize = math.max(n - 1, 0) end
    else
        raidSize = GetNumRaidMembers and GetNumRaidMembers() or 0
        if raidSize == 0 then
            raidSize = nil
            partySize = GetNumPartyMembers and GetNumPartyMembers() or 0
        end
    end
    if raidSize then
        for i = 1, raidSize do units[#units + 1] = "raid" .. i end
    else
        units[1] = "player"
        for i = 1, partySize do units[#units + 1] = "party" .. i end
    end
    return units
end

-- True when in a group and nobody connected is alive.
local function AllGroupDead()
    local units = GroupUnits()
    if #units < 2 then return false end
    for _, unit in ipairs(units) do
        local connected = not UnitIsConnected or UnitIsConnected(unit)
        if UnitExists(unit) and connected and not UnitIsDeadOrGhost(unit) then
            return false
        end
    end
    return true
end

---------------------------------------------------------------------------
-- Triggering
---------------------------------------------------------------------------

-- When each trigger last fired here, or was claimed by another copy.
local lastFired = {}

local function TooSoon(id)
    local t = lastFired[id]
    return t ~= nil and (Now() - t) < math.max(MIN_GAP, ns.GetAuto("cooldown"))
end

local function Broadcast(id)
    local channel = ns.GetChatChannel()
    if channel == "SAY" then return end
    if C_ChatInfo and C_ChatInfo.SendAddonMessage then
        pcall(C_ChatInfo.SendAddonMessage, PREFIX, "CLAIM:" .. id, channel)
    end
end

-- Returns true if a post was scheduled (it may still lose to another copy or the dice).
function ns.AutoTrigger(id)
    local trigger = TRIGGER_BY_ID[id]
    if not trigger or not ns.GetAuto("enabled") or not ns.GetAuto("triggers", id) then return false end
    if not ns.GetAuto("places", ns.CurrentPlace()) then return false end
    if TooSoon(id) then return false end

    After(DELAY_MIN + math.random() * DELAY_SPREAD, function()
        if TooSoon(id) then return end -- another copy answered while we waited
        lastFired[id] = Now()
        Broadcast(id)
        -- Roll the chance after claiming, so the group's odds don't grow
        -- with the number of people running the add-on.
        if math.random(100) <= ns.GetAuto("chance", id) then
            ns.Post(trigger.key, true)
        end
    end)
    return true
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

local inEncounter = false
local groupWiped = false -- so one group wipe gives one line, until someone's alive again

local function CheckGroupWipe()
    if inEncounter then return end -- boss wipes are reported by ENCOUNTER_END
    if AllGroupDead() then
        if not groupWiped then
            groupWiped = true
            ns.AutoTrigger("wipe")
        end
    else
        groupWiped = false
    end
end

local function IsGroupUnit(unit)
    return unit == "player" or (unit and (unit:match("^party%d$") or unit:match("^raid%d+$"))) ~= nil
end

local handlers = {
    ENCOUNTER_START = function()
        inEncounter = true
    end,
    ENCOUNTER_END = function(_, _, _, _, success)
        inEncounter = false
        local won = success == 1 or success == true
        if not won then groupWiped = AllGroupDead() end
        ns.AutoTrigger(won and "win" or "wipe")
    end,
    START_LOOT_ROLL = function(rollID)
        local quality = GetLootRollItemInfo and select(4, GetLootRollItemInfo(rollID))
        if quality and quality >= LOOT_MIN_QUALITY then ns.AutoTrigger("loot") end
    end,
    READY_CHECK = function()
        ns.AutoTrigger("pull")
    end,
    PLAYER_DEAD = CheckGroupWipe,
    PLAYER_ALIVE = CheckGroupWipe,
    PLAYER_UNGHOST = CheckGroupWipe,
    UNIT_HEALTH = function(unit)
        if IsGroupUnit(unit) then CheckGroupWipe() end
    end,
    CHAT_MSG_ADDON = function(prefix, text, _, sender)
        if prefix ~= PREFIX or IsMe(sender) then return end
        local id = text and text:match("^CLAIM:(%a+)$")
        if id and TRIGGER_BY_ID[id] then lastFired[id] = Now() end
    end,
}

if CreateFrame then
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
        pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
    end
    local frame = CreateFrame("Frame")
    for event in pairs(handlers) do
        pcall(frame.RegisterEvent, frame, event)
    end
    frame:SetScript("OnEvent", function(_, event, ...)
        handlers[event](...)
    end)
end
