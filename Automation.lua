-- CorpCelebrate automation: post a line on game events. Off until the player turns it on.
--
--   Boss killed                    -> celebrations  (ENCOUNTER_END, success)
--   Boss wipe / whole group dead   -> wipes         (ENCOUNTER_END, failed / group scan)
--   Loot roll on blue or better    -> loot          (START_LOOT_ROLL)
--   Ready check                    -> pulls         (READY_CHECK)
--
-- If several people in the group run CorpCelebrate, each copy waits a random
-- moment, then tells the others it's answering this event with a hidden add-on
-- message. Copies that hear that first stay quiet. Copies that claim at almost
-- the same moment hear each other during a short confirmation window, and the
-- one whose Name-Realm sorts first posts, so the group gets one line.

local _, ns = ...

local PREFIX = "CorpCeleb"
local MIN_GAP = 10                       -- seconds; also how long another copy's claim holds
local DELAY_MIN, DELAY_SPREAD = 0.5, 2.0 -- random wait before answering an event
local CONFIRM = 1.2                      -- seconds to listen for rival claims after claiming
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

-- ns.GetAuto("enabled"), ns.GetAuto("chance", "loot"). Reading never creates saved tables.
function ns.GetAuto(section, key)
    local auto = CorpCelebrateDB and CorpCelebrateDB.auto
    local saved
    if type(auto) == "table" then saved = auto[section] end
    if key == nil then
        if saved ~= nil then return saved end
        return DEFAULTS[section]
    end
    if type(saved) == "table" and saved[key] ~= nil then return saved[key] end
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

-- Names are compared as Name-Realm, so same-named players on different realms
-- aren't mistaken for each other. A sender without a realm is on ours.
local function MyRealm()
    local realm = GetNormalizedRealmName and GetNormalizedRealmName()
    if (not realm or realm == "") and UnitFullName then realm = select(2, UnitFullName("player")) end
    if realm and realm ~= "" then return realm end
end

local function FullName(name)
    if not name or name:find("-", 1, true) then return name end
    local realm = MyRealm()
    return realm and (name .. "-" .. realm) or name
end

local function MyName()
    return FullName(UnitName and UnitName("player"))
end

local function IsMe(sender)
    local me = UnitName and UnitName("player")
    if not me or not sender then return false end
    if MyRealm() then return FullName(sender) == FullName(me) end
    return sender:match("^[^%-]+") == me -- realm unknown: best we can do
end

-- Unit tokens built once, so group scans don't create strings.
local RAID_UNITS, PARTY_UNITS = {}, { [0] = "player" }
for i = 1, 40 do RAID_UNITS[i] = "raid" .. i end
for i = 1, 4 do PARTY_UNITS[i] = "party" .. i end

-- The group's unit list and how many of it to scan (party lists start at 0, the player).
local function GroupList()
    if GetNumGroupMembers then
        local n = GetNumGroupMembers()
        if IsInRaid and IsInRaid() then return RAID_UNITS, 1, math.min(n, 40) end
        return PARTY_UNITS, 0, math.min(math.max(n - 1, 0), 4)
    end
    local raid = GetNumRaidMembers and GetNumRaidMembers() or 0
    if raid > 0 then return RAID_UNITS, 1, math.min(raid, 40) end
    return PARTY_UNITS, 0, math.min(GetNumPartyMembers and GetNumPartyMembers() or 0, 4)
end

local function IsPresent(unit)
    return UnitExists(unit) and (not UnitIsConnected or UnitIsConnected(unit))
end

local function IsAlive(unit)
    return IsPresent(unit) and not UnitIsDeadOrGhost(unit)
end

-- True when at least two group members are online and none of them is alive.
-- Offline members don't count either way.
local function AllGroupDead()
    local list, first, last = GroupList()
    local present = 0
    for i = first, last do
        local unit = list[i]
        if IsPresent(unit) then
            if not UnitIsDeadOrGhost(unit) then return false end
            present = present + 1
        end
    end
    return present >= 2
end

---------------------------------------------------------------------------
-- Triggering
---------------------------------------------------------------------------

-- When each trigger last fired here, or was claimed by another copy.
local lastFired = {}
local busy = {}     -- [id] = true while a post is waiting or confirming
local rivals = {}   -- [id] = { names that claimed it during our confirmation window }

local function TooSoon(id)
    local t = lastFired[id]
    return t ~= nil and (Now() - t) < math.max(MIN_GAP, ns.GetAuto("cooldown"))
end

-- Returns true if the claim went out (false solo, where there's nobody to tell).
local function Broadcast(id)
    local channel = ns.GetChatChannel()
    if channel == "SAY" or not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return false end
    return pcall(C_ChatInfo.SendAddonMessage, PREFIX, "CLAIM:" .. id, channel) and true or false
end

-- After claiming: post unless a rival copy claimed at the same moment and sorts first.
local function Finish(id)
    local me = MyName() or ""
    for name in pairs(rivals[id] or {}) do
        if name < me then me = nil break end
    end
    rivals[id], busy[id] = nil, nil
    -- Roll the chance after claiming, so the group's odds don't grow
    -- with the number of people running the add-on.
    if me and math.random(100) <= ns.GetAuto("chance", id) then
        ns.Post(TRIGGER_BY_ID[id].key, true)
    end
end

-- Returns true if a post was scheduled (it may still lose to another copy or the dice).
function ns.AutoTrigger(id)
    if not TRIGGER_BY_ID[id] or not ns.GetAuto("enabled") or not ns.GetAuto("triggers", id) then return false end
    if not ns.GetAuto("places", ns.CurrentPlace()) then return false end
    if busy[id] or TooSoon(id) then return false end

    busy[id] = true
    After(DELAY_MIN + math.random() * DELAY_SPREAD, function()
        if TooSoon(id) then busy[id] = nil return end -- another copy answered while we waited
        lastFired[id] = Now()
        if Broadcast(id) then
            rivals[id] = {}
            After(CONFIRM, function() Finish(id) end)
        else
            Finish(id)
        end
    end)
    return true
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

local inEncounter = false
local groupWiped = false -- so one group wipe gives one line, until someone's alive again

local function WatchingWipes()
    return ns.GetAuto("enabled") and ns.GetAuto("triggers", "wipe") and ns.GetAuto("places", ns.CurrentPlace())
end

-- Called when a group member's health or life changes. Only scans the whole
-- group when that member has just died and the group isn't already wiped.
local function CheckGroupWipe(unit)
    if inEncounter and IsEncounterInProgress and not IsEncounterInProgress() then
        inEncounter = false -- missed ENCOUNTER_END
    end
    if inEncounter or not WatchingWipes() then return end -- boss wipes come from ENCOUNTER_END
    if IsAlive(unit) then
        groupWiped = false
    elseif not groupWiped and AllGroupDead() then
        groupWiped = true
        ns.AutoTrigger("wipe")
    end
end

local function CheckPlayer() CheckGroupWipe("player") end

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
    PLAYER_ENTERING_WORLD = function()
        inEncounter = false -- zoned or reloaded mid-fight: ENCOUNTER_END may never come
    end,
    PLAYER_DEAD = CheckPlayer,
    PLAYER_ALIVE = CheckPlayer,
    PLAYER_UNGHOST = CheckPlayer,
    UNIT_HEALTH = function(unit)
        if IsGroupUnit(unit) then CheckGroupWipe(unit) end
    end,
    CHAT_MSG_ADDON = function(prefix, text, _, sender)
        if prefix ~= PREFIX or IsMe(sender) then return end
        local id = text and text:match("^CLAIM:(%a+)$")
        if not (id and TRIGGER_BY_ID[id]) then return end
        lastFired[id] = Now()
        if rivals[id] then rivals[id][FullName(sender)] = true end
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
