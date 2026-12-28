-- CorpCelebrate automation: post a line on game events. Starts as
-- "Just me": only the player sees the lines until they choose "My group".
--
--   Boss killed                    -> celebrations  (ENCOUNTER_END, success)
--   Boss wipe / whole group dead   -> wipes         (ENCOUNTER_END, failed / group scan)
--   Loot roll on blue or better    -> loot          (START_LOOT_ROLL, not boss loot)
--   Ready check                    -> pulls         (READY_CHECK)
--   You or a group member levels up -> mydings, dings (PLAYER_LEVEL_UP, UNIT_LEVEL)
--
-- If several people in the group run CorpCelebrate, each copy waits a random
-- moment, then tells the others it's answering this event with a hidden add-on
-- message. Copies that hear that first stay quiet. Copies that claim at almost
-- the same moment hear each other during a short confirmation window, and the
-- one whose Name-Realm sorts first posts, so the group gets one line.
--
-- How often: the first of each trigger in a dungeon or raid can always post.
-- After that it's like drawing from a bag: 20% is a bag of five with one
-- winner. Each miss takes one out (1 in 4, 1 in 3, 1 in 2, then certain), and
-- the bag refills once it posts. So it posts once somewhere in every five. The copy
-- that claims an event rolls the dice and sends the result with its claim,
-- so every copy in the group keeps the same count.
--
-- Boss kills wait for the loot rolls to finish, or nobody would see the line go by.

local ADDON_NAME, ns = ...

local PREFIX = "CorpCeleb"
local MIN_GAP = 30                       -- seconds between two lines of the same kind (not level-ups)
local DELAY_MIN, DELAY_SPREAD = 0.5, 2.0 -- random wait before answering an event
local CONFIRM = 1.2                      -- seconds to listen for rival claims after claiming
local LOCK_WAIT = 120                    -- seconds to wait for the game to let add-ons chat again
local BOSS_LOOT = 180                    -- loot rolls this soon after a boss kill are the boss's loot
local ENCOUNTER_LOOT_GRACE = 10          -- seconds: covers loot starting just before ENCOUNTER_END arrives
local ROLLS_START = 8                    -- after a boss kill, give the loot rolls this long to start
local ROLLS_QUIET = 3                    -- then post once the loot chat has been quiet this long
local ROLLS_STALLED = 10                 -- or this long, if someone still hasn't rolled
local ROLL_LIFE = 65                     -- a roll lasts a minute; forget any we never heard the end of
local ROLLS_MAX = 45                     -- but never later than this after the kill
local LOOT_MIN_QUALITY = 3               -- 3 = blue (rare), 4 = purple (epic)

ns.AUTO_TRIGGERS = {
    { id = "win",  key = "celebrations", label = "Boss killed", },
    { id = "wipe", key = "wipes",        label = "Boss wipe or group wipe", },
    { id = "loot", key = "loot",         label = "Loot roll, blue or better (not bosses)", },
    { id = "pull", key = "pulls",        label = "Ready check", },
    { id = "ding", key = "dings",        label = "Someone levels up", },
}
ns.AUTO_PLACES = {
    { id = "world",   label = "Open world (when you're in a group)" },
    { id = "dungeon", label = "Dungeons" },
    { id = "raid",    label = "Raids" },
    { id = "pvp",     label = "Battlegrounds and arenas" },
}
ns.AUTO_ODDS = { 1, 2, 3, 4, 5, 10 } -- bag sizes: shown as 100%, 50%, 33%, 25%, 20%, 10%

-- A bag of N shown as a percentage.
function ns.OddsPercent(n) return math.floor(100 / n + 0.5) end

local DEFAULTS = {
    whisperAs = "group", -- or a persona id, for thank-you whispers
    enabled  = true,
    test     = true,  -- "Just me": lines go to your own chat window only
    triggers = { win = true, wipe = true, loot = true, pull = true, ding = true },
    first    = { win = true, wipe = true, loot = false, pull = true, ding = true },
    odds     = { win = 5, wipe = 4, loot = 5, pull = 5, ding = 1 }, -- level-ups are rare, so always
    places   = { world = true, dungeon = true, raid = false, pvp = false },
    notes    = true,  -- say so when another copy's line goes out instead of ours
    thanks   = false, -- whisper strangers who buff you (Thanks.lua)
    gifts    = false, -- whisper anyone who trades you food, water or a healthstone (Thanks.lua)
    favours  = false, -- whisper whoever resurrects or summons you, or opens your lockbox (Thanks.lua)
}

local TRIGGER_BY_ID = {}
for _, t in ipairs(ns.AUTO_TRIGGERS) do TRIGGER_BY_ID[t.id] = t end

---------------------------------------------------------------------------
-- Settings: CorpCelebrateDB.auto holds only what the player has changed
---------------------------------------------------------------------------

local function AutoDB()
    local db = ns.GetDB()
    if type(db.auto) ~= "table" then db.auto = {} end
    db.auto.chance, db.auto.rising, db.auto.cooldown = nil, nil, nil -- settings that no longer exist
    for _, section in ipairs({ "triggers", "first", "odds", "places" }) do
        if type(db.auto[section]) ~= "table" then db.auto[section] = {} end
    end
    return db.auto
end

-- ns.GetAuto("enabled"), ns.GetAuto("odds", "loot"). Reading never creates saved tables.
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

local eventFrame
local SyncHealthWatch

-- ns.SetAuto("enabled", true), ns.SetAuto("places", "raid", false)
function ns.SetAuto(section, key, value)
    local auto = AutoDB()
    if value == nil then
        auto[section] = key
    else
        auto[section][key] = value
    end
    if SyncHealthWatch then SyncHealthWatch() end
    if section == "whisperAs" then ns.InvalidatePools() -- which also refreshes the options
    elseif ns.RefreshOptions then ns.RefreshOptions() end
end

-- "Post automatically" and test mode as the single choice the options page shows:
-- "off", "test" (only you see the lines) or "group".
function ns.GetMode()
    if not ns.GetAuto("enabled") then return "off" end
    return ns.GetAuto("test") and "test" or "group"
end

function ns.SetMode(mode)
    ns.SetAuto("test", mode == "test")
    ns.SetAuto("enabled", mode ~= "off")
end

function ns.ResetAuto()
    ns.GetDB().auto = nil
    if SyncHealthWatch then SyncHealthWatch() end
    ns.InvalidatePools()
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
-- WoW Forever has no realms: names are "First Surname" there, and used as they come.
local function MyRealm()
    if ns.HasSurnames() then return nil end
    local realm = GetNormalizedRealmName and GetNormalizedRealmName()
    if (not realm or realm == "") and UnitFullName then realm = select(2, UnitFullName("player")) end
    if realm and realm ~= "" then return realm end
end

local function FullName(name)
    if not name or name:find("-", 1, true) then return name end
    local realm = MyRealm()
    return realm and (name .. "-" .. realm) or name
end

-- For showing to the player: the realm only when it isn't ours.
local function ShortName(name)
    local short, realm = name:match("^([^%-]+)%-(.+)$")
    if short and realm == MyRealm() then return short end
    return name
end

-- The game can name us differently as a sender than UnitName does,
-- and it sends our own messages back to us. So before our first message we
-- send "ME:<random token>": whoever that comes back from is us, spelled the way the
-- other copies see it too.
local senderName
local myToken

local function MyName()
    if senderName then return senderName end
    if not UnitName then return nil end
    if ns.HasSurnames() then return ns.Address(UnitName("player")) end
    return FullName((UnitName("player")))
end

local function IsMe(sender)
    if senderName then return FullName(sender) == senderName end
    if ns.HasSurnames() then return sender ~= nil and sender == MyName() end
    local me = UnitName and UnitName("player")
    if not me or not sender then return false end
    if MyRealm() then return FullName(sender) == FullName(me) end
    return sender:match("^[^%-]+") == me -- realm unknown: best we can do
end

-- Unit tokens built once, so group scans and membership checks don't allocate strings or run patterns.
local RAID_UNITS, PARTY_UNITS, GROUP_UNIT_SET = {}, { [0] = "player" }, { player = true }
for i = 1, 40 do
    local u = "raid" .. i
    RAID_UNITS[i] = u
    GROUP_UNIT_SET[u] = true
end
for i = 1, 4 do
    local u = "party" .. i
    PARTY_UNITS[i] = u
    GROUP_UNIT_SET[u] = true
end

local function InGroup()
    if IsInRaid and IsInRaid() then return true end
    if IsInGroup and IsInGroup() then return true end
    if LE_PARTY_CATEGORY_INSTANCE and IsInGroup and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return true end
    if GetNumRaidMembers and GetNumRaidMembers() > 0 then return true end
    if GetNumPartyMembers and GetNumPartyMembers() > 0 then return true end
    return false
end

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

-- The tables below are kept per event. An event's key is its trigger's id, except that
-- each level-up is an event of its own, "ding:<player's guid>:<level>", so several people
-- can level at once and each gets a line. Every copy in the group makes the same key.
local function TriggerId(key) return key:match("^%a+") end

local function IsEventKey(key)
    return (TRIGGER_BY_ID[key] and key ~= "ding") or key:find("^ding:[^:]+:%d+$") ~= nil
end

-- When each event last fired here, or was claimed by another copy.
local lastFired = {}
local busy = {}     -- [key] = true while our own post is waiting or confirming
local wanted = {}   -- [key] = true while this copy means to answer an event nobody has settled yet
local dings = {}    -- [key] = { name =, level = }: level-ups we've seen; no name when it's ours
local triggerContext = {} -- [key] = { boss = ... }: extra context for the pending post
local windows = {}  -- [key] = { [Name-Realm] = posted? }: claims heard for the event being settled

local function Clock() return time and time() or Now() end -- wall clock: survives /reload and logout

-- The current run: which dungeon or raid, and the group's shared counts.
-- Kept in saved variables so a /reload mid-run doesn't start over.
local function RunState(create)
    local db = CorpCelebrateDB
    local run = type(db) == "table" and db.autoRun or nil
    if type(run) ~= "table" then
        if not create then return nil end
        run = {}
        ns.GetDB().autoRun = run
    end
    if type(run.seen) ~= "table" then run.seen = {} end
    if type(run.misses) ~= "table" then run.misses = {} end
    return run
end

-- This event's odds: it posts with a chance of 1 in the number returned.
-- A bag of N with one winner, one taken out per miss.
function ns.AutoOdds(id)
    local run = RunState(false)
    if ns.GetAuto("first", id) and not (run and run.seen[id]) then return 1 end
    local left = ns.GetAuto("odds", id) - ((run and run.misses[id]) or 0)
    return math.max(left, 1)
end

-- Every copy records the winning claim's result, so the group shares one count.
local function Record(id, posted)
    local run = RunState(true)
    run.seen[id] = true
    run.misses[id] = posted and 0 or (run.misses[id] or 0) + 1
end

function ns.ResetAutoCounts()
    local run = RunState(true)
    run.seen, run.misses = {}, {}
end

-- When each loot roll still going started, by the loot it belongs to, and when the loot chat last moved.
local rolls = {}
local lastLootChat = 0

local function StillRolling()
    for loot, started in pairs(rolls) do
        if Now() - started > ROLL_LIFE then rolls[loot] = nil end
    end
    return next(rolls) ~= nil
end

local function AnsweredSince(key, t) return lastFired[key] ~= nil and lastFired[key] >= t end

-- Calls fn once the boss's loot has been rolled for, or another copy has answered.
local function AfterRolls(key, fn)
    if not (C_Timer and C_Timer.After) then return fn() end
    local killed = Now()
    local function Look()
        local waited, quiet, rolling = Now() - killed, Now() - lastLootChat, StillRolling()
        if AnsweredSince(key, killed) or waited >= ROLLS_MAX
            or (waited >= ROLLS_START and quiet >= (rolling and ROLLS_STALLED or ROLLS_QUIET)) then
            ns.Log(TriggerId(key), "waited", math.floor(waited), "seconds for the loot", rolling and "- still rolling" or "")
            fn()
        else
            After(1, Look)
        end
    end
    After(1, Look)
end

local function TooSoon(key)
    local t = lastFired[key]
    return t ~= nil and (Now() - t) < MIN_GAP
end

local function Send(text, channel)
    if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return false end
    if not senderName then
        myToken = myToken or string.format("%d-%d", math.random(1000000), math.random(1000000))
        pcall(C_ChatInfo.SendAddonMessage, PREFIX, "ME:" .. myToken, channel)
    end
    return pcall(C_ChatInfo.SendAddonMessage, PREFIX, text, channel) and true or false
end

-- Our ME message came back: remember the name on it, and move any claim we've
-- already made to that name.
local function LearnMyName(sender)
    local old, new = MyName() or "", FullName(sender)
    senderName = new
    if old == new then return end
    ns.Log("the game calls us", new, "- not", old)
    for _, claims in pairs(windows) do
        if claims[old] ~= nil then claims[new], claims[old] = claims[old], nil end
    end
end

-- Returns true if the claim went out (false solo, where there's nobody to tell).
local function Broadcast(key, posting)
    local channel = ns.GetChatChannel()
    if channel == "SAY" or not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return false end
    local text = "CLAIM:" .. key .. ":" .. (posting and "1" or "0")
    return Send(text, channel)
end

local function ClearContext(key)
    triggerContext[key] = nil
    dings[key] = nil
end

local function PostLine(key)
    local ding = dings[key]
    local ctx = triggerContext[key]
    ClearContext(key)
    if ding then return ns.PostDing(ding.name, ding.level, true, nil, ding.class) end
    return ns.Post(TRIGGER_BY_ID[key].key, true, nil, ctx)
end

-- Without this, losing to another copy looks like the add-on is broken.
-- Only the first note ever says how to turn them off.
local function NoteHeldBack(id, winner)
    if not ns.GetAuto("notes") then return end
    ns.Print(string.format("your line wasn't posted (%s): %s's CorpCelebrate posted first, and only one of you "
        .. "posts each time.", TRIGGER_BY_ID[id].label:lower(), ShortName(winner)))
    local db = ns.GetDB()
    if not db.notesExplained then
        db.notesExplained = true
        ns.Print("you can turn these notes off in Esc > Options > AddOns > CorpCelebrate > Automation.")
    end
end

-- The window closes: the claim whose Name-Realm sorts first wins. Every copy,
-- claimer or bystander, records the winner's result, and only the winner posts.
local function CloseWindow(key)
    local id = TriggerId(key)
    local claims = windows[key]
    windows[key] = nil
    local me = MyName() or ""
    local winner
    for name in pairs(claims) do
        if not winner or name < winner then winner = name end
    end
    if claims[me] ~= nil then busy[key] = nil end
    if winner ~= me then ns.Log(id, "answered by", winner) end
    Record(id, claims[winner])
    -- Only when their line went out: if their dice said no, nobody posted and there's nothing to explain.
    if winner ~= me and wanted[key] and claims[winner] then NoteHeldBack(id, winner) end
    wanted[key] = nil
    if winner == me and claims[me] then PostLine(key) elseif not busy[key] then ClearContext(key) end
end

-- The first claim for an event, ours or another copy's, opens a short window;
-- claims made at almost the same moment land in it too. Settled when it closes,
-- even if this copy posted too recently to answer, so every copy's count stays the same.
local function AddClaim(key, name, posted)
    if windows[key] then
        windows[key][name] = posted
        return
    end
    windows[key] = { [name] = posted }
    After(CONFIRM, function() CloseWindow(key) end)
end

-- "Just me" is how the add-on starts, so the first line ever says how to share them.
local function ExplainJustMe()
    local db = ns.GetDB()
    if db.justMeExplained then return end
    db.justMeExplained = true
    ns.Print("only you can see these lines. To share them with your group, choose My group in "
        .. "Esc > Options > AddOns > CorpCelebrate > Automation.")
end

-- key is only needed for level-ups. ctx carries optional placeholder values (e.g. { boss = ... })
-- and is stored only once the trigger is actually accepted, so skipped triggers never clobber a pending post.
function ns.AutoTrigger(id, key, ctx)
    key = key or id
    if not TRIGGER_BY_ID[id] or not ns.GetAuto("enabled") or not ns.GetAuto("triggers", id) then
        return false
    end
    if not ns.GetAuto("places", ns.CurrentPlace()) then
        ns.Log(id, "skipped: place unticked:", ns.CurrentPlace())
        return false
    end
    if windows[key] then wanted[key] = true end -- another copy claimed before our game told us of the event
    if busy[key] or TooSoon(key) then
        ns.Log(id, "skipped:", busy[key] and "already answering one" or "too soon after the last")
        return false
    end

    busy[key], wanted[key] = true, true
    if ctx then
        if ctx.ding then dings[key] = ctx else triggerContext[key] = ctx end
    else
        triggerContext[key] = nil
    end
    local asked = Now()
    local giveUp = asked + LOCK_WAIT
    local function Answer()
        if TooSoon(key) or AnsweredSince(key, asked) then -- another copy answered while we waited
            busy[key] = nil
            ClearContext(key)
            ns.Log(id, "skipped: another copy answered")
            return
        end
        -- Chat can stay locked for a while after a boss dies. Wait before claiming, as claims
        -- to the other copies are blocked too. The wait is random so they don't all wake at once.
        if not ns.GetAuto("test") and ns.ChatLocked() then
            if Now() < giveUp and C_Timer and C_Timer.After then
                After(DELAY_MIN + math.random() * DELAY_SPREAD, Answer)
            else
                busy[key], wanted[key] = nil, nil
                ClearContext(key)
                ns.Log(id, "gave up: chat locked")
                ns.Print("no line for " .. TRIGGER_BY_ID[id].label:lower() .. ": the game is blocking add-on chat.")
            end
            return
        end
        lastFired[key] = Now()
        -- One roll for the whole group, so the odds don't grow with the
        -- number of people running the add-on.
        local odds = ns.AutoOdds(id)
        local posting = math.random(odds) == 1
        ns.Log(id, "rolled 1 in", odds, posting and "- posting" or "- no line")
        if ns.GetAuto("test") then -- tell nobody, so the group's real posts carry on as normal
            busy[key], wanted[key] = nil, nil
            Record(id, posting)
            if posting then
                if PostLine(key) then ExplainJustMe() end
            else
                ClearContext(key)
            end
        elseif Broadcast(key, posting) then
            AddClaim(key, MyName() or "", posting)
        else -- solo: nobody to agree with
            busy[key], wanted[key] = nil, nil
            Record(id, posting)
            if posting then PostLine(key) else ClearContext(key) end
        end
    end
    local function Wait() After(DELAY_MIN + math.random() * DELAY_SPREAD, Answer) end
    if id == "win" then AfterRolls(key, Wait) else Wait() end
    return true
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

local inEncounter = false
local encounterName -- fallback boss name from ENCOUNTER_START if ENCOUNTER_END omits it
local encounterEndedAt -- when IsEncounterInProgress flipped false before ENCOUNTER_END
local bossKilledAt -- when the last boss died
local FRESH_AFTER = 30 * 60 -- back in the same place after this long away counts as a new run
local groupWiped = false -- so one group wipe gives one line, until the group's back on its feet
local knownDead = {} -- [guid] = true: deaths already counted, so a ghost isn't taken for a new one
local healthRegistered = false

local function WatchingWipes()
    return ns.GetAuto("enabled") and ns.GetAuto("triggers", "wipe") and ns.GetAuto("places", ns.CurrentPlace())
end

local function PlayerIsDead()
    if not UnitIsDeadOrGhost then return false end
    local ok, dead = pcall(UnitIsDeadOrGhost, "player")
    return ok and ns.Readable(dead) and dead and true or false
end

-- Only listen to UNIT_HEALTH when group-wipe detection is active and either outside a boss fight
-- or after the player has died (so a missed ENCOUNTER_END while dead still catches the rest of the wipe).
SyncHealthWatch = function()
    if not eventFrame then return end
    local want = WatchingWipes() and InGroup() and (not inEncounter or PlayerIsDead())
    if want == healthRegistered then return end
    healthRegistered = want
    if want then
        pcall(eventFrame.RegisterEvent, eventFrame, "UNIT_HEALTH")
    else
        pcall(eventFrame.UnregisterEvent, eventFrame, "UNIT_HEALTH")
    end
end
ns.SyncHealthWatch = SyncHealthWatch

-- Recovers if the game never fired ENCOUNTER_END (e.g. boss reset/evade).
local function CheckEncounterEnded()
    if inEncounter and IsEncounterInProgress and not IsEncounterInProgress() then
        inEncounter = false
        encounterName = nil
        encounterEndedAt = Now()
        SyncHealthWatch()
    end
end

-- By guid, because party1, party2... are renumbered when someone leaves.
local function WhoIs(unit)
    local ok, guid = pcall(UnitGUID, unit)
    return ok and ns.Readable(guid) and guid or unit
end

local function NoteTheDead()
    local list, first, last = GroupList()
    for i = first, last do
        local unit = list[i]
        if IsPresent(unit) and UnitIsDeadOrGhost(unit) then knownDead[WhoIs(unit)] = true end
    end
end

local function TwoAlive()
    local list, first, last = GroupList()
    local alive = 0
    for i = first, last do
        if IsAlive(list[i]) then alive = alive + 1 end
        if alive == 2 then return true end
    end
    return false
end

-- Called when a group member's health or life changes. A wipe is the moment the last one
-- standing dies: someone leaving, or a ghost releasing, doesn't make one. After a wipe, two
-- people have to be up again before there can be another.
local function CheckGroupWipe(unit)
    CheckEncounterEnded()
    local alive = IsAlive(unit)
    if alive then knownDead[WhoIs(unit)] = nil end
    if inEncounter then
        if unit == "player" then SyncHealthWatch() end
        return -- boss wipes come from ENCOUNTER_END
    end
    if alive then
        if groupWiped and TwoAlive() then groupWiped = false end
        return
    end
    if not IsPresent(unit) then return end -- logged off, not died
    local who = WhoIs(unit)
    if knownDead[who] then return end
    knownDead[who] = true
    if WatchingWipes() and not groupWiped and AllGroupDead() then
        groupWiped = true
        ns.AutoTrigger("wipe")
    end
end

local function CheckPlayer() CheckGroupWipe("player") end

local function IsGroupUnit(unit)
    return unit ~= nil and GROUP_UNIT_SET[unit] == true
end

---------------------------------------------------------------------------
-- Level-ups
---------------------------------------------------------------------------

local levels = {} -- [guid] = last known level of each group member

local function OnDing(guid, name, level, className)
    ns.Log("level-up:", name or "me", level)
    if not guid or not ns.Readable(guid) then return end
    local key = "ding:" .. guid .. ":" .. level
    ns.AutoTrigger("ding", key, { ding = true, name = name, level = level, class = className })
end

local function LevelOf(unit)
    local guid, level = UnitGUID(unit), UnitLevel(unit)
    if not (ns.Readable(guid) and ns.Readable(level)) then return end
    if guid and level and level > 0 then return guid, level end -- 0 or -1: not known yet
end

-- Learn newcomers' levels and forget people who've left. Levels we already have
-- are left alone, so a level-up isn't missed if this runs just before UNIT_LEVEL.
local function LearnLevels()
    local list, first, last = GroupList()
    local current = {}
    for i = first, last do
        local guid, level = LevelOf(list[i])
        if guid then current[guid] = levels[guid] or level end
    end
    levels = current
end

local function CheckLevel(unit)
    local guid, level = LevelOf(unit)
    local me = UnitGUID("player")
    if not guid or not ns.Readable(me) or guid == me then return end -- ours comes from PLAYER_LEVEL_UP
    local old = levels[guid]
    levels[guid] = level
    if not old or level <= old then return end
    local name = UnitName(unit)
    local className = UnitClass and (UnitClass(unit))
    if not (ns.Readable(className) and type(className) == "string" and className ~= "") then className = nil end
    if name and ns.Readable(name) then OnDing(guid, name, level, className) end
end

---------------------------------------------------------------------------
-- /corp who: ask the group who runs CorpCelebrate
---------------------------------------------------------------------------

local WHO_WAIT = 3       -- seconds to collect answers
local REPLY_SPREAD = 1.5 -- answers are spread out so a raid doesn't all reply at once
local whoReplies         -- { [Name-Realm] = "1.4.0, automatic on" } while asking

local function Version()
    local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    return get and get(ADDON_NAME, "Version") or "?"
end

function ns.Who()
    local channel = ns.GetChatChannel()
    if channel == "SAY" then
        ns.Print("you're not in a group, so there's nobody to ask.")
        return
    end
    if whoReplies then return end -- already asking
    whoReplies = {}
    if not Send("WHO", channel) then
        whoReplies = nil
        ns.Print("couldn't send the question; add-on messages may be blocked here.")
        return
    end
    ns.Print("asking your group who has CorpCelebrate...")
    After(WHO_WAIT, function()
        local names = {}
        for name, info in pairs(whoReplies) do names[#names + 1] = ShortName(name) .. " (" .. info .. ")" end
        whoReplies = nil
        table.sort(names)
        if #names == 0 then
            ns.Print("nobody else in your group has CorpCelebrate (or add-on messages aren't getting through).")
        else
            ns.Print(string.format("%d other%s in your group ha%s it: %s", #names, #names == 1 and "" or "s",
                #names == 1 and "s" or "ve", table.concat(names, ", ")))
            ns.Print("only one of you posts each time, so there's no spam.")
        end
    end)
end

-- Returns true if the message was part of /corp who.
function ns.HandleWho(text, channel, sender)
    if text == "WHO" then
        local reply = "HERE:" .. Version() .. ":" .. (ns.GetAuto("enabled") and (ns.GetAuto("test") and "test" or "on") or "off")
        After(math.random() * REPLY_SPREAD, function() Send(reply, channel) end)
        return true
    end
    local version, auto = (text or ""):match("^HERE:([^:]+):(%a+)$")
    if version then
        if whoReplies then
            whoReplies[FullName(sender)] = version .. ", automatic " .. (auto == "on" and "on" or auto == "test" and "in test mode" or "off")
        end
        return true
    end
    return false
end

-- The boss kill already gets a line, so its loot doesn't get another. The game doesn't
-- say what dropped an item, so go by time. The roll can start just before ENCOUNTER_END,
-- even after IsEncounterInProgress flips false, so keep a brief grace window after it ends.
local function IsBossLoot()
    CheckEncounterEnded()
    return inEncounter
        or (bossKilledAt ~= nil and Now() - bossKilledAt < BOSS_LOOT)
        or (encounterEndedAt ~= nil and Now() - encounterEndedAt < ENCOUNTER_LOOT_GRACE)
end

local handlers = {
    ENCOUNTER_START = function(encounterID, name)
        ns.Log("ENCOUNTER_START", encounterID, name)
        inEncounter = true
        encounterEndedAt = nil
        encounterName = ns.Readable(name) and type(name) == "string" and name ~= "" and name or nil
        SyncHealthWatch()
    end,
    ENCOUNTER_END = function(encounterID, name, _, _, success)
        ns.Log("ENCOUNTER_END", encounterID, name, "success:", success)
        local fallback = encounterName
        inEncounter = false
        encounterName = nil
        encounterEndedAt = nil
        SyncHealthWatch()
        local won = success == 1 or success == true
        local id = won and "win" or "wipe"
        if won then bossKilledAt = Now() else groupWiped = AllGroupDead() end
        NoteTheDead()
        local boss = (ns.Readable(name) and type(name) == "string" and name ~= "" and name) or fallback
        ns.AutoTrigger(id, nil, boss and { boss = boss } or nil)
    end,
    CHAT_MSG_LOOT = function() lastLootChat = Now() end,
    LOOT_ROLLS_COMPLETE = function(loot)
        ns.Log("LOOT_ROLLS_COMPLETE")
        lastLootChat = Now()
        rolls.unknown = nil
        if ns.Readable(loot) and loot then rolls[loot] = nil end
    end,
    START_LOOT_ROLL = function(rollID, _, loot)
        lastLootChat = Now()
        rolls[ns.Readable(loot) and loot or "unknown"] = Now()
        local itemName, quality
        if GetLootRollItemInfo then
            local _, name, _, q = GetLootRollItemInfo(rollID)
            itemName, quality = name, q
        end
        ns.Log("START_LOOT_ROLL quality:", quality)
        if not ns.Readable(quality) or not quality or quality < LOOT_MIN_QUALITY then return end
        if IsBossLoot() then
            ns.Log("loot skipped: from a boss")
        else
            local item = ns.Readable(itemName) and type(itemName) == "string" and itemName ~= "" and itemName or nil
            ns.AutoTrigger("loot", nil, item and { item = item } or nil)
        end
    end,
    -- Some bosses may die without an ENCOUNTER_END; their loot is still boss loot.
    BOSS_KILL = function(encounterID, name)
        ns.Log("BOSS_KILL", encounterID, name)
        bossKilledAt = Now()
        CheckEncounterEnded()
    end,
    -- Combat ending is a cheap moment to notice a missed ENCOUNTER_END.
    PLAYER_REGEN_ENABLED = CheckEncounterEnded,
    -- Only logged: sends the game refuses.
    ADDON_ACTION_BLOCKED = function(addon, action)
        if addon == ADDON_NAME then ns.Log("BLOCKED by the game:", action) end
    end,
    ADDON_ACTION_FORBIDDEN = function(addon, action)
        if addon == ADDON_NAME then ns.Log("FORBIDDEN by the game:", action) end
    end,
    READY_CHECK = function()
        ns.AutoTrigger("pull")
    end,
    PLAYER_LEVEL_UP = function(level) OnDing(UnitGUID("player"), nil, level) end,
    UNIT_LEVEL = function(unit)
        if unit ~= "player" and IsGroupUnit(unit) then CheckLevel(unit) end
    end,
    GROUP_ROSTER_UPDATE = function()
        LearnLevels()
        SyncHealthWatch()
    end,
    PLAYER_ENTERING_WORLD = function(isInitialLogin)
        LearnLevels()
        inEncounter = false -- zoned or reloaded mid-fight: ENCOUNTER_END may never come
        encounterName = nil
        encounterEndedAt = nil
        SyncHealthWatch()
        NoteTheDead() -- a /reload as a ghost isn't a fresh death
        local run = RunState(true)
        if isInitialLogin and run.loggedOutAt and (Clock() - run.loggedOutAt) > FRESH_AFTER then
            run.instance, run.leftAt = nil, nil -- logged out a while: whatever comes next is a new run
            ns.ResetAutoCounts()
        end
        run.loggedOutAt = nil
        local inInstance = IsInInstance and IsInInstance()
        if not inInstance then
            if run.instance and not run.leftAt then run.leftAt = Clock() end
            return
        end
        local key
        if GetInstanceInfo then
            local name, _, difficulty, _, _, _, _, instanceID = GetInstanceInfo()
            key = tostring(instanceID or name) .. ":" .. tostring(difficulty)
        end
        key = key or "instance"
        local stale = run.leftAt and (Clock() - run.leftAt) > FRESH_AFTER
        -- A corpse run or /reload in the same place carries on; anywhere else starts over.
        if key ~= run.instance or stale then ns.ResetAutoCounts() end
        run.instance, run.leftAt = key, nil
    end,
    PLAYER_LOGOUT = function()
        local run = RunState(false)
        if run then run.loggedOutAt = Clock() end
    end,
    PLAYER_DEAD = CheckPlayer,
    PLAYER_ALIVE = CheckPlayer,
    PLAYER_UNGHOST = CheckPlayer,
    UNIT_HEALTH = function(unit)
        if IsGroupUnit(unit) then CheckGroupWipe(unit) end
    end,
    CHAT_MSG_ADDON = function(prefix, text, channel, sender)
        if prefix ~= PREFIX then return end
        if myToken and text == "ME:" .. myToken then
            if not senderName then LearnMyName(sender) end
            return
        end
        if IsMe(sender) then return end
        if ns.HandleWho(text, channel, sender) then return end
        local key, flag = (text or ""):match("^CLAIM:(.+):([01])$")
        if not key then key = (text or ""):match("^CLAIM:(%a+)$") end -- old copies send no result
        if not (key and IsEventKey(key)) then return end
        if ns.GetAuto("test") then return end -- "Just me" lines don't compete with the group's
        AddClaim(key, FullName(sender), flag ~= "0") -- a claim without a result counts as posted
        lastFired[key] = Now()
    end,
}

if CreateFrame then
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
        pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
    end
    local frame = CreateFrame("Frame")
    eventFrame = frame
    for event in pairs(handlers) do
        if event ~= "UNIT_HEALTH" then
            pcall(frame.RegisterEvent, frame, event)
        end
    end
    SyncHealthWatch()
    frame:SetScript("OnEvent", function(_, event, ...)
        handlers[event](...)
    end)
end
