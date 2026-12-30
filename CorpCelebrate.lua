-- CorpCelebrate core
-- Random corporate-jargon chat lines for boss kills, wipes, loot, pulls, AFK and campfires.
-- Lines live in Personas\*.lua; tick personas in Esc > Options > AddOns.
-- Slash commands: /corpwin  /corpwipe  /corploot  /corppull  /corpafk  /corpfire  /corpding  /corpwelcome  /corp
-- Automatic posting on game events lives in Automation.lua; thank-you whispers in Thanks.lua.

local ADDON_NAME, ns = ...

ns.personas = {}
ns.personaOrder = {}

-- Headings the personas are listed under, in order. A persona without one of these goes under Others.
local GROUPS = {
    { id = "azeroth",  label = "World of Warcraft" },
    { id = "types",    label = "Office types" },
    { id = "awkward",  label = "Awkward bosses" },
    { id = "ruthless", label = "Ruthless bosses" },
    { id = "announcers", label = "Announcers" },
    { id = "online",   label = "Extremely online" },
    { id = "others",   label = "Others" },
}

local CATEGORIES = { "celebrations", "wipes", "loot", "pulls", "afk", "thanks", "gifts", "healthstones", "favours", "lockpicks", "campfire", "dings", "mydings", "welcomes", "groupwelcomes" }
local PLACES = { "dungeon", "raid", "pvp", "world" }
local CONTEXT_TAGS = { boss = true, zone = true, enemy = true, class = true }

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------

-- In fights the game hides some values from add-ons ("secret" values); using one is an error.
function ns.Readable(value)
    if issecretvalue and issecretvalue(value) then return false end
    if canaccessvalue and not canaccessvalue(value) then return false end
    return true
end

local function Print(msg)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99CorpCelebrate:|r " .. msg)
    end
end
ns.Print = Print

-- Saved settings. enabled[id] holds account-wide choices; characters[Name-Realm] holds
-- optional per-character overrides. nil means "use the persona's default", so new personas get their default.
local function GetDB()
    if type(CorpCelebrateDB) ~= "table" then CorpCelebrateDB = {} end
    if type(CorpCelebrateDB.enabled) ~= "table" then CorpCelebrateDB.enabled = {} end
    return CorpCelebrateDB
end
ns.GetDB = GetDB

-- WoW Forever has surnames and no realms: where other clients return a name and a
-- realm, it returns a first name and a surname. Players are known as "First Surname"
-- there (whispers only arrive if addressed that way), and as "Name-Realm" elsewhere.
function ns.HasSurnames()
    local toc = GetBuildInfo and select(4, GetBuildInfo())
    return type(toc) == "number" and toc >= 16000 and toc < 20000
end

function ns.Address(name, second)
    if type(name) ~= "string" or name == "" then return nil end
    if type(second) ~= "string" or second == "" then return name end
    if not ns.HasSurnames() then return name .. "-" .. second end
    if name:find(" ", 1, true) then return name end -- already whole
    local names = Constants and Constants.CharacterNameSeparatorConsts
    local separator = names and names.CHARACTERNAME_SURNAME_SEPARATOR
    return name .. (type(separator) == "string" and separator ~= "" and separator or " ") .. second
end

-- What to call someone in chat: "First Surname" on WoW Forever, and just the name
-- elsewhere, where nobody wants their realm read out. nil if the game won't say.
function ns.SpokenName(unit)
    local name, second = UnitName(unit)
    if not ns.Readable(name) or not name or name == "" then return nil end
    if ns.HasSurnames() and ns.Readable(second) then return ns.Address(name, second) end
    return name
end

local function CharacterKey()
    local name = UnitName and UnitName("player")
    if not (name and name ~= "" and ns.Readable(name)) then return nil end
    local realm = GetNormalizedRealmName and GetNormalizedRealmName()
    if (not realm or realm == "") and UnitFullName then
        local _, r = UnitFullName("player")
        realm = r
    end
    if realm and realm ~= "" and ns.Readable(realm) then
        return name .. "-" .. realm
    end
    return name
end

local function EnabledChoices()
    local db = GetDB()
    local key = CharacterKey()
    if key and type(db.perCharacter) == "table" and db.perCharacter[key]
       and type(db.characters) == "table" and type(db.characters[key]) == "table" then
        return db.characters[key]
    end
    return db.enabled
end

function ns.IsPerCharacterPersonas()
    local db = CorpCelebrateDB
    local key = CharacterKey()
    return key ~= nil and type(db) == "table"
        and type(db.perCharacter) == "table" and db.perCharacter[key] == true
        and type(db.characters) == "table" and type(db.characters[key]) == "table"
end

function ns.SetPerCharacterPersonas(on)
    local key = CharacterKey()
    if not key then return false end
    local db = GetDB()
    if on then
        if type(db.perCharacter) ~= "table" then db.perCharacter = {} end
        if type(db.characters) ~= "table" then db.characters = {} end
        -- Snapshot account-wide choices only the first time; re-enabling restores this character's saved picks.
        if type(db.characters[key]) ~= "table" then
            local copy = {}
            for id, v in pairs(db.enabled) do copy[id] = v end
            db.characters[key] = copy
        end
        db.perCharacter[key] = true
    else
        if type(db.perCharacter) == "table" then
            db.perCharacter[key] = nil
            if next(db.perCharacter) == nil then db.perCharacter = nil end
        end
    end
    ns.InvalidatePools()
    return true
end

-- What automatic posting did lately, for /corp log. Saved, so it survives a /reload.
local LOG_LINES = 60
function ns.Log(...)
    local db, parts = GetDB(), { ... }
    for i = 1, select("#", ...) do
        local v = parts[i]
        parts[i] = (issecretvalue and issecretvalue(v)) and "<hidden>" or tostring(v)
    end
    if type(db.log) ~= "table" then db.log = {} end
    db.log[#db.log + 1] = (date and date("%H:%M:%S ") or "") .. table.concat(parts, " ")
    while #db.log > LOG_LINES do table.remove(db.log, 1) end
end

---------------------------------------------------------------------------
-- Persona registry
---------------------------------------------------------------------------

-- Combined line lists for the ticked personas, rebuilt when choices change.
local pools = {}
-- Per category: the lines used since the last full round, and the one sent last.
local used, lastMessage = {}, {}

-- These are sent to one person, so they can be given a persona of their own.
local WHISPERS = { thanks = true, gifts = true, healthstones = true, favours = true, lockpicks = true }

function ns.InvalidatePools()
    pools = {}
    if ns.RefreshOptions then ns.RefreshOptions() end
end

function ns.RegisterPersona(def)
    if type(def) ~= "table" or type(def.id) ~= "string" or ns.personas[def.id] then return end
    ns.personas[def.id] = def
    ns.personaOrder[#ns.personaOrder + 1] = def.id
    ns.InvalidatePools()
end

function ns.IsPersonaEnabled(id)
    local persona = ns.personas[id]
    if not persona then return false end
    local choice = EnabledChoices()[id]
    if choice ~= nil then return choice end
    return persona.enabledByDefault == true
end

function ns.SetPersonaEnabled(id, on)
    if not ns.personas[id] then return false end
    EnabledChoices()[id] = on and true or false
    ns.InvalidatePools()
    return true
end

function ns.SetAllPersonas(on)
    ns.SetPersonas(ns.personaOrder, on)
end

-- The groups that have personas in them: { { label = "Office types", ids = { ... } }, ... }
function ns.PersonaGroups()
    local list, byId = {}, {}
    for _, g in ipairs(GROUPS) do
        byId[g.id] = { label = g.label, ids = {} }
        list[#list + 1] = byId[g.id]
    end
    for _, id in ipairs(ns.personaOrder) do
        local group = byId[ns.personas[id].group or "others"] or byId.others
        group.ids[#group.ids + 1] = id
    end
    for i = #list, 1, -1 do
        if #list[i].ids == 0 then table.remove(list, i) end
    end
    return list
end

function ns.SetPersonas(ids, on)
    local choices = EnabledChoices()
    for _, id in ipairs(ids) do
        choices[id] = on and true or false
    end
    ns.InvalidatePools()
end

function ns.ResetPersonas()
    local db = GetDB()
    local key = CharacterKey()
    if ns.IsPerCharacterPersonas() and key then
        db.characters[key] = {}
    else
        db.enabled = {}
    end
    ns.InvalidatePools()
end

function ns.CountLines(id)
    local persona, total = ns.personas[id], 0
    if not persona then return 0 end
    local function CountMap(map)
        if not map then return end
        for _, key in ipairs(CATEGORIES) do
            total = total + (map[key] and #map[key] or 0)
        end
    end
    CountMap(persona)
    if persona.places then
        for _, place in ipairs(PLACES) do CountMap(persona.places[place]) end
    end
    CountMap(persona.context)
    CountMap(persona.lateNight)
    return total
end

-- Ticked personas, or the default ones if the player has unticked everything.
local function ActivePersonaIds()
    local ids = {}
    for _, id in ipairs(ns.personaOrder) do
        if ns.IsPersonaEnabled(id) then ids[#ids + 1] = id end
    end
    if #ids == 0 then
        for _, id in ipairs(ns.personaOrder) do
            if ns.personas[id].enabledByDefault then ids[#ids + 1] = id end
        end
    end
    return ids
end

local SPECIAL_CHANCE = 0.30 -- minimum chance to pick a fresh place/context/late-night line when available

local function GetPool(key, place, isLate)
    local cacheKey = key .. ":" .. (place or "") .. ":" .. (isLate and "1" or "0")
    if pools[cacheKey] then return pools[cacheKey] end
    local pool = { list = {}, indexOf = {}, special = {} }
    local ids = ActivePersonaIds()
    local voice = WHISPERS[key] and ns.GetAuto and ns.GetAuto("whisperAs")
    if voice and ns.personas[voice] then ids = { voice } end
    local function AddLines(lines, isSpecial)
        for _, line in ipairs(lines or {}) do
            if not pool.indexOf[line] then
                pool.list[#pool.list + 1] = line
                pool.indexOf[line] = #pool.list
            end
            if isSpecial then pool.special[line] = true end
        end
    end
    for _, id in ipairs(ids) do
        local persona = ns.personas[id]
        AddLines(persona[key], false)
        if place and persona.places and persona.places[place] then
            AddLines(persona.places[place][key], true)
        end
        if persona.context then AddLines(persona.context[key], true) end
        if isLate and persona.lateNight then AddLines(persona.lateNight[key], true) end
    end
    pools[cacheKey] = pool
    return pool
end

-- Lines with optional context placeholders ({boss}, {zone}, {enemy}, {class}, or {item} on loot)
-- are only offered when we actually have that value to fill in.
local function CanUse(line, values, key)
    for tag in line:gmatch("{(%a+)}") do
        if CONTEXT_TAGS[tag] or (key == "loot" and tag == "item") then
            if not (values and values[tag] ~= nil and values[tag] ~= "") then
                return false
            end
        end
    end
    return true
end

-- Pick at random, giving every line a turn before any comes round again.
-- When fresh location/context/late-night lines are available alongside base lines,
-- favour them at least SPECIAL_CHANCE of the time so large personas still surface them.
local function PickMessage(key, place, values, isLate)
    local pool = GetPool(key, place, isLate)
    if #pool.list == 0 then return nil end

    local eligible = {}
    for _, line in ipairs(pool.list) do
        if CanUse(line, values, key) then eligible[#eligible + 1] = line end
    end
    if #eligible == 0 then return nil end

    local seen, fresh = used[key] or {}, {}
    for _, line in ipairs(eligible) do
        if not seen[line] then fresh[#fresh + 1] = line end
    end
    if #fresh == 0 then -- all used: start again, but not with the one just sent
        seen = {}
        for _, line in ipairs(eligible) do
            if line ~= lastMessage[key] or #eligible == 1 then fresh[#fresh + 1] = line end
        end
    end

    local line
    local freshSpecial, freshBase = {}, {}
    for _, candidate in ipairs(fresh) do
        if pool.special[candidate] then
            freshSpecial[#freshSpecial + 1] = candidate
        else
            freshBase[#freshBase + 1] = candidate
        end
    end
    if #freshSpecial > 0 and #freshBase > 0 then
        local chance = math.max(SPECIAL_CHANCE, #freshSpecial / #fresh)
        if math.random() < chance then
            line = freshSpecial[math.random(#freshSpecial)]
        else
            line = freshBase[math.random(#freshBase)]
        end
    else
        line = fresh[math.random(#fresh)]
    end

    seen[line] = true
    used[key], lastMessage[key] = seen, line
    return line
end
ns.PickMessage = PickMessage

-- Thank-you lines have {buff} where the buff's name goes; level-up lines have {name} and {level}.
-- Context-aware lines may also use {boss}, {zone}, {enemy}, {class}, or {item}.
function ns.Fill(line, values)
    return (line:gsub("{(%a+)}", function(key) return values[key] and tostring(values[key]) end))
end

local SAMPLE = { buff = "Arcane Intellect", item = "Conjured Water", favour = "the resurrection", name = "Bob", level = 42, boss = "Hogger", zone = "The Deadmines", enemy = "the Horde", class = "Paladin" } -- for Preview
local SAMPLE_LOOT = { item = "Cruel Barb", boss = "Hogger", zone = "The Deadmines", enemy = "the Horde" }

function ns.PreviewPersona(id)
    local persona = ns.personas[id]
    if not persona then return end
    local key = CATEGORIES[math.random(#CATEGORIES)]
    local lines = {}
    local function Add(list)
        for _, line in ipairs(list or {}) do lines[#lines + 1] = line end
    end
    Add(persona[key])
    if persona.places then
        for _, place in ipairs(PLACES) do
            if persona.places[place] then Add(persona.places[place][key]) end
        end
    end
    if persona.context then Add(persona.context[key]) end
    if persona.lateNight then Add(persona.lateNight[key]) end
    if #lines > 0 then
        local sample = key == "loot" and SAMPLE_LOOT or SAMPLE
        local text = "|cffffd100" .. persona.name .. ":|r "
            .. ns.Fill(lines[math.random(#lines)], sample)
        Print(text)
        return text -- the options page shows it too
    end
end

function ns.PreviewActivePersona()
    local ids = ActivePersonaIds()
    if #ids == 0 then return nil end
    return ns.PreviewPersona(ids[math.random(#ids)])
end

---------------------------------------------------------------------------
-- Sending
---------------------------------------------------------------------------

-- Newer clients moved SendChatMessage into C_ChatInfo; fall back for older ones.
local SendChat = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage

-- Shared channel detection: RAID in a raid, PARTY in a group, SAY when solo.
local function GetChatChannel()
    if IsInRaid and IsInGroup then
        -- Instance-only groups (e.g. battlegrounds) reject PARTY/RAID.
        if LE_PARTY_CATEGORY_INSTANCE and LE_PARTY_CATEGORY_HOME
           and IsInGroup(LE_PARTY_CATEGORY_INSTANCE)
           and not IsInGroup(LE_PARTY_CATEGORY_HOME) then
            return "INSTANCE_CHAT"
        end
        if IsInRaid() then return "RAID" end
        if IsInGroup() then return "PARTY" end
        return "SAY"
    end

    -- Fallback for older client APIs.
    if GetNumRaidMembers and GetNumRaidMembers() > 0 then return "RAID" end
    if GetNumPartyMembers and GetNumPartyMembers() > 0 then return "PARTY" end
    return "SAY"
end

ns.GetChatChannel = GetChatChannel

-- Cuts a message to WoW's 255-byte limit without splitting an accented letter in two.
local function Fit(msg)
    if #msg <= 255 then return msg end
    local last = 255
    while last > 0 and (msg:byte(last + 1) or 0) >= 0x80 and msg:byte(last + 1) < 0xC0 do last = last - 1 end
    return msg:sub(1, last)
end

local function CurrentZone()
    local zone = GetRealZoneText and GetRealZoneText()
    if not zone or zone == "" then zone = GetZoneText and GetZoneText() end
    if type(zone) == "string" and zone ~= "" and ns.Readable(zone) then return zone end
end

local function EnemyFaction()
    -- Arenas can pit you against your own faction, so leave the opposing faction out there.
    if IsInInstance then
        local inInstance, instanceType = IsInInstance()
        if inInstance and instanceType == "arena" then return nil end
    end
    if not UnitFactionGroup then return nil end
    local ok, faction = pcall(UnitFactionGroup, "player")
    if not (ok and ns.Readable(faction)) then return nil end
    if faction == "Alliance" then return "the Horde" end
    if faction == "Horde" then return "the Alliance" end
end

local function IsLateNight()
    local hour
    if GetGameTime then
        local ok, h = pcall(GetGameTime)
        if ok and type(h) == "number" then hour = h end
    elseif date then
        local ok, t = pcall(date, "*t")
        if ok and type(t) == "table" and type(t.hour) == "number" then hour = t.hour end
    end
    return type(hour) == "number" and hour >= 0 and hour < 5
end

-- auto = true for posts the add-on makes itself (Automation.lua). The game only
-- lets add-ons post to Say outside instances straight after a key press, so
-- automatic posts skip Say there rather than trigger a "blocked action" error.
-- channel is only needed to override the usual choice; values fill in the line's {name} and so on.
local function Post(key, auto, channel, values)
    local place = ns.CurrentPlace and ns.CurrentPlace() or nil
    local isLate = IsLateNight()
    local ctx
    local zone, enemy = CurrentZone(), EnemyFaction()
    if values or zone or enemy then
        ctx = {}
        if values then for k, v in pairs(values) do ctx[k] = v end end
        if ctx.zone == nil and zone then ctx.zone = zone end
        if ctx.enemy == nil and enemy then ctx.enemy = enemy end
    end
    local function Pick()
        local line = PickMessage(key, place, ctx, isLate)
        return line and ctx and ns.Fill(line, ctx) or line
    end
    if auto and ns.GetAuto and ns.GetAuto("test") then -- test mode: only you see it
        local msg = Pick()
        if msg then Print("|cff999999(only you see this)|r " .. msg) end
        return msg ~= nil
    end
    channel = channel or GetChatChannel()
    if auto and channel == "SAY" and not (IsInInstance and IsInInstance()) then
        ns.Log(key, "not sent: solo outdoors")
        return false
    end

    local msg = Pick()
    if not msg then return false end
    msg = Fit(msg)

    local ok, result = pcall(SendChat, msg, channel)
    if auto then ns.Log(key, "sent to", channel, "ok:", ok, "result:", result, "locked:", ns.ChatLocked()) end
    if not ok and not auto then Print(msg) end
    return ok, msg
end
ns.Post = Post

-- Someone levelled up. Without a name it's the player, who gets first-person lines.
function ns.PostDing(name, level, auto, channel, className)
    return Post(name and "dings" or "mydings", auto, channel, { name = name, level = level, class = className })
end

-- True while the game won't let add-ons chat (boss fights and the like).
function ns.ChatLocked()
    if not (C_ChatInfo and C_ChatInfo.InChatMessagingLockdown) then return false end
    local ok, locked = pcall(C_ChatInfo.InChatMessagingLockdown)
    return (ok and locked) and true or false
end

-- Returns true if the whisper was handed to the game.
function ns.Whisper(msg, name)
    if ns.ChatLocked() then return false end
    msg = Fit(msg)
    return (pcall(SendChat, msg, "WHISPER", nil, name))
end

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------

-- Keybinding labels (Bindings.xml). Prefixed with the add-on name so entries stay clear
-- even when the client displays the binding header as a blank gap.
BINDING_HEADER_CORPCELEBRATE = "CorpCelebrate"
BINDING_NAME_CORPCELEBRATE_WIN = "CorpCelebrate: Celebrate a boss kill (/corpwin)"
BINDING_NAME_CORPCELEBRATE_WIPE = "CorpCelebrate: React to a wipe (/corpwipe)"
BINDING_NAME_CORPCELEBRATE_LOOT = "CorpCelebrate: Comment on loot (/corploot)"
BINDING_NAME_CORPCELEBRATE_PULL = "CorpCelebrate: Pre-pull banter (/corppull)"
BINDING_NAME_CORPCELEBRATE_AFK = "CorpCelebrate: Step away / Out of Office (/corpafk)"
BINDING_NAME_CORPCELEBRATE_FIRE = "CorpCelebrate: Campfire small talk (/corpfire)"
BINDING_NAME_CORPCELEBRATE_DING = "CorpCelebrate: Congratulate on a level-up (/corpding)"
BINDING_NAME_CORPCELEBRATE_WELCOME = "CorpCelebrate: Welcome people to the group (/corpwelcome)"

SLASH_CORPCELEBRATE_WIN1 = "/corpwin"
SlashCmdList["CORPCELEBRATE_WIN"] = function() Post("celebrations") end

SLASH_CORPCELEBRATE_WIPE1 = "/corpwipe"
SlashCmdList["CORPCELEBRATE_WIPE"] = function() Post("wipes") end

SLASH_CORPCELEBRATE_LOOT1 = "/corploot"
SlashCmdList["CORPCELEBRATE_LOOT"] = function() Post("loot") end

SLASH_CORPCELEBRATE_PULL1 = "/corppull"
SlashCmdList["CORPCELEBRATE_PULL"] = function() Post("pulls") end

-- Posts the AFK line and, outside battlegrounds/arenas when not already AFK, sets it as your
-- <AFK> Out-of-Office auto-reply. Never sets AFK in PvP instances, where WoW kicks AFK players with Deserter.
SLASH_CORPCELEBRATE_AFK1 = "/corpafk"
SlashCmdList["CORPCELEBRATE_AFK"] = function()
    local ok, msg = Post("afk")
    if ok and msg and UnitIsAFK then
        local inPvP = false
        if IsInInstance then
            local inInstance, instanceType = IsInInstance()
            inPvP = inInstance and (instanceType == "pvp" or instanceType == "arena")
        end
        if not inPvP then
            local okAfk, isAfk = pcall(UnitIsAFK, "player")
            if okAfk and ns.Readable(isAfk) and not isAfk then
                pcall(SendChat, msg, "AFK")
            end
        end
    end
end

-- Always Say: the people round a campfire are often strangers.
SLASH_CORPCELEBRATE_FIRE1 = "/corpfire"
SlashCmdList["CORPCELEBRATE_FIRE"] = function() Post("campfire", false, "SAY") end

-- Congratulates the player you're targeting, or yourself if you aren't targeting one.
SLASH_CORPCELEBRATE_DING1 = "/corpding"
SlashCmdList["CORPCELEBRATE_DING"] = function()
    local other = UnitExists("target") and UnitIsPlayer("target") and not UnitIsUnit("target", "player")
    local unit = other and "target" or "player"
    local name, level = ns.SpokenName(unit), UnitLevel(unit)
    if not name or not ns.Readable(level) or (level or 0) < 1 then
        Print("the game won't say what level " .. (other and "your target is." or "you are."))
        return
    end
    local className = other and UnitClass and (UnitClass(unit)) or nil
    if not (ns.Readable(className) and type(className) == "string" and className ~= "") then className = nil end
    -- Someone outside your group wouldn't see it in group chat.
    local inGroup = not other or UnitInParty("target") or UnitInRaid("target")
    ns.PostDing(other and name or nil, level, false, not inGroup and "SAY" or nil, className)
end

-- Welcomes the group member you're targeting by name, or else the whole group.
SLASH_CORPCELEBRATE_WELCOME1 = "/corpwelcome"
SlashCmdList["CORPCELEBRATE_WELCOME"] = function()
    if GetChatChannel() == "SAY" then
        Print("you're not in a group, so there's nobody to welcome.")
        return
    end
    local name
    if UnitExists("target") and UnitIsPlayer("target") and not UnitIsUnit("target", "player")
       and (UnitInParty("target") or UnitInRaid("target")) then
        name = ns.SpokenName("target")
    end
    Post(name and "welcomes" or "groupwelcomes", false, nil, { name = name })
end

local BINDING_CMDS = {
    win  = "CORPCELEBRATE_WIN",
    wipe = "CORPCELEBRATE_WIPE",
    loot = "CORPCELEBRATE_LOOT",
    pull = "CORPCELEBRATE_PULL",
    afk  = "CORPCELEBRATE_AFK",
    fire = "CORPCELEBRATE_FIRE",
    ding = "CORPCELEBRATE_DING",
    welcome = "CORPCELEBRATE_WELCOME",
}

function CorpCelebrate_RunCommand(which)
    local cmd = BINDING_CMDS[which]
    if cmd and SlashCmdList[cmd] then SlashCmdList[cmd]("") end
end

local function Normalise(s)
    return (s or ""):lower():gsub("[^%w]", "")
end

-- Match a persona by id or name, or a unique start of either ("mich" -> Michael Scott).
local function FindPersona(text)
    local wanted = Normalise(text)
    if wanted == "" then return nil end
    for _, id in ipairs(ns.personaOrder) do
        if wanted == id or wanted == Normalise(ns.personas[id].name) then return id end
    end
    local match
    for _, id in ipairs(ns.personaOrder) do
        local name = Normalise(ns.personas[id].name)
        if id:sub(1, #wanted) == wanted or name:sub(1, #wanted) == wanted then
            if match then return nil end -- ambiguous
            match = id
        end
    end
    return match
end

local function ShowHelp()
    Print("commands:")
    Print("  /corpwin, /corpwipe, /corploot, /corppull, /corpafk - post a line")
    Print("  /corpding - congratulate your target on levelling up, or yourself")
    Print("  /corpwelcome - welcome the group member you're targeting, or the whole group")
    Print("  /corpfire - say a line to everyone round the campfire")
    Print("  /corp - open the options panel")
    Print("  /corp list - show personas")
    Print("  /corp on <persona>, /corp off <persona>")
    Print("  /corp all, /corp none - tick or untick every persona")
    Print("  /corp char on, /corp char off - use separate personas for this character")
    Print("  /corp reset - back to the default persona only")
    Print("  /corp preview <persona> - show a sample line (only you see it)")
    Print("  /corp auto on, /corp auto off - post to your group automatically on boss kills, wipes, loot, level-ups and ready checks")
    Print("  /corp test on, /corp test off - automatic lines show only in your chat window, or go to your group")
    Print("  /corp thanks on, /corp thanks off - whisper a thank-you to strangers who buff you")
    Print("  /corp notes on, /corp notes off - tell you when someone else's CorpCelebrate posted instead of yours")
    Print("  /corp log - show what automatic posting did lately")
    Print("  /corp who - list who in your group has CorpCelebrate")
end

local function ListPersonas()
    Print("personas (ticked ones are in the mix):")
    for _, group in ipairs(ns.PersonaGroups()) do
        Print("|cffffd100" .. group.label .. "|r")
        for _, id in ipairs(group.ids) do
            local box = ns.IsPersonaEnabled(id) and "|cff00ff00[x]|r" or "[ ]"
            Print(string.format("  %s %s (%s) - %d lines", box, ns.personas[id].name, id, ns.CountLines(id)))
        end
    end
end

SLASH_CORPCELEBRATE1 = "/corp"
SLASH_CORPCELEBRATE2 = "/corpcelebrate"
SlashCmdList["CORPCELEBRATE"] = function(input)
    local cmd, rest = (input or ""):match("^%s*(%S*)%s*(.-)%s*$")
    cmd = cmd:lower()

    if cmd == "" or cmd == "options" or cmd == "config" then
        if not (ns.OpenOptions and ns.OpenOptions()) then ShowHelp() end
    elseif cmd == "list" then
        ListPersonas()
    elseif cmd == "on" or cmd == "off" or cmd == "preview" then
        local id = FindPersona(rest)
        if not id then
            Print("no persona matches '" .. rest .. "'. Try /corp list.")
        elseif cmd == "preview" then
            ns.PreviewPersona(id)
        else
            ns.SetPersonaEnabled(id, cmd == "on")
            Print(ns.personas[id].name .. (cmd == "on" and " ticked." or " unticked."))
        end
    elseif cmd == "all" then
        ns.SetAllPersonas(true)
        Print("every persona ticked.")
    elseif cmd == "none" then
        ns.SetAllPersonas(false)
        Print("every persona unticked. Until you tick one, the default is used.")
    elseif cmd == "reset" then
        ns.ResetPersonas()
        Print("back to the default persona only.")
    elseif cmd == "char" then
        rest = rest:lower()
        if rest == "on" or rest == "off" then
            ns.SetPerCharacterPersonas(rest == "on")
        elseif rest ~= "" then
            Print("use /corp char on or /corp char off.")
            return
        end
        Print(ns.IsPerCharacterPersonas()
            and "personas are saved separately for this character."
            or "personas are shared across all your characters.")
    elseif cmd == "log" then
        local log = GetDB().log or {}
        if #log == 0 then Print("nothing logged yet.") end
        for i = math.max(1, #log - 14), #log do Print(log[i]) end
    elseif cmd == "who" and ns.Who then
        ns.Who()
    elseif cmd == "test" and ns.GetAuto then
        rest = rest:lower()
        if rest == "on" or rest == "off" then
            -- Turning test mode off goes live, unless automatic posting is off altogether.
            if rest == "on" then ns.SetMode("test") elseif ns.GetAuto("enabled") then ns.SetMode("group") end
        elseif rest ~= "" then
            Print("use /corp test on or /corp test off.")
            return
        end
        local mode = ns.GetMode()
        if mode == "test" then
            Print("test mode is on: automatic lines show only in your chat window.")
        elseif mode == "group" then
            Print("test mode is off: automatic lines go to your group.")
        else
            Print("automatic posting is off, so there's nothing to test. Turn it on with /corp test on (just you) or /corp auto on (your group).")
        end
    elseif cmd == "thanks" and ns.GetAuto then
        rest = rest:lower()
        if rest == "on" or rest == "off" then
            ns.SetAuto("thanks", rest == "on")
        elseif rest ~= "" then
            Print("use /corp thanks on or /corp thanks off.")
            return
        end
        if ns.GetAuto("thanks") then
            local mode = ns.GetMode()
            Print("thank-you whispers are on" .. (mode == "group" and "."
                or mode == "test" and ", but only you see them until you choose My group on the Automation page."
                or ", but automatic posting is off, so turn that on with /corp auto on."))
        else
            Print("thank-you whispers are off.")
        end
    elseif cmd == "notes" and ns.GetAuto then
        rest = rest:lower()
        if rest == "on" or rest == "off" then
            ns.SetAuto("notes", rest == "on")
        elseif rest ~= "" then
            Print("use /corp notes on or /corp notes off.")
            return
        end
        Print(ns.GetAuto("notes") and "notes are on: you're told when someone else's CorpCelebrate posts instead of yours."
            or "notes are off: you won't be told when your line isn't posted.")
    elseif cmd == "auto" and ns.GetAuto then
        rest = rest:lower()
        if rest == "on" or rest == "off" then
            ns.SetMode(rest == "on" and "group" or "off")
        elseif rest ~= "" then
            Print("use /corp auto on or /corp auto off.")
            return
        end
        local mode = ns.GetMode()
        Print("automatic posting is " .. (mode == "group" and "on, for your group" or mode == "test" and "on, for just you" or "off")
            .. ". Fine-tune it in Esc > Options > AddOns > CorpCelebrate > Automation.")
    else
        ShowHelp()
    end
end

-- Minimap Addon Compartment button (10.1+ / modern clients).
local MODE_CYCLE = { off = "test", test = "group", group = "off" }
local MODE_LABELS = { off = "Off", test = "Just me", group = "My group" }

function CorpCelebrate_OnAddonCompartmentClick(_, buttonName)
    if buttonName == "RightButton" and ns.GetMode and ns.SetMode then
        local nextMode = MODE_CYCLE[ns.GetMode()] or "test"
        ns.SetMode(nextMode)
        Print("automatic posting: " .. MODE_LABELS[nextMode] .. ".")
    elseif buttonName == "MiddleButton" then
        ns.PreviewActivePersona()
    else
        if not (ns.OpenOptions and ns.OpenOptions()) then ShowHelp() end
    end
end

function CorpCelebrate_OnAddonCompartmentEnter(_, menuButtonFrame)
    if not (GameTooltip and GameTooltip.SetOwner) then return end
    GameTooltip:SetOwner(menuButtonFrame, "ANCHOR_LEFT")
    GameTooltip:AddLine("CorpCelebrate", 1, 0.82, 0)
    if ns.GetMode then
        GameTooltip:AddLine("Automatic posting: " .. (MODE_LABELS[ns.GetMode()] or "Off"), 1, 1, 1)
    end
    local ids = ActivePersonaIds()
    local scope = ns.IsPerCharacterPersonas() and " (this character)" or ""
    GameTooltip:AddLine(string.format("Active personas: %d of %d%s", #ids, #ns.personaOrder, scope), 0.8, 0.8, 0.8)
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine("Left-click: Open options", 0.2, 1, 0.6)
    GameTooltip:AddLine("Right-click: Cycle automatic mode", 0.2, 1, 0.6)
    GameTooltip:AddLine("Middle-click: Preview a line", 0.2, 1, 0.6)
    GameTooltip:Show()
end

function CorpCelebrate_OnAddonCompartmentLeave()
    if GameTooltip and GameTooltip.Hide then GameTooltip:Hide() end
end

---------------------------------------------------------------------------
-- Startup: saved settings are only available once ADDON_LOADED fires
---------------------------------------------------------------------------

if CreateFrame then
    local loader = CreateFrame("Frame")
    loader:RegisterEvent("ADDON_LOADED")
    loader:SetScript("OnEvent", function(self, _, name)
        if name ~= ADDON_NAME then return end
        self:UnregisterEvent("ADDON_LOADED")
        GetDB()
        ns.InvalidatePools()
        if ns.SyncHealthWatch then ns.SyncHealthWatch() end
        if ns.BuildOptions then ns.BuildOptions() end
        if ns.BuildMinimapButton then ns.BuildMinimapButton() end
    end)
end
