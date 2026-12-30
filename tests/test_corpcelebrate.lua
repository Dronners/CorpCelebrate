-- Runs CorpCelebrate outside the game with stand-ins for WoW's API.
-- Usage (from the repository root): lua5.1 tests/test_corpcelebrate.lua

local ROOT = arg[1] or "."
local ADDON_NAME = "CorpCelebrate"
local CMDS = {
    win = "CORPCELEBRATE_WIN",
    wipe = "CORPCELEBRATE_WIPE",
    loot = "CORPCELEBRATE_LOOT",
    pull = "CORPCELEBRATE_PULL",
    afk = "CORPCELEBRATE_AFK",
    fire = "CORPCELEBRATE_FIRE",
}
local KEY_FOR = {
    win = "celebrations",
    wipe = "wipes",
    loot = "loot",
    pull = "pulls",
    afk = "afk",
    fire = "campfire",
}
local MIN_LINES = { celebrations = 8, wipes = 8, loot = 8, pulls = 5, afk = 5, thanks = 5, gifts = 4, healthstones = 2, favours = 4, lockpicks = 2, campfire = 3, dings = 5, mydings = 3, welcomes = 4, groupwelcomes = 3 }

local failures, checks = 0, 0
local function check(cond, label)
    checks = checks + 1
    if not cond then failures = failures + 1; print("FAIL: " .. label) end
end

-- Files in load order, read from the .toc like WoW does.
local function TocFiles()
    local files = {}
    for line in io.lines(ROOT .. "/CorpCelebrate.toc") do
        line = line:gsub("%s+$", "")
        if line ~= "" and not line:match("^#") then
            files[#files + 1] = ROOT .. "/" .. line:gsub("\\", "/")
        end
    end
    return files
end

---------------------------------------------------------------------------
-- Fake WoW environment
---------------------------------------------------------------------------

local sent, printed, frames, ns, settingsState
local addonSent, timers, now, world -- automation stand-ins

local function NewFrame(kind)
    local f = { _kind = kind, _scripts = {}, _events = {}, _checked = false }
    setmetatable(f, { __index = function() return function() end end })
    f.SetScript = function(self, name, fn) self._scripts[name] = fn end
    f.RegisterEvent = function(self, e) self._events[e] = true end
    f.RegisterUnitEvent = function(self, e, unit) self._events[e] = unit end
    f.UnregisterEvent = function(self, e) self._events[e] = nil end
    f.SetText = function(self, t) self._text = t end
    f.SetChecked = function(self, v) self._checked = v and true or false end
    f.GetChecked = function(self) return self._checked end
    f.CreateFontString = function() return NewFrame("FontString") end
    f.CreateTexture = function()
        local texture = NewFrame("Texture")
        texture.SetTexture = function(self, path) self._path = path end
        return texture
    end
    f.SetShown = function(self, v) self._shown = v end
    f.SetPoint = function(self, ...) self._point = { ... } end
    f.SetupMenu = function(self, fn) self._menu = fn end
    f.OverrideText = f.SetText
    f._enabled = true
    f.SetEnabled = function(self, v) self._enabled = v and true or false end
    -- Like WoW, a check button flips its state before OnClick runs.
    f.Click = function(self)
        if not self._enabled then return end
        if self._kind == "CheckButton" then self._checked = not self._checked end
        if self._scripts.OnClick then self._scripts.OnClick(self) end
    end
    frames[#frames + 1] = f
    return f
end

-- Controls are found by the words a player sees, not by the order they're made in.
local function WithText(kind, pattern)
    local out = {}
    for _, f in ipairs(frames) do
        local text = rawget(f, "_text") or (kind == "CheckButton" and rawget(f, "label") and f.label._text)
        if f._kind == kind and text and text:find(pattern) then out[#out + 1] = f end
    end
    return out
end

local function FramesOfKind(kind)
    local out = {}
    for _, f in ipairs(frames) do if f._kind == kind then out[#out + 1] = f end end
    return out
end

-- opts: api = "modern"|"legacy", raid/home/inst = group state, cChatInfo,
-- sendErrors, settings (provide the Settings API; "nosub" = without sub-pages),
-- db (saved variables), instance = nil|"party"|"raid"|"pvp"|"arena" (where we are).
local function Load(opts)
    opts = opts or {}
    sent, printed, frames, ns = {}, {}, {}, {}
    settingsState = {}
    addonSent, timers = {}, {}
    if not opts.keepClock then now = 1000 end
    world = { instance = opts.instance, dead = {}, offline = {}, lootQuality = {}, deathChecks = 0 }

    SlashCmdList = {}
    IsInRaid, IsInGroup, GetNumRaidMembers, GetNumPartyMembers = nil, nil, nil, nil
    LE_PARTY_CATEGORY_HOME, LE_PARTY_CATEGORY_INSTANCE = nil, nil
    C_ChatInfo, SendChatMessage, Settings = nil, nil, nil
    CorpCelebrateDB = opts.db

    local sender = function(msg, chan, _, target)
        if opts.sendErrors then error("protected") end
        sent[#sent + 1] = { msg = msg, chan = chan, target = target }
    end
    C_ChatInfo = {
        RegisterAddonMessagePrefix = function() end,
        SendAddonMessage = function(prefix, text, chan)
            if text:find("^ME:") then world.intro = text return end -- "which name is mine?"
            addonSent[#addonSent + 1] = { prefix = prefix, text = text, chan = chan }
        end,
    }
    if opts.cChatInfo then C_ChatInfo.SendChatMessage = sender else SendChatMessage = sender end
    C_Timer = { After = function(delay, fn) timers[#timers + 1] = { at = now + delay, fn = fn } end }
    GetTime = function() return now end
    time = function() return now end -- wall clock; the tests move both together
    IsInInstance = function()
        if world.instance then return true, world.instance end
        return false, "none"
    end
    GetRealZoneText = function() return opts.zone end
    GetZoneText = function() return opts.zone end
    GetGameTime = function() return opts.hour or 14, 0 end
    UnitFactionGroup = function()
        if opts.faction == false then return nil end
        return opts.faction or "Alliance"
    end
    world.unitNames, world.levels, world.classes = {}, { player = 30 }, {}
    world.unitSeconds = {} -- the realm, or on WoW Forever the surname
    UnitName = function(unit) return world.unitNames[unit] or "Me", world.unitSeconds[unit] end
    GetBuildInfo = function() return "1", "1", "", opts.toc or 110000 end
    UnitClass = function(unit) return world.classes[unit] end
    UnitLevel = function(unit) return world.levels[unit] or 0 end
    UnitIsPlayer = function(unit) return unit ~= "target" or not world.npc end
    UnitIsUnit = function(a, b) return world.guids[a] == world.guids[b] end
    UnitInParty = function(unit) return world.targetInGroup or false end
    UnitInRaid = function() return nil end
    GetNormalizedRealmName = nil
    if not opts.noRealm then GetNormalizedRealmName = function() return "RealmA" end end
    UnitFullName = nil
    IsEncounterInProgress = nil
    if opts.encounterAPI then IsEncounterInProgress = function() return world.encounter or false end end
    UnitExists = function() return true end
    UnitIsConnected = function(unit) return not world.offline[unit] end
    UnitIsDeadOrGhost = function(unit)
        world.deathChecks = world.deathChecks + 1
        return world.dead[unit] or false
    end
    -- Buffs: world.casters[auraInstanceID] = GUID; world.names[GUID] = { name, realm }.
    world.casters, world.names, world.guids = {}, {}, { player = "Player-1-ME" }
    UnitGUID = function(unit) return world.guids[unit] end
    UnitNameFromGUID = function(guid) local n = world.names[guid]; if n then return n[1], n[2] end end
    world.auras = {}
    C_UnitAuras = {
        GetAuraCasterGUID = function(_, id) return world.casters[id] end,
        GetAuraDataByAuraInstanceID = function(_, id) return world.auras[id] end,
    }
    -- Summons: world.summoner is who the confirm box names.
    world.summoner = nil
    C_SummonInfo = { ConfirmSummon = function() end, GetSummonConfirmSummoner = function() return world.summoner end }
    hooksecurefunc = nil
    if not opts.noHook then
        hooksecurefunc = function(tbl, name, fn)
            local orig = tbl[name]
            tbl[name] = function(...) local r = orig(...); fn(...); return r end
        end
    end
    issecretvalue = function(v) return world.secret ~= nil and v == world.secret end
    canaccessvalue = nil
    GetLootRollItemInfo = function(rollID) return "icon", "Item", 1, world.lootQuality[rollID] end
    DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) printed[#printed + 1] = m end }
    Minimap = nil
    if opts.minimap then
        Minimap = NewFrame("Minimap")
        Minimap.GetWidth = function() return 140 end
        Minimap.GetHeight = function() return 140 end
        Minimap.GetCenter = function() return 500, 500 end
        Minimap.GetEffectiveScale = function() return 2 end
    end
    CreateFrame = function(kind, name, _, template)
        local f = NewFrame(kind)
        f._name = name
        f._template = template
        return f
    end

    if (opts.api or "modern") == "modern" then
        LE_PARTY_CATEGORY_HOME, LE_PARTY_CATEGORY_INSTANCE = 1, 2
        IsInRaid = function() return opts.raid or false end
        IsInGroup = function(cat)
            if cat == 1 then return opts.home or false end
            if cat == 2 then return opts.inst or false end
            return (opts.home or opts.inst) or false
        end
    else
        GetNumRaidMembers = function() return opts.raid and 10 or 0 end
        GetNumPartyMembers = function() return opts.home and 4 or 0 end
    end
    GetNumGroupMembers = nil
    if (opts.api or "modern") == "modern" then
        GetNumGroupMembers = function()
            if opts.raid then return 10 end
            if opts.home or opts.inst then return 5 end
            return 0
        end
    end

    if opts.settings then
        Settings = {
            RegisterCanvasLayoutCategory = function(panel, name)
                local c = { panel = panel, name = name, ID = 7 }
                c.GetID = function(self) return self.ID end
                return c
            end,
            RegisterAddOnCategory = function(c) settingsState.registered = c end,
            OpenToCategory = function(id) settingsState.opened = id end,
        }
        if opts.settings ~= "nosub" then
            Settings.RegisterCanvasLayoutSubcategory = function(parent, panel, name)
                settingsState.sub = { parent = parent, panel = panel, name = name, ID = 8 }
                return settingsState.sub
            end
        end
    end

    for _, path in ipairs(TocFiles()) do
        local chunk = assert(loadfile(path))
        chunk(ADDON_NAME, ns)
    end

    -- Fire ADDON_LOADED for us, then for another add-on (should be ignored).
    for _, f in ipairs(frames) do
        if f._events.ADDON_LOADED and f._scripts.OnEvent then
            f._scripts.OnEvent(f, "ADDON_LOADED", "SomeOtherAddon")
            f._scripts.OnEvent(f, "ADDON_LOADED", ADDON_NAME)
        end
    end
end

local function Run(cmd, input) SlashCmdList[cmd](input or "") end

local function FireEvent(event, ...)
    for _, f in ipairs(frames) do
        if f._events[event] and f._scripts.OnEvent then f._scripts.OnEvent(f, event, ...) end
    end
end

-- Run the next pending C_Timer callback, moving the clock forward.
local function RunNextTimer()
    table.sort(timers, function(a, b) return a.at < b.at end)
    local t = table.remove(timers, 1)
    if t.at > now then now = t.at end
    t.fn()
end

-- Boss kills wait 8 seconds for loot rolls to start. Runs the clock up to the end of that.
local function WaitOutLoot()
    local stop = now + 8
    while true do
        table.sort(timers, function(x, y) return x.at < y.at end)
        if not timers[1] or timers[1].at > stop then return end
        RunNextTimer()
    end
end

-- Run every pending C_Timer callback in time order.
local function RunTimers()
    while #timers > 0 do RunNextTimer() end
end
local function Corp(input) Run("CORPCELEBRATE", input) end

local function LineSet(...)
    local set, count = {}, 0
    for _, id in ipairs({ ... }) do
        for _, key in ipairs({ "celebrations", "wipes", "loot", "pulls", "afk", "campfire" }) do
            for _, line in ipairs(ns.personas[id][key]) do
                if not set[line] then set[line] = key; count = count + 1 end
            end
        end
    end
    return set, count
end

-- Post n times with one command; returns distinct lines seen and back-to-back repeats.
local function Sample(which, n)
    local seen, repeats, prev = {}, 0, nil
    for _ = 1, n do
        Run(CMDS[which])
        local m = sent[#sent].msg
        if m == prev then repeats = repeats + 1 end
        seen[m] = true
        prev = m
    end
    return seen, repeats
end

local function Count(set) local n = 0; for _ in pairs(set) do n = n + 1 end; return n end

local function AllFrom(seen, allowed)
    for m in pairs(seen) do if not allowed[m] then return false, m end end
    return true
end

local function LastPrinted() return printed[#printed] or "" end

---------------------------------------------------------------------------
-- Minimap button
---------------------------------------------------------------------------
do
    local function Button()
        for _, f in ipairs(frames) do if f._name == "CorpCelebrateMinimapButton" then return f end end
    end
    local tips = {}
    Load({ settings = true })
    check(Button() == nil, "minimap: no minimap, no button and no error")

    GameTooltip = NewFrame("GameTooltip")
    GameTooltip.SetOwner = function() tips = {} end
    GameTooltip.AddLine = function(_, text) tips[#tips + 1] = text end

    Load({ settings = true, minimap = true })
    local button = Button()
    check(button and button._shown == true, "minimap: button shown by default")
    button._scripts.OnClick(button, "LeftButton")
    check(settingsState.opened == 7, "minimap: left-click opens the options")
    button._scripts.OnClick(button, "RightButton")
    check(ns.GetMode() == "group" and table.concat(tips, "|"):find("My group", 1, true) ~= nil,
        "minimap: right-click changes mode and the tooltip says so")

    -- Dragging: straight above the minimap's centre is 90 degrees.
    button._scripts.OnDragStart(button)
    GetCursorPosition = function() return 1000, 1400 end
    button._scripts.OnUpdate(button)
    button._scripts.OnDragStop(button)
    check(button._scripts.OnUpdate == nil, "minimap: letting go stops the drag")
    check(math.abs(CorpCelebrateDB.minimap.angle - 90) < 0.01, "minimap: position saved")
    check(math.abs(button._point[4]) < 0.01 and math.abs(button._point[5] - 75) < 0.01, "minimap: sits on the edge")

    local tick = WithText("CheckButton", "^Minimap button$")[1]
    check(tick and tick:GetChecked(), "minimap: tick box starts ticked")
    tick:Click()
    check(button._shown == false and not ns.IsMinimapButtonShown(), "minimap: unticking hides it")

    local db = CorpCelebrateDB
    Load({ settings = true, minimap = true, db = db })
    check(Button()._shown == false, "minimap: still hidden after a reload")
    WithText("CheckButton", "^Minimap button$")[1]:Click()
    check(Button()._shown == true, "minimap: ticking brings it back")
    check(math.abs(Button()._point[5] - 75) < 0.01, "minimap: position kept after a reload")

    -- The icon the .toc and button name must be in the package, in a form the game reads.
    local art = io.open(ROOT .. "/Icon.tga", "rb")
    local head = art and art:read(18) or ""
    if art then art:close() end
    check(head:byte(3) == 2 and head:byte(13) == 64 and head:byte(15) == 64 and head:byte(17) == 32,
        "icon: 64x64 uncompressed 32-bit TGA")
    for line in io.lines(ROOT .. "/CorpCelebrate.toc") do
        local path = line:match("^## IconTexture:%s*(.-)%s*$")
        if path then check(path == "Interface\\AddOns\\CorpCelebrate\\Icon", "icon: the .toc uses it") end
    end
    GameTooltip = nil
end

---------------------------------------------------------------------------
-- Persona content
---------------------------------------------------------------------------

Load()
check(#ns.personaOrder == 22, "22 personas registered (got " .. #ns.personaOrder .. ")")
check(ns.personaOrder[1] == "influencer", "default persona listed first")
local defaults = 0
for _, id in ipairs(ns.personaOrder) do
    local p = ns.personas[id]
    if p.enabledByDefault then defaults = defaults + 1 end
    check(type(p.name) == "string" and type(p.description) == "string", id .. ": has a name and description")
    local seenInPersona = {}
    for _, key in ipairs({ "celebrations", "wipes", "loot", "pulls", "afk", "thanks", "gifts", "healthstones", "favours", "lockpicks", "campfire", "dings", "mydings", "welcomes", "groupwelcomes" }) do
        local minCount = MIN_LINES[key]
        check(type(p[key]) == "table" and #p[key] >= minCount, id .. ": at least " .. minCount .. " " .. key)
        for _, line in ipairs(p[key] or {}) do
            check(type(line) == "string" and #line > 0 and #line <= 255, id .. ": line under 255 chars: " .. tostring(line))
            check(not line:find("[\128-\255]"), id .. ": plain ASCII: " .. line)
            check(not line:lower():find("pizza"), id .. ": no pizza: " .. line)
            check(not seenInPersona[line], id .. ": no duplicate lines: " .. line)
            seenInPersona[line] = true
            if key == "dings" then -- a stranger hears these in Say, so they must sound like congratulations
                local low, at = line:lower(), 999
                for _, word in ipairs({ "congrat", "grats", "well done" }) do
                    at = math.min(at, low:find(word, 1, true) or 999)
                end
                check(at <= 60, id .. ": congratulates early: " .. line)
            end
            if key == "loot" then
                -- Posted as the roll starts, so nobody has won or lost anything yet.
                for _, late in ipairs({ "congrat", "grats", "lost the roll", "losing that roll", "won the roll", "won it?",
                        "i won!", "i won ", "you won", "well earned", "well deserved", "rolled", }) do
                    check(not line:lower():find(late, 1, true), id .. ": no result before the roll: " .. line)
                end
            end
            if key == "thanks" or key == "gifts" or key == "healthstones" or key == "favours" or key == "lockpicks" then
                -- Whispered to someone who may not know the joke, so the thanks can't wait until the end.
                local at = line:lower():find("thank") or line:lower():find("cheers")
                check(at and at <= 50, id .. ": whisper says thanks early: " .. line)
            end
            if key == "thanks" then -- the stranger has to be able to tell what it's for
                check(line:find("{buff}", 1, true) and #line <= 200, id .. ": names the buff, with room for a long one: " .. line)
                check(line:lower():find("thank") or line:find("[Cc]heers"), id .. ": says thanks: " .. line)
            elseif key == "gifts" or key == "healthstones" or key == "lockpicks" then
                check(line:find("{item}", 1, true) and #line <= 200, id .. ": names the item, with room for two: " .. line)
                check(line:lower():find("thank") or line:find("[Cc]heers"), id .. ": says thanks: " .. line)
                check(not line:gsub("{item}", ""):find("{", 1, true), id .. ": no stray placeholder: " .. line)
            elseif key == "favours" then
                check(line:find("{favour}", 1, true) and #line <= 200, id .. ": names the favour, with room for two: " .. line)
                check(line:lower():find("thank") or line:find("[Cc]heers"), id .. ": says thanks: " .. line)
                check(not line:gsub("{favour}", ""):find("{", 1, true), id .. ": no stray placeholder: " .. line)
                for _, rezOnly in ipairs({ "my own death", "on the floor", "back on my feet" }) do
                    check(not line:lower():find(rezOnly, 1, true), id .. ": favour line fits summons as well as rezzes: " .. line)
                end
            elseif key == "dings" or key == "mydings" then
                check(line:find("{level}", 1, true) and #line <= 200, id .. ": says the level, with room for a long name: " .. line)
                check((line:find("{name}", 1, true) ~= nil) == (key == "dings"), id .. ": names other people, not yourself: " .. line)
                check(not line:gsub("{name}", ""):gsub("{level}", ""):find("{", 1, true), id .. ": no stray placeholder: " .. line)
            elseif key == "welcomes" or key == "groupwelcomes" then
                local at = line:lower():find("welcom")
                check(at and at <= 60, id .. ": says welcome early: " .. line)
                check(#line <= 200, id .. ": room for a long name: " .. line)
                check((line:find("{name}", 1, true) ~= nil) == (key == "welcomes"), id .. ": names one person, but not a whole group: " .. line)
                check(not line:gsub("{name}", ""):find("{", 1, true), id .. ": no stray placeholder: " .. line)
            else
                check(not line:find("{", 1, true), id .. ": no stray {buff}: " .. line)
            end
        end
    end
    if p.places then
        local validPlace = { dungeon = true, raid = true, pvp = true, world = true }
        for place, byCat in pairs(p.places) do
            check(validPlace[place], id .. ": valid place name: " .. tostring(place))
            for key, lines in pairs(byCat) do
                for _, line in ipairs(lines) do
                    check(type(line) == "string" and #line > 0 and #line <= 255, id .. ": place line under 255 chars: " .. tostring(line))
                    check(not line:find("[\128-\255]"), id .. ": place line plain ASCII: " .. line)
                    check(not line:lower():find("pizza"), id .. ": place line no pizza: " .. line)
                    check(not seenInPersona[line], id .. ": place line no duplicates: " .. line)
                    seenInPersona[line] = true
                    local stripped = line:gsub("{boss}", ""):gsub("{zone}", ""):gsub("{enemy}", "")
                    check(not stripped:find("{", 1, true), id .. ": place line only {boss}/{zone}/{enemy}: " .. line)
                    if line:find("{boss}", 1, true) or line:find("{zone}", 1, true) or line:find("{enemy}", 1, true) then
                        check(#line <= 200, id .. ": place line with placeholder fits <= 200 chars: " .. line)
                    end
                    if line:find("{enemy}", 1, true) then
                        check(not line:find("^{enemy}") and not line:find("[%.!%?]%s+{enemy}"),
                            id .. ": {enemy} does not start a sentence (lowercase 'the'): " .. line)
                    end
                    if line:find("{zone}", 1, true) then
                        check(not line:lower():find("the {zone}", 1, true),
                            id .. ": no 'the {zone}' (would double 'The The Deadmines'): " .. line)
                    end
                end
            end
        end
    end
    if p.context then
        for key, lines in pairs(p.context) do
            for _, line in ipairs(lines) do
                check(type(line) == "string" and #line > 0 and #line <= 200, id .. ": context line <= 200 chars: " .. tostring(line))
                check(not line:find("[\128-\255]"), id .. ": context line plain ASCII: " .. line)
                check(not line:lower():find("pizza"), id .. ": context line no pizza: " .. line)
                check(not seenInPersona[line], id .. ": context line no duplicates: " .. line)
                seenInPersona[line] = true
                if key == "loot" then
                    check(line:find("{item}", 1, true), id .. ": context loot names {item}: " .. line)
                    check(not line:gsub("{item}", ""):find("{", 1, true), id .. ": context loot only {item}: " .. line)
                elseif key == "dings" then
                    check(line:find("{name}", 1, true) and line:find("{level}", 1, true) and line:find("{class}", 1, true),
                        id .. ": context dings has {name}/{level}/{class}: " .. line)
                    check(not line:gsub("{name}", ""):gsub("{level}", ""):gsub("{class}", ""):find("{", 1, true),
                        id .. ": context dings no stray placeholder: " .. line)
                    local low, at = line:lower(), 999
                    for _, word in ipairs({ "congrat", "grats", "well done" }) do
                        at = math.min(at, low:find(word, 1, true) or 999)
                    end
                    check(at <= 60, id .. ": context dings congratulates early: " .. line)
                end
            end
        end
    end
    if p.lateNight then
        for _, lines in pairs(p.lateNight) do
            for _, line in ipairs(lines) do
                check(type(line) == "string" and #line > 0 and #line <= 255, id .. ": lateNight line <= 255 chars: " .. tostring(line))
                check(not line:find("[\128-\255]"), id .. ": lateNight line plain ASCII: " .. line)
                check(not line:lower():find("pizza"), id .. ": lateNight line no pizza: " .. line)
                check(not seenInPersona[line], id .. ": lateNight line no duplicates: " .. line)
                seenInPersona[line] = true
                check(not line:find("{", 1, true), id .. ": lateNight line no stray placeholder: " .. line)
            end
        end
    end
end
check(defaults == 1, "exactly one persona ticked by default")

---------------------------------------------------------------------------
-- Slash commands and channels
---------------------------------------------------------------------------

Load()
check(SLASH_CORPCELEBRATE_WIN1 == "/corpwin", "/corpwin registered")
check(SLASH_CORPCELEBRATE_WIPE1 == "/corpwipe", "/corpwipe registered")
check(SLASH_CORPCELEBRATE_LOOT1 == "/corploot", "/corploot registered")
check(SLASH_CORPCELEBRATE_PULL1 == "/corppull", "/corppull registered")
check(SLASH_CORPCELEBRATE_AFK1 == "/corpafk", "/corpafk registered")
check(SLASH_CORPCELEBRATE_FIRE1 == "/corpfire", "/corpfire registered")
check(SLASH_CORPCELEBRATE1 == "/corp", "/corp registered")
for _, cmd in pairs(CMDS) do check(type(SlashCmdList[cmd]) == "function", cmd .. " handler") end

local cases = {
    { "modern solo",          { api = "modern" },                                             "SAY" },
    { "modern party",         { api = "modern", home = true },                                "PARTY" },
    { "modern raid",          { api = "modern", home = true, raid = true },                   "RAID" },
    { "modern instance-only", { api = "modern", inst = true },                                "INSTANCE_CHAT" },
    { "modern home+instance", { api = "modern", home = true, inst = true },                   "PARTY" },
    { "legacy solo",          { api = "legacy" },                                             "SAY" },
    { "legacy party",         { api = "legacy", home = true },                                "PARTY" },
    { "legacy raid",          { api = "legacy", home = true, raid = true },                   "RAID" },
    { "C_ChatInfo raid",      { api = "modern", home = true, raid = true, cChatInfo = true }, "RAID" },
}
for _, c in ipairs(cases) do
    Load(c[2])
    for which, cmd in pairs(CMDS) do if which ~= "fire" then Run(cmd) end end
    check(#sent == 5, c[1] .. ": 5 messages sent (got " .. #sent .. ")")
    for _, s in ipairs(sent) do
        check(s.chan == c[3], c[1] .. ": expected " .. c[3] .. ", got " .. tostring(s.chan))
    end
    Run(CMDS.fire)
    check(sent[6] and sent[6].chan == "SAY", c[1] .. ": /corpfire always uses Say")
end

Load({ sendErrors = true })
check(pcall(Run, CMDS.win), "send error does not propagate")
check(LastPrinted():find("CorpCelebrate:"), "send error prints the line locally instead")

---------------------------------------------------------------------------
-- Persona mixing
---------------------------------------------------------------------------

-- Default: only the LinkedIn Influencer, every line reachable, no repeats.
for which, key in pairs(KEY_FOR) do
    Load()
    local seen, repeats = Sample(which, 20000)
    local allowed = {}
    for _, line in ipairs(ns.personas.influencer[key]) do allowed[line] = true end
    check(repeats == 0, "default " .. key .. ": no back-to-back repeats (got " .. repeats .. ")")
    check(AllFrom(seen, allowed), "default " .. key .. ": only Influencer lines")
    check(Count(seen) == #ns.personas.influencer[key], "default " .. key .. ": every Influencer line used")
end

-- Every line has a turn before any comes round again.
Load()
local total = #ns.personas.influencer.pulls
for round = 1, 3 do
    local turn = Sample("pull", total)
    check(Count(turn) == total, "round " .. round .. ": every pull line once before any repeats")
end

-- Ticking Michael Scott mixes his lines in.
Load()
Corp("on michael")
check(CorpCelebrateDB.enabled.michael == true, "/corp on michael saves the choice")
local mixed = LineSet("influencer", "michael")
local seen = Sample("win", 5000)
local hasMichael, hasInfluencer = false, false
for m in pairs(seen) do
    for _, l in ipairs(ns.personas.michael.celebrations) do if l == m then hasMichael = true end end
    for _, l in ipairs(ns.personas.influencer.celebrations) do if l == m then hasInfluencer = true end end
end
check(AllFrom(seen, mixed), "Influencer + Michael: only their lines")
check(hasMichael and hasInfluencer, "Influencer + Michael: lines from both appear")

-- Unticking the default leaves only Michael.
Corp("off influencer")
local michaelOnly = LineSet("michael")
seen = Sample("wipe", 3000)
check(AllFrom(seen, michaelOnly), "Michael only: only his lines")
check(Count(seen) == #ns.personas.michael.wipes, "Michael only: all his wipe lines used")

-- Unticking everything falls back to the default.
Corp("off michael")
local influencerOnly = LineSet("influencer")
seen = Sample("loot", 3000)
check(AllFrom(seen, influencerOnly), "nothing ticked: falls back to Influencer")

-- Tick all: every persona's lines are in the pool.
Corp("all")
local _, allCount = LineSet(unpack(ns.personaOrder))
local seenAll = {}
for which in pairs(KEY_FOR) do
    local s, repeats = Sample(which, 30000)
    check(repeats == 0, "all ticked " .. which .. ": no back-to-back repeats")
    for m in pairs(s) do seenAll[m] = true end
end
check(Count(seenAll) == allCount, "all ticked: every line of every persona used (" .. Count(seenAll) .. "/" .. allCount .. ")")

-- Reset: back to default only, explicit choices cleared.
Corp("reset")
check(next(CorpCelebrateDB.enabled) == nil, "/corp reset clears saved choices")
seen = Sample("win", 2000)
check(AllFrom(seen, influencerOnly), "/corp reset: back to Influencer only")

-- Saved choices survive a reload.
Load({ db = { enabled = { influencer = false, gavin = true } } })
seen = Sample("loot", 2000)
check(AllFrom(seen, LineSet("gavin")), "saved settings: Gavin Belson only after reload")

-- Persona name matching.
Load()
Corp("on Bill Lumbergh")
check(ns.IsPersonaEnabled("lumbergh"), "matches by full name with spaces")
Corp("on gav")
check(ns.IsPersonaEnabled("gavin"), "matches by a unique start of the id")
Corp("on david")
check(LastPrinted():find("no persona matches"), "ambiguous prefix 'david' prints a hint")
Corp("on nobody")
check(LastPrinted():find("no persona matches"), "unknown persona prints a hint")
Corp("on ")
check(LastPrinted():find("no persona matches"), "missing persona name prints a hint")
local before = #printed
Corp("preview peon")
check(#printed == before + 1 and LastPrinted():find("Overworked Peon"), "preview prints a line locally")
check(#sent == 0, "preview sends nothing to chat")
Corp("list")
local listed = table.concat(printed, "\n")
check(listed:find("Gavin Belson") and listed:find("Gordon Ramsay"), "/corp list shows personas")
local at = {}
for i, text in ipairs({ "World of Warcraft", "Horde Head", "Office types", "HR Business", "Awkward bosses", "Michael Scott", "Ruthless bosses", "Gordon Ramsay" }) do
    at[i] = listed:find(text, 1, true) or 0
end
local inOrder = true
for i = 2, #at do inOrder = inOrder and at[i] > at[i - 1] end
check(at[1] > 0 and inOrder, "/corp list puts personas under their group")
-- Every shipped persona has a group; one without still shows up.
local groups, grouped = ns.PersonaGroups(), 0
for _, g in ipairs(groups) do grouped = grouped + #g.ids end
check(#groups == 6 and grouped == #ns.personaOrder, "every persona is in one of the six groups")
ns.RegisterPersona({ id = "stray", name = "Stray", celebrations = { "Hi" } })
ns.RegisterPersona({ id = "typo", name = "Typo", group = "nosuch", celebrations = { "Hi" } })
groups = ns.PersonaGroups()
check(groups[7] and groups[7].label == "Others" and #groups[7].ids == 2, "a persona with no known group goes under Others")
Corp("nonsense")
check(LastPrinted():find("/corp who"), "unknown subcommand shows help")

---------------------------------------------------------------------------
-- Options panel
---------------------------------------------------------------------------

-- Without the Settings API: /corp shows help instead of erroring.
Load()
check(pcall(Corp, ""), "/corp without Settings API does not error")
check(LastPrinted():find("/corp who"), "/corp without Settings API shows help")

-- With the Settings API.
Load({ settings = true })
local cat = settingsState.registered
check(cat and cat.name == "CorpCelebrate", "options category registered")
check(#FramesOfKind("ScrollFrame") == 2, "persona and Automation pages each use a ScrollFrame")
local boxes = {}
for i, id in ipairs(ns.personaOrder) do
    boxes[i] = WithText("CheckButton", "^" .. ns.personas[id].name:gsub("%p", "%%%0"))[1]
end
check(#boxes == #ns.personaOrder, "one box per persona")
check(boxes[1]._checked == true, "default persona box starts ticked")
check(boxes[2]._checked == false, "other persona boxes start unticked")

boxes[2]:Click()
check(ns.IsPersonaEnabled(ns.personaOrder[2]), "clicking a box ticks the persona")
check(CorpCelebrateDB.enabled[ns.personaOrder[2]] == true, "clicking a box saves the choice")
boxes[1]:Click()
check(not ns.IsPersonaEnabled("influencer"), "clicking a ticked box unticks it")

Corp("all")
local allTicked = true
for _, b in ipairs(boxes) do allTicked = allTicked and b._checked end
check(allTicked, "/corp all updates the tick boxes")

local tickAll, untickAll = WithText("Button", "^Tick all$")[1], WithText("Button", "^Untick all$")[1]
check(tickAll and untickAll, "Tick all and Untick all buttons exist")
untickAll:Click()
local anyTicked = false
for _, b in ipairs(boxes) do anyTicked = anyTicked or b._checked end
check(not anyTicked, "Untick all clears every box, the default included")
check(#WithText("FontString", "none ticked, so " .. ns.personas.influencer.name) == 1, "nothing ticked: the page says who's used instead")
Run("CORPCELEBRATE_WIN")
check(#sent == 1, "nothing ticked: still posts, from the default persona")
boxes[2]:Click()
check(#WithText("FontString", "1 of " .. #ns.personaOrder .. " ticked") == 1, "the page counts ticked personas")
tickAll:Click()
allTicked = true
for _, b in ipairs(boxes) do allTicked = allTicked and b._checked end
check(allTicked, "Tick all button ticks every box")
Corp("none")
check(not boxes[1]._checked and not boxes[2]._checked and LastPrinted():find("unticked"), "/corp none unticks every box")

local printedCount = #printed
WithText("Button", "^Preview$")[2]:Click()
check(#printed == printedCount + 1 and #WithText("FontString", "^|cffffd100" .. ns.personas[ns.PersonaGroups()[1].ids[2]].name) == 1,
    "Preview shows the line on the page as well as in chat")
-- Group buttons.
local toggles = WithText("Button", "^Tick group$")
check(#toggles == 6, "each group has a button")
toggles[1]:Click()
check(ns.IsPersonaEnabled("alliance") and ns.IsPersonaEnabled("horde") and not ns.IsPersonaEnabled("michael"),
    "Tick group ticks that group only")
check(toggles[1]._text == "Untick group" and #WithText("FontString", "World of Warcraft|r  |cff9999995 of 5") == 1, "the group shows 5 of 5")
ns.SetPersonaEnabled("horde", false)
check(toggles[1]._text == "Tick group" and #WithText("FontString", "World of Warcraft|r  |cff9999994 of 5") == 1, "part-ticked: the button ticks the rest")
toggles[1]:Click(); toggles[1]:Click()
check(not ns.IsPersonaEnabled("alliance") and not ns.IsPersonaEnabled("horde"), "Untick group clears it")

WithText("Button", "^Automation%.%.%.")[1]:Click()
check(settingsState.opened == 8, "Automation button opens the Automation page")

Corp("")
check(settingsState.opened == 7, "/corp opens the options panel")

---------------------------------------------------------------------------
-- Automation
---------------------------------------------------------------------------

local function MatchesTemplate(msg, line)
    if line == msg then return true end
    if not line:find("{", 1, true) then return false end
    local pat = "^" .. line:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"):gsub("{%a+}", ".+") .. "$"
    return msg:find(pat) ~= nil
end

local function InPool(msg, key)
    local function Has(lines)
        for _, line in ipairs(lines or {}) do
            if MatchesTemplate(msg, line) then return true end
        end
    end
    for _, id in ipairs(ns.personaOrder) do
        if ns.IsPersonaEnabled(id) then
            local p = ns.personas[id]
            if Has(p[key]) then return true end
            if p.places then
                for _, byCat in pairs(p.places) do
                    if Has(byCat[key]) then return true end
                end
            end
            if p.context and Has(p.context[key]) then return true end
            if p.lateNight and Has(p.lateNight[key]) then return true end
        end
    end
    return false
end

-- A dungeon party with automation on, every trigger at 100%.
local function AutoParty(extra)
    local opts = { home = true, instance = "party" }
    for k, v in pairs(extra or {}) do opts[k] = v end
    Load(opts)
    Corp("auto on")
    for _, t in ipairs(ns.AUTO_TRIGGERS) do ns.SetAuto("odds", t.id, 1) end
    ns.SetAuto("places", "raid", true) -- raids are off by default; these tests cover them
end

-- "Just me" by default: works out of the box, but only the player sees it.
Load({ home = true, instance = "party" })
check(ns.GetMode() == "test", "automation starts as Just me")
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
RunTimers()
check(#sent == 0 and #addonSent == 0, "Just me: boss kill sends nothing to anyone")
check(#printed == 2 and printed[1]:find("only you see this", 1, true) and printed[2]:find("choose My group", 1, true),
    "Just me: the first line says how to share them")
ns.SetAuto("odds", "win", 1)
now = now + 31
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#printed == 3 and printed[3]:find("only you see this", 1, true), "Just me: later lines don't repeat it")
now = now + 31
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Bob"); RunTimers()
check(#printed == 4 and printed[4]:find("only you see this", 1, true), "Just me: a teammate's claim doesn't silence our own line")
now = now + 31
local misses = CorpCelebrateDB.autoRun.misses.win
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Bob"); RunTimers()
check(#printed == 4 and CorpCelebrateDB.autoRun.misses.win == misses, "Just me: a teammate's claim doesn't change our count")
Corp("auto off")
now = now + 31
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 0 and #printed == 5, "automation off: boss kill posts nothing")
ns.ResetAuto()

-- Defaults.
check(ns.GetAuto("places", "raid") == false and ns.GetAuto("places", "pvp") == false, "defaults: raids and battlegrounds off")
check(ns.GetAuto("places", "dungeon") == true and ns.GetAuto("places", "world") == true, "defaults: dungeons and open world on")
check(ns.GetAuto("odds", "win") == 5 and ns.GetAuto("odds", "wipe") == 4 and ns.GetAuto("odds", "loot") == 5, "defaults: 1 in 5 kills, 1 in 4 wipes, 1 in 5 loot")
check(ns.GetAuto("first", "win") and ns.GetAuto("first", "wipe") and not ns.GetAuto("first", "loot"), "defaults: first kill and wipe always, loot not")

-- /corp auto on|off.
Corp("auto on")
check(ns.GetMode() == "group" and LastPrinted():find("is on, for your group"), "/corp auto on goes live")
Corp("auto off")
check(ns.GetAuto("enabled") == false and LastPrinted():find("is off"), "/corp auto off turns it off")
Corp("auto")
check(LastPrinted():find("is off"), "/corp auto shows the status")

-- Boss kill in a dungeon party.
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
check(#sent == 0, "boss kill: waits a moment before posting")
RunTimers()
check(#sent == 1 and sent[1].chan == "PARTY", "boss kill: one line in party chat")
check(InPool(sent[1].msg, "celebrations"), "boss kill: a celebration line")
check(#addonSent == 1 and addonSent[1].text == "CLAIM:win:1" and addonSent[1].chan == "PARTY", "boss kill: claim sent to other copies")

-- Boss wipe.
FireEvent("ENCOUNTER_START", 2, "Boss2", 1, 5)
FireEvent("ENCOUNTER_END", 2, "Boss2", 1, 5, 0)
RunTimers()
check(#sent == 2 and InPool(sent[2].msg, "wipes"), "boss wipe: a wipe line")

-- Cooldown.
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
now = now + 20
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 1, "cooldown: second kill within 30s posts nothing")
now = now + 31
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 2, "cooldown: posts again after 30s")
CorpCelebrateDB.auto.cooldown = 120 -- a setting from older versions
now = now + 45
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 3, "cooldown: a gap saved by an older version is ignored")

-- Another copy claims first: we stay quiet. Our own echo doesn't count.
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Other-Realm")
RunTimers()
check(#sent == 0 and #addonSent == 0, "another copy claimed: no post, no claim")
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Me-RealmA")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Me")
FireEvent("CHAT_MSG_ADDON", "OtherAddon", "CLAIM:win", "PARTY", "Other-Realm")
RunTimers()
check(#sent == 1, "own claim echo and other prefixes are ignored")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:nonsense", "PARTY", "Other-Realm")
check(true, "unknown claim doesn't error")

-- Where: raids, battlegrounds, open world.
AutoParty({ home = true, raid = true, instance = "raid" })
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 10, 1); RunTimers()
check(#sent == 1 and sent[1].chan == "RAID", "raid ticked: posts in raid chat")
ns.SetAuto("places", "raid", false)
now = now + 60
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 10, 1); RunTimers()
check(#sent == 1, "raid unticked: no post")

AutoParty({ home = false, inst = true, instance = "pvp" })
FireEvent("READY_CHECK", "Someone", 30); RunTimers()
check(#sent == 0, "battleground: off by default")
ns.SetAuto("places", "pvp", true)
FireEvent("READY_CHECK", "Someone", 30); RunTimers()
check(#sent == 1 and sent[1].chan == "INSTANCE_CHAT", "battleground ticked: posts in instance chat")

AutoParty({ instance = "arena" })
check(ns.CurrentPlace() == "pvp", "arenas count as battlegrounds and arenas")

AutoParty({ instance = false })
FireEvent("READY_CHECK", "Someone", 30); RunTimers()
check(#sent == 1 and sent[1].chan == "PARTY", "open world party: posts in party chat")
ns.SetAuto("places", "world", false)
now = now + 60
FireEvent("READY_CHECK", "Someone", 30); RunTimers()
check(#sent == 1, "open world unticked: no post")

AutoParty({ home = false, instance = false })
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 1, 1); RunTimers()
check(#sent == 0, "solo outdoors: never auto-posts to Say")
check(#addonSent == 0, "solo: no claim broadcast")
AutoParty({ home = false, instance = "party" })
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 1, 1); RunTimers()
check(#sent == 1 and sent[1].chan == "SAY", "solo in a dungeon: Say is allowed")

-- Loot rolls.
AutoParty()
world.lootQuality[11] = 2
FireEvent("START_LOOT_ROLL", 11, 60); RunTimers()
check(#sent == 0, "loot: greens are ignored")
world.lootQuality[12] = 3
world.lootQuality[13] = 4
FireEvent("START_LOOT_ROLL", 12, 60)
FireEvent("START_LOOT_ROLL", 13, 60)
RunTimers()
check(#sent == 1 and InPool(sent[1].msg, "loot"), "loot: blue/purple roll posts one loot line per batch")

-- Ready check.
AutoParty()
FireEvent("READY_CHECK", "Leader", 30); RunTimers()
check(#sent == 1 and InPool(sent[1].msg, "pulls"), "ready check: a pull line")

-- Trigger switched off.
AutoParty()
ns.SetAuto("triggers", "win", false)
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 0, "trigger unticked: no post")

-- Group wipe outside a boss fight.
AutoParty()
local party = { "player", "party1", "party2", "party3", "party4" }
for i = 1, 4 do world.dead[party[i]] = true end
FireEvent("UNIT_HEALTH", "party3"); RunTimers()
check(#sent == 0, "group wipe: not while someone's alive")
world.dead.party4 = true
FireEvent("UNIT_HEALTH", "party4"); RunTimers()
check(#sent == 1 and InPool(sent[1].msg, "wipes"), "group wipe: everyone dead posts a wipe line")
now = now + 60
FireEvent("UNIT_HEALTH", "party2"); RunTimers()
check(#sent == 1, "group wipe: one line per wipe")
FireEvent("UNIT_HEALTH", "nameplate3"); RunTimers()
check(#sent == 1, "group wipe: non-group units ignored")
world.dead.player, world.dead.party1 = nil, nil
FireEvent("UNIT_HEALTH", "party1"); FireEvent("PLAYER_ALIVE"); RunTimers()
world.dead.player, world.dead.party1 = true, true
now = now + 60
FireEvent("PLAYER_DEAD"); RunTimers()
check(#sent == 2, "group wipe: next wipe posts again")

-- Offline members count as dead.
AutoParty()
for i = 1, 4 do world.dead[party[i]] = true end
world.offline.party4 = true
FireEvent("PLAYER_DEAD"); RunTimers()
check(#sent == 1, "group wipe: offline members don't block it")

-- During a boss fight, the boss wipe is reported once, not twice.
AutoParty()
FireEvent("ENCOUNTER_START", 5, "Boss", 1, 5)
for _, u in ipairs(party) do world.dead[u] = true end
FireEvent("UNIT_HEALTH", "party4"); RunTimers()
check(#sent == 0, "in a boss fight: group scan stays quiet")
FireEvent("ENCOUNTER_END", 5, "Boss", 1, 5, 0); RunTimers()
check(#sent == 1, "in a boss fight: ENCOUNTER_END reports the wipe")
now = now + 60
FireEvent("UNIT_HEALTH", "party1"); RunTimers()
check(#sent == 1, "after a boss wipe: still-dead group doesn't post again")

-- The bag: 1 in 4 posts once somewhere in every four, each place equally likely.
AutoParty()
ns.SetAuto("odds", "win", 4)
ns.SetAuto("first", "win", false)
local runs = 4000
local gaps, gap, longest = { 0, 0, 0, 0 }, 0, 0
for _ = 1, runs do
    local before = #sent
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
    now = now + 31
    gap = gap + 1
    if #sent > before then
        if gap > longest then longest = gap end
        if gaps[gap] then gaps[gap] = gaps[gap] + 1 end
        gap = 0
    end
end
check(#addonSent == runs, "bag: every event is claimed (" .. #addonSent .. ")")
check(longest <= 4, "bag of 4: never more than four kills per line (longest " .. longest .. ")")
check(#sent > runs * 0.36 and #sent < runs * 0.44, "bag of 4: posts about 2 in 5 kills on average (" .. #sent .. "/" .. runs .. ")")
local lines = gaps[1] + gaps[2] + gaps[3] + gaps[4]
local even = true
for i = 1, 4 do if gaps[i] < lines * 0.2 or gaps[i] > lines * 0.3 then even = false end end
check(even, string.format("bag of 4: 1st-4th kill equally likely (%d/%d/%d/%d)", gaps[1], gaps[2], gaps[3], gaps[4]))

-- Automatic posts never print the local fallback.
AutoParty({ sendErrors = true })
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
local printedBefore = #printed
check(pcall(RunTimers), "auto post send failure doesn't error")
check(#printed == printedBefore, "auto post send failure stays silent")

-- Chat locked after a boss fight: wait, then claim and post once it's allowed.
AutoParty()
local chatLocked = true
C_ChatInfo.InChatMessagingLockdown = function() return chatLocked end
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
for _ = 1, 5 do RunNextTimer() end
check(#sent == 0 and #addonSent == 0 and #timers == 1, "chat locked: waits without claiming")
check(ns.AutoOdds("win") == 1, "chat locked: the first kill isn't used up")
chatLocked = false; RunTimers()
check(#sent == 1 and #addonSent == 1, "chat locked: posts once it's allowed again")
AutoParty()
C_ChatInfo.InChatMessagingLockdown = function() return true end
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 0 and printed[#printed]:find("blocking add-on chat", 1, true), "chat locked: gives up and says so")
check(ns.AutoOdds("win") == 1, "chat locked: giving up doesn't use up the first kill")
C_ChatInfo.InChatMessagingLockdown = function() return false end
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 1, "chat locked: the next kill posts after giving up")

-- The game sends our own messages back, under a name that doesn't match UnitName.
for _, unitName in ipairs({ "Cantankerous", "Cantankerous Girth", "Aaa", "Zzz" }) do
    AutoParty()
    UnitName = function() return unitName end
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
    RunNextTimer() -- we claim
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", world.intro, "PARTY", "Cantankerous Girth-Girth")
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", addonSent[1].text, "PARTY", "Cantankerous Girth-Girth")
    RunTimers()
    check(#sent == 1, "own claim echoed under another name: still posts (" .. unitName .. ")")
    world.intro = nil
    now = now + 60
    ns.SetAuto("odds", "win", 1)
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
    RunNextTimer()
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", addonSent[2].text, "PARTY", "Cantankerous Girth-Girth")
    RunTimers()
    check(#sent == 2 and world.intro == nil, "name learned once, and the next kill posts too")
    now = now + 60
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
    RunNextTimer()
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Aaron")
    RunTimers()
    check(#sent == 2, "a real rival whose name sorts first still wins")
end
AutoParty()
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "ME:1-2", "PARTY", "Bob")
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 1, "someone else's ME message isn't taken as our name")

-- /corp log.
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
FireEvent("ADDON_ACTION_BLOCKED", "CorpCelebrate", "SendChatMessage()")
FireEvent("ADDON_ACTION_BLOCKED", "OtherAddon", "Other()")
local logged = table.concat(CorpCelebrateDB.log, "\n")
check(logged:find("ENCOUNTER_END 1 Boss", 1, true) and logged:find("sent to PARTY ok: true", 1, true), "log: event and send recorded")
check(logged:find("BLOCKED by the game: SendChatMessage()", 1, true) and not logged:find("Other()", 1, true), "log: our blocked sends only")
Corp("log")
check(printed[#printed]:find("BLOCKED", 1, true), "/corp log shows the latest entry")
for _ = 1, 100 do ns.Log("x") end
check(#CorpCelebrateDB.log == 60, "log: kept short")

-- Without C_Timer, posts straight away.
AutoParty()
C_Timer = nil
FireEvent("READY_CHECK", "Leader", 30)
check(#sent == 1, "no C_Timer: posts immediately")

-- Saved settings hold only changes; Defaults clears them.
Load()
Corp("auto on")
ns.SetAuto("places", "raid", false)
check(CorpCelebrateDB.auto.enabled == true and CorpCelebrateDB.auto.places.raid == false, "settings saved")
check(CorpCelebrateDB.auto.places.dungeon == nil, "unchanged settings aren't stored")
ns.ResetAuto()
check(CorpCelebrateDB.auto == nil and ns.GetMode() == "test", "Defaults clears automation settings")
Load({ db = { enabled = {}, auto = { enabled = true, odds = { loot = 3 } } } })
check(ns.GetAuto("enabled") and ns.GetAuto("odds", "loot") == 3, "automation settings survive a reload")
Load({ db = { enabled = {}, auto = { enabled = true, chance = { win = 100 }, rising = false } } })
ns.SetAuto("places", "raid", true)
check(CorpCelebrateDB.auto.chance == nil and CorpCelebrateDB.auto.rising == nil and ns.GetAuto("odds", "win") == 5,
    "old percentage settings are dropped")

-- Automation options page.
Load({ settings = true })
check(settingsState.sub and settingsState.sub.name == "Automation" and settingsState.sub.parent == settingsState.registered,
    "Automation page registered under CorpCelebrate")
-- Who sees it: one choice, shown on both pages.
local radios = {}
for _, f in ipairs(FramesOfKind("CheckButton")) do
    if f._template == "UIRadioButtonTemplate" then radios[#radios + 1] = f end
end
check(#radios == 3, "Off / Just me / My group once, on the Automation page")
local function Chosen()
    local s = ""
    for _, r in ipairs(radios) do s = s .. (r._checked and "x" or "-") end
    return s
end
check(Chosen() == "-x-", "automatic posting starts as Just me")
radios[2]:Click()
check(ns.GetAuto("enabled") and ns.GetAuto("test") and Chosen() == "-x-", "Just me: on, in test mode")
radios[3]:Click()
check(ns.GetAuto("enabled") and not ns.GetAuto("test") and Chosen() == "--x", "My group: on, test mode off")
radios[3]:Click()
check(Chosen() == "--x", "clicking the chosen one again keeps it chosen")
radios[1]:Click()
check(not ns.GetAuto("enabled") and not ns.GetAuto("test") and Chosen() == "x--", "Off: both off")
Corp("auto on")
check(Chosen() == "--x", "/corp auto on updates the page")
Corp("test on")
check(Chosen() == "-x-", "/corp test on updates the page")
Corp("test off"); Corp("auto off")
check(Chosen() == "x--", "/corp auto off updates the page")

local function Box(pattern) return WithText("CheckButton", pattern)[1] end
check(Box("^Boss killed")._checked and Box("^Loot roll")._checked, "trigger boxes start ticked")
check(Box("^Dungeons")._checked and not Box("^Raids")._checked and not Box("^Battlegrounds")._checked,
    "dungeons ticked, raids and battlegrounds unticked")
Box("^Battlegrounds"):Click()
check(ns.GetAuto("places", "pvp") == true, "battlegrounds box ticks battlegrounds")

-- "Always the first" boxes have no words of their own: they're the ones left over, in trigger order.
local firsts = {}
for _, f in ipairs(FramesOfKind("CheckButton")) do
    if f._template == "UICheckButtonTemplate" and not rawget(f, "label") then firsts[#firsts + 1] = f end
end
check(#firsts == 5 and firsts[1]._checked and not firsts[3]._checked, "always the first: kills ticked, loot unticked")
firsts[3]:Click()
check(ns.GetAuto("first", "loot") == true, "always the first box ticks loot")

-- Steppers: win, wipe, loot, pull.
local minus, plus = WithText("Button", "^%-$"), WithText("Button", "^%+$")
local values = WithText("FontString", "^%d+%%$")
check(#minus == 5 and #plus == 5, "a - and + for each chance")
check(#values == 5 and values[5]._text == "100%" and values[1]._text == "20%" and values[2]._text == "25%", "chances shown as percentages")
plus[1]:Click()
check(ns.GetAuto("odds", "win") == 4 and values[1]._text == "25%", "+ makes a line more likely")
minus[1]:Click(); minus[1]:Click()
check(ns.GetAuto("odds", "win") == 10 and values[1]._text == "10%" and not minus[1]._enabled, "- stops at 10%")
minus[1]:Click()
check(ns.GetAuto("odds", "win") == 10, "- does nothing at the end: no wrapping round")
for _ = 1, 10 do plus[1]:Click() end
check(ns.GetAuto("odds", "win") == 1 and values[1]._text == "100%" and not plus[1]._enabled and minus[1]._enabled, "+ stops at 100%")

Box("^Boss killed"):Click()
check(ns.GetAuto("triggers", "win") == false, "trigger box unticks a trigger")
check(not firsts[1]._enabled and not minus[1]._enabled and not plus[1]._enabled and firsts[2]._enabled,
    "an unticked trigger's other settings are greyed out")

ns.SetMode("group")
WithText("Button", "^Defaults$")[1]:Click()
check(Chosen() == "-x-" and firsts[1]._enabled and values[1]._text == "20%",
    "Defaults button resets the page")

-- Older settings code without sub-pages: Automation gets its own entry.
Load({ settings = "nosub" })
check(ns.automationCategory and ns.automationCategory.name == "CorpCelebrate Automation", "no sub-pages: separate Automation entry")
check(settingsState.registered.name == "CorpCelebrate", "no sub-pages: main page still registered")


-- Review fixes ---------------------------------------------------------------

-- Same name on another realm is a different player; ours (with or without realm) is us.
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "INSTANCE_CHAT", "Me-RealmB")
RunTimers()
check(#sent == 0, "same name on another realm: their claim is respected")
AutoParty({ noRealm = true })
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Me-Whatever")
RunTimers()
check(#sent == 1, "realm unknown: falls back to matching the name")

-- Two copies claim at almost the same moment: the Name-Realm that sorts first posts.
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
RunNextTimer() -- our random wait ends: we claim
check(#addonSent == 1 and #sent == 0, "claim sent, then a short wait for rival claims")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Aaron-RealmA")
RunTimers()
check(#sent == 0, "rival claim that sorts first wins: we stay quiet")
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
RunNextTimer()
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Zed")
RunTimers()
check(#sent == 1, "rival claim that sorts later loses: we post")
AutoParty()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
RunNextTimer()
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Me-Aardvark")
RunTimers()
check(#sent == 0, "same-name rival on a realm that sorts first wins")
AutoParty({ home = false, instance = "party" })
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 1, 1); WaitOutLoot()
RunNextTimer()
check(#sent == 1 and #timers == 0, "solo: no claim, so no confirmation wait")

-- Boss loot doesn't get a line of its own.
do
    local function Roll(id) world.lootQuality[id] = 3; FireEvent("START_LOOT_ROLL", id, 60); RunTimers() end
    AutoParty()
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5)
    Roll(31)
    check(#sent == 0, "loot roll just before the kill registers: no line")
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
    now = now + 60; Roll(32)
    check(#sent == 1 and InPool(sent[1].msg, "celebrations"), "boss kill then its blue: only the kill line")
    now = now + 180; Roll(33)
    check(#sent == 2 and InPool(sent[2].msg, "loot"), "a blue well after the boss: loot line")
    AutoParty(); world.secret = 3; Roll(36)
    check(#sent == 0, "a loot quality the game hides is skipped")
    AutoParty()
    FireEvent("BOSS_KILL", 1, "Boss"); Roll(34)
    check(#sent == 0, "BOSS_KILL alone also counts as a boss")
    AutoParty()
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5); FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 0); RunTimers()
    Roll(35)
    check(#sent == 2 and InPool(sent[2].msg, "loot"), "a wipe doesn't silence later loot")
end

-- Level-ups.
do
    -- Which template made this line? Fills every ticked persona's lines and compares.
    local function IsDing(msg, key, name, level)
        for _, id in ipairs(ns.personaOrder) do
            for _, line in ipairs(ns.personas[id][key]) do
                if ns.Fill(line, { name = name, level = level }) == msg then return true end
            end
        end
        return false
    end
    local function Group(toc)
        AutoParty({ toc = toc })
        world.guids.party1, world.unitNames.party1, world.levels.party1 = "BOB", "Bob", 41
        world.guids.party2, world.unitNames.party2, world.levels.party2 = "ANN", "Ann", 20
        FireEvent("GROUP_ROSTER_UPDATE")
    end
    local function Level(unit, level) world.levels[unit] = level; FireEvent("UNIT_LEVEL", unit) end

    Group(); Level("party1", 42); RunTimers()
    check(#sent == 1 and sent[1].chan == "PARTY" and IsDing(sent[1].msg, "dings", "Bob", 42), "group member dings: named, with the level")
    check(addonSent[1].text == "CLAIM:ding:BOB:42:1", "level-up: claimed like everything else")
    FireEvent("UNIT_LEVEL", "party1"); now = now + 31; FireEvent("UNIT_LEVEL", "party1"); RunTimers()
    check(#sent == 1, "the same level announced again: no line")

    Group(); FireEvent("PLAYER_LEVEL_UP", 31); RunTimers()
    check(#sent == 1 and IsDing(sent[1].msg, "mydings", nil, 31), "own ding: first-person line")
    Group(); world.guids.raid3 = "Player-1-ME"; world.levels.raid3 = 30; FireEvent("UNIT_LEVEL", "raid3"); Level("raid3", 31); RunTimers()
    check(#sent == 0, "ourselves under a raid unit: not mistaken for someone else")

    Group(); Level("party1", 42); FireEvent("GROUP_ROSTER_UPDATE"); Level("party2", 21); FireEvent("PLAYER_LEVEL_UP", 31); RunTimers()
    local got = {}
    for _, s in ipairs(sent) do
        got.bob = got.bob or IsDing(s.msg, "dings", "Bob", 42)
        got.ann = got.ann or IsDing(s.msg, "dings", "Ann", 21)
        got.me = got.me or IsDing(s.msg, "mydings", nil, 31)
    end
    check(#sent == 3 and got.bob and got.ann and got.me, "three at once: a line each")
    Level("party1", 43); RunTimers()
    check(#sent == 4 and IsDing(sent[4].msg, "dings", "Bob", 43), "straight up another level: another line")
    Group(); Level("party1", 42); Level("party2", 21)
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:ding:ANN:21:1", "PARTY", "Zed"); RunTimers()
    check(#sent == 1 and IsDing(sent[1].msg, "dings", "Bob", 42), "another copy answered one ding: we still answer the other")
    Group(); FireEvent("PLAYER_LEVEL_UP", 31)
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:ding:Player-1-ME:31:1", "PARTY", "Zed"); RunTimers()
    check(#sent == 0, "a groupmate's copy congratulated us first: no second line")
    for _, bad in ipairs({ "CLAIM:ding:1", "CLAIM:ding", "CLAIM:ding:BOB:41", "CLAIM:win:BOB:42:1", "CLAIM::1", "CLAIM:" }) do
        check(pcall(FireEvent, "CHAT_MSG_ADDON", "CorpCeleb", bad, "PARTY", "Zed") and #timers == 0, "malformed claim ignored: " .. bad)
    end
    Group(); world.levels.party1 = 42; FireEvent("GROUP_ROSTER_UPDATE"); FireEvent("UNIT_LEVEL", "party1"); RunTimers()
    check(#sent == 1, "roster update just before the level event: still noticed")

    Group(); world.guids.party3, world.unitNames.party3 = "CAT", "Cat"
    FireEvent("GROUP_ROSTER_UPDATE"); Level("party3", 35); RunTimers()
    check(#sent == 0, "a newcomer's level loading in isn't a level-up")
    Group(); world.guids.party1 = nil; FireEvent("GROUP_ROSTER_UPDATE")
    world.guids.party1, world.levels.party1 = "BOB", 45; FireEvent("GROUP_ROSTER_UPDATE"); FireEvent("UNIT_LEVEL", "party1"); RunTimers()
    check(#sent == 0, "levelled while out of the group: no line on rejoining")
    Group(); FireEvent("UNIT_LEVEL", "nameplate1"); FireEvent("UNIT_LEVEL", "target"); RunTimers()
    check(#sent == 0, "strangers' levels are ignored")
    Group(); world.secret = 42; Level("party1", 42); RunTimers()
    check(#sent == 0, "a level the game hides is skipped")

    Group(); Level("party1", 42); FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:ding:BOB:42:1", "PARTY", "Zed"); RunTimers()
    check(#sent == 0 and printed[#printed - 1]:find("(someone levels up): Zed's", 1, true), "level-up: another copy got there first")
    Group(); ns.SetAuto("triggers", "ding", false); Level("party1", 42); RunTimers()
    check(#sent == 0, "level-ups unticked: no line")
    Load(); FireEvent("PLAYER_LEVEL_UP", 31); RunTimers()
    check(#sent == 0 and printed[1]:find("only you see this", 1, true) and printed[1]:find("31", 1, true), "Just me, solo outdoors: own ding shows")

    -- /corpding
    Load({ home = true }); world.guids.target = "BOB"; world.unitNames.target, world.levels.target = "Bob", 42
    Run("CORPCELEBRATE_DING")
    check(sent[1].chan == "SAY" and IsDing(sent[1].msg, "dings", "Bob", 42), "/corpding: a stranger hears it in Say")
    world.targetInGroup = true; Run("CORPCELEBRATE_DING")
    check(sent[2].chan == "PARTY" and IsDing(sent[2].msg, "dings", "Bob", 42), "/corpding: a group member, in group chat")
    world.levels.target = -1; Run("CORPCELEBRATE_DING")
    check(#sent == 2 and LastPrinted():find("won't say what level"), "/corpding: level hidden, says so")
    world.npc = true; Run("CORPCELEBRATE_DING")
    check(#sent == 3 and IsDing(sent[3].msg, "mydings", nil, 30), "/corpding: with an NPC targeted, it's about you")
    check(SLASH_CORPCELEBRATE_DING1 == "/corpding", "/corpding registered")

    -- /corpwelcome
    Load({ home = true }); Run("CORPCELEBRATE_WELCOME")
    check(sent[1].chan == "PARTY" and IsDing(sent[1].msg, "groupwelcomes"), "/corpwelcome: no target, welcomes the whole group")
    world.guids.target, world.unitNames.target = "BOB", "Bob"; Run("CORPCELEBRATE_WELCOME")
    check(sent[2].chan == "PARTY" and IsDing(sent[2].msg, "groupwelcomes"), "/corpwelcome: target isn't in the group, so not named")
    world.targetInGroup = true; CorpCelebrate_RunCommand("welcome")
    check(sent[3].chan == "PARTY" and IsDing(sent[3].msg, "welcomes", "Bob"), "/corpwelcome: a group member, by name (and from a key binding)")
    world.guids.target = world.guids.player; Run("CORPCELEBRATE_WELCOME")
    check(#sent == 4 and IsDing(sent[4].msg, "groupwelcomes"), "/corpwelcome: targeting yourself welcomes the group")
    world.guids.target, world.npc = "BOB", true; Run("CORPCELEBRATE_WELCOME")
    check(#sent == 5 and IsDing(sent[5].msg, "groupwelcomes"), "/corpwelcome: an NPC is never named")
    world.npc = false; world.unitNames.target = nil
    Load(); Run("CORPCELEBRATE_WELCOME")
    check(#sent == 0 and LastPrinted():find("not in a group", 1, true), "/corpwelcome: solo, says so and posts nothing")
    for _, case in ipairs({
        { toc = 16001, second = "Cutter", expect = "Bob Cutter", what = "first name and surname on WoW Forever" },
        { toc = 16001, second = nil, expect = "Bob", what = "no surname yet, just the first name" },
        { toc = 110000, second = "Silvermoon", expect = "Bob", what = "elsewhere the realm is left out" },
    }) do
        Load({ home = true, toc = case.toc })
        world.guids.target, world.unitNames.target, world.unitSeconds.target = "BOB", "Bob", case.second
        world.targetInGroup = true; Run("CORPCELEBRATE_WELCOME")
        check(#sent == 1 and IsDing(sent[1].msg, "welcomes", case.expect), "/corpwelcome: " .. case.what)
        world.levels.target = 42; Run("CORPCELEBRATE_DING")
        check(#sent == 2 and IsDing(sent[2].msg, "dings", case.expect, 42), "/corpding: " .. case.what)
        Group(case.toc); world.unitSeconds.party1 = case.second; Level("party1", 42); RunTimers()
        check(#sent == 1 and IsDing(sent[1].msg, "dings", case.expect, 42), "automatic level-up: " .. case.what)
    end
    check(SLASH_CORPCELEBRATE_WELCOME1 == "/corpwelcome", "/corpwelcome registered")

    -- Too long for one message: cut between letters, never through an accented one.
    Load()
    for pad = 0, 1 do
        local long = ("x"):rep(pad) .. ("\195\169"):rep(200)
        ns.Whisper(long, "Bob")
        local got = sent[#sent].msg
        check(#got == 254 + pad and long:sub(1, #got) == got and (#got - pad) % 2 == 0, "cut doesn't split a letter (" .. #got .. ")")
    end
    Load(); ns.Whisper(("x"):rep(300), "Bob")
    check(#sent[1].msg == 255, "plain text still uses the full 255")

    -- A long name still fits in one message.
    Corp("all")
    local longest = 0
    for _, id in ipairs(ns.personaOrder) do
        for _, line in ipairs(ns.personas[id].dings) do
            longest = math.max(longest, #ns.Fill(line, { name = ("N"):rep(28), level = 60 }))
        end
    end
    check(longest <= 255, "level-up lines fit with a 28-letter name (longest " .. longest .. ")")
end

-- Several loot rolls at once schedule one post.
AutoParty()
for roll = 21, 25 do world.lootQuality[roll] = 4; FireEvent("START_LOOT_ROLL", roll, 60) end
check(#timers == 1, "five rolls at once: one timer (" .. #timers .. ")")
RunTimers()
check(#sent == 1, "five rolls at once: one loot line")

-- Group scans: cheap when there's nothing to do.
AutoParty({ home = true, raid = true, instance = "raid" })
world.deathChecks = 0
for _ = 1, 100 do FireEvent("UNIT_HEALTH", "raid7") end
check(world.deathChecks == 100, "living raider's health: one check each, no group scan (" .. world.deathChecks .. ")")
world.dead.raid7 = true
world.deathChecks = 0
FireEvent("UNIT_HEALTH", "raid7")
check(world.deathChecks > 1 and world.deathChecks <= 10, "a death scans the group, stopping at the first living member")
Load({ home = true, raid = true, instance = "raid" })
Corp("auto off")
world.deathChecks = 0
for _ = 1, 100 do FireEvent("UNIT_HEALTH", "raid7") end
check(world.deathChecks == 0, "automation off: health updates do nothing")
AutoParty({ home = true, raid = true, instance = "raid" })
ns.SetAuto("triggers", "wipe", false)
world.deathChecks = 0
FireEvent("UNIT_HEALTH", "raid7")
check(world.deathChecks == 0, "wipe trigger unticked: health updates do nothing")
AutoParty({ home = false, inst = true, instance = "pvp" })
world.deathChecks = 0
FireEvent("UNIT_HEALTH", "raid7")
check(world.deathChecks == 0, "battleground unticked: health updates do nothing")

-- Raid wipe outside a boss fight.
AutoParty({ home = true, raid = true, instance = "raid" })
for i = 1, 10 do world.dead["raid" .. i] = true end
FireEvent("UNIT_HEALTH", "raid10"); RunTimers()
check(#sent == 1 and sent[1].chan == "RAID" and InPool(sent[1].msg, "wipes"), "raid wipe: one wipe line in raid chat")

-- The player dying with everyone else offline isn't a group wipe.
AutoParty()
world.dead.player = true
for i = 1, 4 do world.offline["party" .. i] = true end
FireEvent("PLAYER_DEAD"); RunTimers()
check(#sent == 0, "only the player online and dead: not a wipe")

-- A missed ENCOUNTER_END doesn't switch off group-wipe detection for good.
AutoParty()
FireEvent("ENCOUNTER_START", 9, "Boss", 1, 5)
FireEvent("PLAYER_ENTERING_WORLD", false, false)
for _, u in ipairs(party) do world.dead[u] = true end
FireEvent("PLAYER_DEAD"); RunTimers()
check(#sent == 1, "zoning after a missed ENCOUNTER_END: wipes detected again")
AutoParty({ encounterAPI = true })
world.encounter = true
FireEvent("ENCOUNTER_START", 9, "Boss", 1, 5)
world.encounter = false -- the fight ended without ENCOUNTER_END
for _, u in ipairs(party) do world.dead[u] = true end
FireEvent("PLAYER_DEAD"); RunTimers()
check(#sent == 1, "IsEncounterInProgress says it's over: wipes detected again")
AutoParty({ encounterAPI = true })
world.encounter = true
FireEvent("ENCOUNTER_START", 9, "Boss", 1, 5)
for _, u in ipairs(party) do world.dead[u] = true end
FireEvent("PLAYER_DEAD"); RunTimers()
check(#sent == 0, "fight still in progress: group scan stays quiet")

-- Reading settings never writes to saved variables.
Load()
for _, t in ipairs(ns.AUTO_TRIGGERS) do ns.GetAuto("triggers", t.id); ns.GetAuto("odds", t.id) end
ns.GetAuto("enabled"); ns.GetAuto("places", "raid")
check(CorpCelebrateDB.auto == nil, "reading automation settings stores nothing")
Load({ settings = true })
check(CorpCelebrateDB.auto == nil, "showing the Automation page stores nothing")

-- /corp auto with a typo says how to use it, and changes nothing.
Load()
Corp("auto onn")
check(LastPrinted():find("/corp auto on or /corp auto off") and ns.GetMode() == "test", "/corp auto typo: usage hint")


-- How often: always the first, then a chance that rises ---------------------

-- Make every roll miss unless the chance is 100%.
local realRandom = math.random
local function AlwaysMiss() math.random = function(n) if n then return n end return 0.5 end end
local function RealDice() math.random = realRandom end

local function Kills(n)
    for _ = 1, n do
        FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
        now = now + 31
    end
end

Load({ home = true, instance = "party" })
Corp("auto on")
AlwaysMiss()
Kills(1)
check(#sent == 1, "first boss always posts")
Kills(4)
check(#sent == 1, "1 in 5: next four bosses (1 in 5, 4, 3, 2) miss")
check(ns.AutoOdds("win") == 1, "after four misses it's certain")
Kills(1)
check(#sent == 2, "fifth boss after the first: always posts")
check(ns.AutoOdds("win") == 5, "after posting the bag refills to 1 in 5")
check(addonSent[#addonSent].text == "CLAIM:win:1" and addonSent[#addonSent - 1].text == "CLAIM:win:0",
    "claims carry the result")

-- Wipes: first always, then 25/50/75/100.
FireEvent("ENCOUNTER_END", 2, "Boss2", 1, 5, 0); RunTimers(); now = now + 31
check(#sent == 3, "first wipe always posts")
for _ = 1, 3 do FireEvent("ENCOUNTER_END", 2, "Boss2", 1, 5, 0); RunTimers(); now = now + 31 end
check(#sent == 3, "1 in 4: next three wipes miss")
FireEvent("ENCOUNTER_END", 2, "Boss2", 1, 5, 0); RunTimers(); now = now + 31
check(#sent == 4, "fourth wipe after the first: always posts")

-- Loot isn't "always the first" by default.
world.lootQuality[31] = 4
FireEvent("START_LOOT_ROLL", 31, 60); RunTimers()
check(#sent == 4, "first loot roll isn't guaranteed by default")
RealDice()

-- A new dungeon starts over; a corpse run back into the same one doesn't.
GetInstanceInfo = function() return world.instanceName, "party", 1, "Normal", 5, 0, false, world.instanceID end
AlwaysMiss()
world.instanceName, world.instanceID = "Deadmines", 36
Load({ home = true, instance = "party" })
Corp("auto on")
GetInstanceInfo = function() return world.instanceName, "party", 1, "Normal", 5, 0, false, world.instanceID end
FireEvent("PLAYER_ENTERING_WORLD", true, false)
Kills(1)
check(#sent == 1, "first boss in the Deadmines posts")
world.instance = nil; FireEvent("PLAYER_ENTERING_WORLD", false, false) -- died, released
now = now + 120
world.instance = "party"; FireEvent("PLAYER_ENTERING_WORLD", false, false) -- ran back in
Kills(1)
check(#sent == 1, "corpse run: the next boss isn't 'first' again")
world.instance = nil; FireEvent("PLAYER_ENTERING_WORLD", false, false)
world.instance, world.instanceName, world.instanceID = "party", "Wailing Caverns", 43
FireEvent("PLAYER_ENTERING_WORLD", false, false)
Kills(1)
check(#sent == 2, "new dungeon: first boss posts again")
world.instance = nil; FireEvent("PLAYER_ENTERING_WORLD", false, false)
now = now + 31 * 60
world.instance = "party"; FireEvent("PLAYER_ENTERING_WORLD", false, false)
Kills(1)
check(#sent == 3, "same dungeon after half an hour away: a fresh run")
RealDice()
GetInstanceInfo = nil

-- Every copy keeps the same count from the claims it hears.
AutoParty()
ns.SetAuto("odds", "win", 5)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Other"); RunTimers()
check(ns.AutoOdds("win") == 5, "heard a posted claim: first is used up, chance at the start")
now = now + 31
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Other"); RunTimers()
check(ns.AutoOdds("win") == 4, "heard a missed claim: chance rises")
now = now + 31
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Other")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Third")
RunTimers()
check(ns.AutoOdds("win") == 3, "two claims for one event count once")
now = now + 31
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win", "PARTY", "Other"); RunTimers()
check(ns.AutoOdds("win") == 5, "a claim without a result counts as posted")

-- Bystander hears two same-moment claims, the loser's first: records the winner's result.
AutoParty()
ns.SetAuto("odds", "win", 5)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Other"); RunTimers() -- use up "first"
now = now + 31
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Zed")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Alice")
RunTimers()
check(ns.AutoOdds("win") == 5, "bystander: Alice (posted) beats Zed (missed), so no miss recorded")
now = now + 31
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Zed")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Alice")
RunTimers()
check(ns.AutoOdds("win") == 4, "bystander: Alice (missed) beats Zed (posted), so a miss is recorded")

-- Having just posted doesn't stop us counting a teammate's claim.
AutoParty()
ns.SetAuto("odds", "win", 5)
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Other"); RunTimers()
now = now + 20
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:0", "PARTY", "Other"); RunTimers()
check(ns.AutoOdds("win") == 4, "a teammate's claim 20s later still counts")

-- Same-moment claims: the winner's result is the one everyone records.
AutoParty()
ns.SetAuto("first", "win", false)
ns.SetAuto("odds", "win", 5)
AlwaysMiss()
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot()
RunNextTimer() -- we claim, and miss
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Aaron") -- Aaron sorts first and posted
RunTimers()
check(#sent == 0 and ns.AutoOdds("win") == 5, "rival wins: we record their post, not our miss")
RealDice()


-- Raids off by default.
Load({ home = true, raid = true, instance = "raid" })
Corp("auto on")
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 10, 1); RunTimers()
check(#sent == 0 and #addonSent == 0, "raids are off by default")

-- Losing to another copy is explained, once, to this player only.
do
    local function Notes()
        local n = 0
        for _, line in ipairs(printed) do if line:find("your line wasn't posted", 1, true) then n = n + 1 end end
        return n
    end
    local function Kill() FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1) end
    local function Claim(text, from) FireEvent("CHAT_MSG_ADDON", "CorpCeleb", text, "PARTY", from) end

    AutoParty(); Kill(); Claim("CLAIM:win:1", "Bob"); RunTimers()
    check(#sent == 0 and Notes() == 1, "held back while waiting: one note")
    check(printed[#printed - 1]:find("(boss killed): Bob's CorpCelebrate", 1, true), "the note says what for and who posted")
    check(LastPrinted():find("Options > AddOns > CorpCelebrate > Automation", 1, true), "the first note says where to turn them off")
    now = now + 31; Kill(); Claim("CLAIM:win:1", "Bob"); RunTimers()
    check(Notes() == 2 and LastPrinted():find("your line wasn't posted", 1, true), "later notes don't repeat where to turn them off")
    AutoParty(); Kill(); WaitOutLoot(); RunNextTimer(); Claim("CLAIM:win:1", "Aaron"); RunTimers()
    check(#sent == 0 and Notes() == 1, "lost a same-moment claim: one note")
    AutoParty(); Claim("CLAIM:win:1", "Bob"); Kill(); RunTimers()
    check(#sent == 0 and Notes() == 1, "claim heard before our own event: one note")
    AutoParty(); Kill(); WaitOutLoot(); RunNextTimer(); Claim("CLAIM:win:1", "Zed"); RunTimers()
    check(#sent == 1 and Notes() == 0, "we won: no note")
    AutoParty(); Kill(); Claim("CLAIM:win:0", "Bob"); RunTimers()
    check(#sent == 0 and Notes() == 0, "their dice said no line: no note")
    AutoParty(); ns.SetAuto("triggers", "win", false); Kill(); Claim("CLAIM:win:1", "Bob"); RunTimers()
    check(Notes() == 0, "event unticked here: no note")
    AutoParty(); Kill(); RunTimers(); now = now + 31; Claim("CLAIM:win:1", "Bob"); RunTimers()
    check(#sent == 1 and Notes() == 0, "a later claim we weren't after: no note")

    AutoParty(); Corp("notes off")
    check(ns.GetAuto("notes") == false and LastPrinted():find("notes are off"), "/corp notes off turns them off")
    Kill(); Claim("CLAIM:win:1", "Bob"); RunTimers()
    check(#sent == 0 and Notes() == 0, "notes off: held back silently")
    Corp("notes on")
    check(ns.GetAuto("notes") == true and LastPrinted():find("notes are on"), "/corp notes on turns them on")
    Corp("notes maybe")
    check(ns.GetAuto("notes") == true and LastPrinted():find("use /corp notes on"), "/corp notes typo: usage hint")
end

-- A five-player group where everyone runs it: one line per boss.
-- Simulate five copies by loading the add-on five times and passing claims between them.
do
    local copies = {}
    for i = 1, 5 do
        Load({ home = true, instance = "party" })
        Corp("auto on")
        UnitName = function() return "Player" .. i end
        copies[i] = { ns = ns, frames = frames, sent = sent, addonSent = addonSent, timers = timers, unitName = UnitName }
    end
    -- Point the shared stand-ins at copy i.
    local function Activate(i)
        local c = copies[i]
        sent, addonSent, UnitName = c.sent, c.addonSent, c.unitName
        C_Timer.After = function(d, fn) c.timers[#c.timers + 1] = { at = now + d, fn = fn } end
    end
    for i, c in ipairs(copies) do
        Activate(i)
        for _, f in ipairs(c.frames) do
            if f._events.ENCOUNTER_END then f._scripts.OnEvent(f, "ENCOUNTER_END", 1, "Boss", 1, 5, 1) end
        end
    end
    -- Run all copies' timers in time order; deliver each claim to the other copies straight away.
    local function Deliver(from, msg)
        for j, c in ipairs(copies) do
            if j ~= from then
                Activate(j)
                for _, f in ipairs(c.frames) do
                    if f._events.CHAT_MSG_ADDON then
                        f._scripts.OnEvent(f, "CHAT_MSG_ADDON", msg.prefix, msg.text, msg.chan, "Player" .. from)
                    end
                end
            end
        end
    end
    while true do
        local best, bestCopy, bestIndex
        for i, c in ipairs(copies) do
            for k, t in ipairs(c.timers) do
                if not best or t.at < best.at then best, bestCopy, bestIndex = t, i, k end
            end
        end
        if not best then break end
        table.remove(copies[bestCopy].timers, bestIndex)
        if best.at > now then now = best.at end
        local c = copies[bestCopy]
        Activate(bestCopy)
        local before = #c.addonSent
        best.fn()
        for m = before + 1, #c.addonSent do Deliver(bestCopy, c.addonSent[m]) end
    end
    local total = 0
    for _, c in ipairs(copies) do total = total + #c.sent end
    check(total == 1, "five copies in one group: one line for the boss kill (" .. total .. ")")
end

-- /corp who.
Load({ home = true, instance = "party" })
Corp("who")
check(addonSent[1] and addonSent[1].text == "WHO" and addonSent[1].chan == "PARTY", "/corp who asks the group")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "HERE:1.4.0:on", "PARTY", "Bob-RealmA")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "HERE:1.3.0:off", "PARTY", "Alice-RealmB")
RunTimers()
check(LastPrinted():find("no spam") and printed[#printed - 1]:find("2 others in your group have it: Alice%-RealmB %(1.3.0, automatic off%), Bob %(1.4.0, automatic on%)"),
    "/corp who lists replies after a moment")
Load({ home = true, instance = "party" })
Corp("who"); RunTimers()
check(LastPrinted():find("nobody else"), "/corp who with no replies says so")
Load({ home = false })
Corp("who")
check(LastPrinted():find("not in a group") and #addonSent == 0, "/corp who solo: nothing sent")
Load({ home = true, instance = "party" })
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "WHO", "PARTY", "Bob")
check(#addonSent == 0 and #timers == 1, "answers WHO after a short random wait")
RunTimers()
check(addonSent[1] and addonSent[1].text:find("^HERE:.+:test$") and addonSent[1].chan == "PARTY", "answers WHO with version and automatic status")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "HERE:1.4.0:on", "PARTY", "Bob")
check(#printed == 0 or not LastPrinted():find("Bob"), "stray HERE replies are ignored")


-- The run's counts survive a /reload in the same place, but not a long logout.
GetInstanceInfo = function() return "Deadmines", "party", 1, "Normal", 5, 0, false, 36 end
AlwaysMiss()
Load({ home = true, instance = "party" })
Corp("auto on")
FireEvent("PLAYER_ENTERING_WORLD", true, false)
Kills(2) -- first posts, second misses
check(#sent == 1 and ns.AutoOdds("win") == 4, "before reload: first used, one miss")
local saved = CorpCelebrateDB
Load({ home = true, instance = "party", db = saved, keepClock = true }) -- /reload
FireEvent("PLAYER_ENTERING_WORLD", false, true)
check(ns.AutoOdds("win") == 4, "after /reload in the same dungeon: counts carry on")
FireEvent("PLAYER_LOGOUT")
now = now + 10
Load({ home = true, instance = "party", db = saved, keepClock = true })
FireEvent("PLAYER_ENTERING_WORLD", true, false)
check(ns.AutoOdds("win") == 4, "log out and straight back in: counts carry on")
FireEvent("PLAYER_LOGOUT")
now = now + 31 * 60
Load({ home = true, instance = "party", db = saved, keepClock = true })
FireEvent("PLAYER_ENTERING_WORLD", true, false)
check(ns.AutoOdds("win") == 1, "logged out over half an hour: a new run")
RealDice()
GetInstanceInfo = nil

-- Test mode: automatic lines go to your own chat window only.
AutoParty()
Corp("test on")
check(ns.GetAuto("test") == true and LastPrinted():find("test mode is on"), "/corp test on turns it on")
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 0, "test mode: nothing goes to the group")
check(#addonSent == 0, "test mode: no claim sent, so other copies post as normal")
check(InPool((printed[#printed - 1]:gsub("^.-only you see this%)|r ", "")), "celebrations"),
    "test mode: the line shows in your own chat window")
Corp("test off")
check(ns.GetAuto("test") == false and LastPrinted():find("test mode is off"), "/corp test off turns it off")
now = now + 31
FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); RunTimers()
check(#sent == 1, "test mode off: posts to the group again")
Corp("test maybe")
check(LastPrinted():find("use /corp test on"), "/corp test with another word explains itself")

Load({ home = true, instance = "party" })
Corp("auto off"); Corp("test off")
check(ns.GetMode() == "off" and LastPrinted():find("nothing to test"), "/corp test off never goes live from Off")
Corp("test on")
check(ns.GetMode() == "test", "/corp test on works from Off")

Load({ home = false })
Corp("auto on"); Corp("test on")
FireEvent("READY_CHECK"); RunTimers()
check(#sent == 0 and printed[#printed - 1]:find("only you see this", 1, true), "test mode works solo in the open world")

-- A miss is quiet: this is what new players start with. /corp log has it.
Load({ home = true, instance = "party" })
Corp("auto on"); Corp("test on")
AlwaysMiss()
Kills(1)
check(printed[#printed - 1]:find("only you see this", 1, true), "test mode: the first boss posts")
local before = #printed
Kills(1)
check(#printed == before and ns.AutoOdds("win") == 4, "test mode: a miss is quiet but still counts")
local log = CorpCelebrateDB.log
check(log[#log]:find("no line", 1, true), "test mode: a miss is in the log")
check(#sent == 0, "test mode: misses send nothing")
RealDice()

-- Test mode and /corp who.
Load({ home = true, instance = "party" })
Corp("auto on"); Corp("test on")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "WHO", "PARTY", "Bob"); RunTimers()
check(addonSent[1] and addonSent[1].text:find(":test$"), "answers WHO with test mode")
Corp("who")
FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "HERE:1.6.0:test", "PARTY", "Bob")
RunTimers()
check(printed[#printed - 1]:find("Bob (1.6.0, automatic in test mode)", 1, true), "/corp who shows who's in test mode")

---------------------------------------------------------------------------
-- Thank-you whispers
---------------------------------------------------------------------------

local nextAura = 100
-- Someone buffs us: by = GUID, extra = fields to change on the aura.
local function Buff(by, extra)
    nextAura = nextAura + 1
    local aura = { auraInstanceID = nextAura, name = "Arcane Intellect", isHelpful = true,
        duration = 1800, expirationTime = now + 1800 }
    for k, v in pairs(extra or {}) do aura[k] = v end
    world.casters[nextAura] = by
    FireEvent("UNIT_AURA", "player", { addedAuras = { aura } })
end
local BOB, ANN, CAT = "Player-1-BOB", "Player-2-ANN", "Player-1-CAT"
local function Outdoors(extra)
    Load(extra)
    Corp("auto on"); Corp("thanks on")
    world.names = { [BOB] = { "Bob" }, [ANN] = { "Ann", "RealmB" }, [CAT] = { "Cat", "" } }
end

Load()
check(ns.GetAuto("thanks") == false, "thanks: off by default")
Corp("auto on")
world.names = { [BOB] = { "Bob" } }
Buff(BOB); RunTimers()
check(#sent == 0, "thanks unticked: a buff gets no whisper")

Outdoors()
Buff(BOB)
check(#sent == 0 and timers[1].at >= now + 3, "thanks: waits a few seconds")
RunTimers()
check(#sent == 1 and sent[1].chan == "WHISPER" and sent[1].target == "Bob", "thanks: whispers the caster")
check(sent[1].msg:find("Arcane Intellect", 1, true) and not sent[1].msg:find("{", 1, true), "thanks: names the buff")
Buff(BOB, { name = "Dampen Magic" }); RunTimers()
check(#sent == 1, "thanks: once per person")
now = now + 29 * 60; Buff(BOB); RunTimers()
check(#sent == 1, "thanks: still quiet after 29 minutes")
now = now + 2 * 60; Buff(BOB); RunTimers()
check(#sent == 2, "thanks: again after half an hour")
Buff(ANN); RunTimers()
check(sent[3].target == "Ann-RealmB", "thanks: another realm's name is whole")
Buff(CAT); RunTimers()
check(sent[4].target == "Cat", "thanks: an empty realm adds nothing")

-- Three buffs at once from one person, and several people at once.
Outdoors()
Buff(BOB); Buff(BOB); Buff(BOB); Buff(ANN); Buff(CAT)
local times = {}
for _, t in ipairs(timers) do times[#times + 1] = t.at end
table.sort(times)
check(#times == 3 and times[2] - times[1] >= 4 - 1e-6 and times[3] - times[2] >= 4 - 1e-6, "thanks: one each, spaced out")
RunTimers()
check(#sent == 3, "thanks: three people, three whispers")

-- Several buffs from one person: the whisper names them all, once each.
Outdoors()
Buff(BOB); Buff(BOB, { name = "Dampen Magic" }); Buff(BOB)
RunTimers()
check(#sent == 1 and sent[1].msg:find("Arcane Intellect and Dampen Magic", 1, true), "thanks: names both buffs")
Outdoors()
Buff(BOB); Buff(BOB, { name = "Dampen Magic" }); Buff(BOB, { name = "Amplify Magic" }); RunTimers()
check(sent[1].msg:find("Arcane Intellect, Dampen Magic and Amplify Magic", 1, true), "thanks: names three")
Outdoors()
for i = 1, 20 do Buff(BOB, { name = "Quite A Long Buff Name " .. i }) end
RunTimers()
check(#sent == 1 and #sent[1].msg <= 255 and sent[1].msg:find(" and Quite A Long Buff Name %d"), "thanks: names as many as fit")

-- The game may not know a passing stranger's name until a moment after the buff lands.
do
    local function Log() return table.concat(CorpCelebrateDB.log or {}, "\n") end
    Outdoors(); world.names[BOB] = nil; Buff(BOB); world.names[BOB] = { "Bob" }; RunTimers()
    check(#sent == 1 and sent[1].target == "Bob", "thanks: looks the name up again if it wasn't ready")
    Outdoors(); world.names[BOB] = nil; Buff(BOB); RunNextTimer(); world.names[BOB] = { "Bob" }; RunTimers()
    check(#sent == 1 and sent[1].target == "Bob", "thanks: keeps trying for the name")
    Outdoors(); world.names[BOB] = nil; Buff(BOB); RunTimers()
    check(#sent == 0 and #timers == 0 and Log():find("couldn't find out their name", 1, true), "thanks: gives up on the name, and logs it")
    world.names[BOB] = { "Bob" }; now = now + 60; Buff(BOB); RunTimers()
    check(#sent == 1, "thanks: giving up doesn't use up their thank-you")
    Buff(BOB); Buff(BOB); RunTimers()
    local _, lines = Log():gsub("buff: Arcane Intellect from Bob %- no whisper: thanked them in the last half hour", "")
    check(lines == 1, "thanks: the log says why a buff was skipped, once")
    Outdoors({ home = true }); world.guids.party1 = BOB; Buff(BOB); RunTimers()
    check(#sent == 0 and Log():find("no whisper: they're in your group", 1, true), "thanks: the log says they're in your group")
    Outdoors(); Buff(BOB, { duration = 30, expirationTime = now + 30 }); RunTimers()
    check(not Log():find("buff:", 1, true), "thanks: short buffs aren't logged")
end

-- Topping up a buff arrives as an update.
local function Update(by, extra)
    nextAura = nextAura + 1
    local aura = { auraInstanceID = nextAura, name = "Arcane Intellect", isHelpful = true,
        duration = 1800, expirationTime = now + 1800 }
    for k, v in pairs(extra or {}) do aura[k] = v end
    world.casters[nextAura], world.auras[nextAura] = by, aura
    FireEvent("UNIT_AURA", "player", { updatedAuraInstanceIDs = { nextAura } })
end
Outdoors()
Update(BOB); RunTimers()
check(#sent == 1 and sent[1].target == "Bob", "thanks: a topped-up buff counts")
Update(ANN, { expirationTime = now + 1700 }); RunTimers()
check(#sent == 1, "thanks: an update that didn't restart the buff doesn't")
check(pcall(FireEvent, "UNIT_AURA", "player", { updatedAuraInstanceIDs = { 99999 } }) and #timers == 0, "thanks: an update for a buff that's gone is skipped")
world.secret = "SECRET"
check(pcall(FireEvent, "UNIT_AURA", "player", { updatedAuraInstanceIDs = { "SECRET" } })
    and pcall(FireEvent, "UNIT_AURA", "player", { updatedAuraInstanceIDs = "SECRET" }) and #timers == 0, "thanks: hidden updates are skipped")

-- What doesn't count.
local function Ignored(label, by, extra)
    Outdoors()
    world.guids.pet = "Pet-1"
    Buff(by, extra); RunTimers()
    check(#sent == 0, "thanks: ignores " .. label)
end
Ignored("your own buffs", "Player-1-ME")
Ignored("NPC buffs", "Creature-0-1")
Ignored("pets", "Pet-0-1")
Ignored("a buff with no known caster", nil)
Ignored("a caster with no name", "Player-9-WHO")
Ignored("short buffs", BOB, { duration = 30, expirationTime = 1030 })
Ignored("buffs with no end", BOB, { duration = 0, expirationTime = 0 })
Ignored("debuffs", BOB, { isHelpful = false })
Ignored("buffs you already had when you logged in", BOB, { duration = 1800, expirationTime = 1000 + 1700 })

-- Buffs hidden during a fight are skipped without errors.
Outdoors()
world.secret = "SECRET"
check(pcall(Buff, BOB, { expirationTime = "SECRET" }) and #timers == 0, "thanks: hidden timing is skipped")
check(pcall(Buff, "SECRET") and #timers == 0, "thanks: a hidden caster is skipped")
check(pcall(FireEvent, "UNIT_AURA", "player", "SECRET") and #timers == 0, "thanks: a hidden update is skipped")
check(pcall(FireEvent, "UNIT_AURA", "player", { addedAuras = "SECRET" }) and #timers == 0, "thanks: a hidden list is skipped")
check(pcall(FireEvent, "UNIT_AURA", "player", nil) and pcall(FireEvent, "UNIT_AURA", "player", { isFullUpdate = true }), "thanks: a full update is skipped")
Buff(BOB, { name = "SECRET" }); RunTimers()
check(#sent == 1 and sent[1].msg:find("that buff", 1, true), "thanks: a hidden name becomes 'that buff'")

-- Not while fighting: it waits, then gives up.
Outdoors()
local fighting = true
InCombatLockdown = function() return fighting end
Buff(BOB); RunNextTimer(); RunNextTimer()
check(#sent == 0 and #timers == 1, "thanks: waits while you're fighting")
fighting = false; RunNextTimer()
check(#sent == 1 and #timers == 0, "thanks: goes out once the fight ends")
fighting = true
Buff(ANN); RunTimers()
check(#sent == 1 and #timers == 0, "thanks: gives up on a long fight")
InCombatLockdown = nil

-- Settings saved by an older version know nothing about thanks.
Load({ db = { auto = { enabled = true, triggers = {} } } })
check(ns.GetAuto("thanks") == false, "thanks: off for settings from an older version")

-- Group members.
Outdoors({ home = true })
world.guids.party1 = BOB
Buff(BOB); RunTimers()
check(#sent == 0, "thanks: group members aren't whispered")
Buff(ANN); RunTimers()
check(#sent == 1 and sent[1].target == "Ann-RealmB", "thanks: strangers are, even in a group")

-- Follows automatic posting, and the places.
Outdoors(); Corp("auto off")
Buff(BOB); RunTimers()
check(#sent == 0, "thanks: nothing while automatic posting is off")
Outdoors()
Buff(BOB); Corp("thanks off"); RunTimers()
check(#sent == 0, "thanks: switched off while waiting")
Outdoors({ instance = "pvp" })
Buff(BOB); RunTimers()
check(#sent == 0, "thanks: not in battlegrounds unless they're ticked")
Outdoors(); ns.SetAuto("places", "world", false)
Buff(BOB); RunTimers()
check(#sent == 1, "thanks: 'open world (when you're in a group)' is about group posts")

-- Test mode: shown to you only, and it doesn't use up the real thank-you.
Outdoors(); Corp("test on")
Buff(BOB); RunTimers()
check(#sent == 0 and LastPrinted():find("only you see this)|r To Bob: ", 1, true), "thanks: test mode shows it to you only")
local before = #printed
Buff(BOB); RunTimers()
check(#printed == before, "thanks: once per person in test mode too")
Corp("test off")
Buff(BOB); RunTimers()
check(#sent == 1, "thanks: test mode didn't use up the real one")

-- Remembered across a /reload.
Outdoors()
Buff(BOB); RunTimers()
Outdoors({ db = CorpCelebrateDB, keepClock = true })
Buff(BOB); RunTimers()
check(#sent == 0, "thanks: a /reload doesn't thank Bob twice")

-- When add-ons aren't allowed to chat, it stays quiet and doesn't count.
Outdoors()
C_ChatInfo.InChatMessagingLockdown = function() return true end
Buff(BOB); RunTimers()
check(#sent == 0, "thanks: quiet during a chat lockdown")
C_ChatInfo.InChatMessagingLockdown = function() return false end
Buff(BOB); RunTimers()
check(#sent == 1, "thanks: Bob can still be thanked afterwards")
Outdoors({ sendErrors = true })
Buff(BOB)
check(pcall(RunTimers), "thanks: a blocked whisper causes no error")

-- Shouts never count, even from someone outside the group.
Outdoors()
C_Spell = { GetSpellName = function(id) return id == 6673 and "Battle Shout" or nil end }
Buff(BOB, { name = "Battle Shout", spellId = 11551 }); RunTimers()
check(#sent == 0, "thanks: a higher rank of Battle Shout doesn't count")
C_Spell = nil
Buff(BOB, { name = "Schlachtruf", spellId = 6673 }); RunTimers()
check(#sent == 0, "thanks: Battle Shout is known by its number too")
Buff(BOB, { name = "Arcane Intellect", spellId = 1459 }); RunTimers()
check(#sent == 1, "thanks: other buffs from the same person still do")

-- Older clients without GetAuraCasterGUID.
Outdoors()
C_UnitAuras = nil
world.guids.target = BOB
Buff(BOB, { sourceUnit = "target" }); RunTimers()
check(#sent == 1 and sent[1].target == "Bob", "thanks: falls back to the caster's unit")

-- One wipe is one wipe: only a fresh death counts, and only once the group has recovered.
do
    local size
    local function Party()
        AutoParty(); size = 5
        GetNumGroupMembers = function() return size end
        for i = 1, 4 do world.guids["party" .. i] = "Player-1-P" .. i end
    end
    local function Die(...)
        for _, unit in ipairs({ ... }) do
            world.dead[unit] = true
            FireEvent(unit == "player" and "PLAYER_DEAD" or "UNIT_HEALTH", unit)
        end
    end
    local function Rise(...)
        for _, unit in ipairs({ ... }) do
            world.dead[unit] = nil
            FireEvent(unit == "player" and "PLAYER_UNGHOST" or "UNIT_HEALTH", unit)
        end
    end
    local function Wipes() RunTimers(); now = now + 160; return #sent end
    local function Release() FireEvent("PLAYER_ALIVE"); for i = 1, 4 do FireEvent("UNIT_HEALTH", "party" .. i) end end

    Party(); Die("party1", "party2", "party3", "party4", "player")
    check(Wipes() == 1, "wipe: everyone dead posts once")
    Rise("party4"); size = 4; FireEvent("GROUP_ROSTER_UPDATE"); Release()
    check(Wipes() == 1, "wipe: someone gets up and leaves, the same wipe isn't counted again")

    Party(); Die("party1", "party2", "party3", "party4", "player"); Wipes()
    Rise("party4"); Die("party4")
    check(Wipes() == 1, "wipe: one person dying again on the way back isn't a new wipe")
    Rise("party1", "party2", "party3", "party4", "player"); Die("party1", "party2", "party3", "party4", "player")
    check(Wipes() == 2, "wipe: a proper second wipe still counts")

    Party(); Die("party1", "party2", "party3", "player"); Wipes()
    size = 4; FireEvent("GROUP_ROSTER_UPDATE"); Release()
    check(Wipes() == 0, "wipe: the last survivor leaving isn't a wipe")
    Party(); Die("party1", "party2", "party3", "player"); Wipes()
    world.offline.party4 = true; Release()
    check(Wipes() == 0, "wipe: nor is the last survivor logging off")

    -- A /reload while everyone's a ghost.
    Party(); for _, unit in ipairs({ "player", "party1", "party2", "party3", "party4" }) do world.dead[unit] = true end
    FireEvent("PLAYER_ENTERING_WORLD", false, true); Release()
    check(Wipes() == 0, "wipe: a /reload as a ghost doesn't count it again")
    Rise("party1", "player"); Die("party1", "player")
    check(Wipes() == 1, "wipe: the next one after a /reload counts")

    -- A boss fight that ends with a survivor, who then leaves.
    Party(); FireEvent("ENCOUNTER_START", 1, "Boss"); Die("party1", "party2", "party3", "player")
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 0)
    check(Wipes() == 1, "wipe: a lost boss fight posts")
    size = 4; FireEvent("GROUP_ROSTER_UPDATE"); Release()
    check(Wipes() == 1, "wipe: the boss wipe isn't counted again when the survivor leaves")
end

-- Boss kill lines wait for the loot rolls, or they're lost in the roll messages.
do
    local killedAt
    local function Kill() AutoParty(); killedAt = now; FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1) end
    local function Until(seconds) -- run the clock to this long after the kill
        while true do
            table.sort(timers, function(a, b) return a.at < b.at end)
            if not timers[1] or timers[1].at > killedAt + seconds then break end
            RunNextTimer()
        end
        now = killedAt + seconds
    end
    local function Roll(id, loot) FireEvent("START_LOOT_ROLL", id, 60000, loot) end
    local function LootChat() FireEvent("CHAT_MSG_LOOT", "Someone has selected Need") end

    Kill(); Until(8)
    check(#sent == 0 and #addonSent == 0, "boss loot: waits to see if rolls start")
    Until(13)
    check(#sent == 1, "boss loot: no rolls, posts soon after")

    Kill(); Until(5); Roll(51, 7); Roll(52, 7); Until(9); LootChat(); Until(14); LootChat(); Until(20)
    check(#sent == 0, "boss loot: waits while people are rolling")
    FireEvent("LOOT_ROLLS_COMPLETE", 7); LootChat(); Until(22)
    check(#sent == 0, "boss loot: lets the winner messages finish")
    Until(29)
    check(#sent == 1 and InPool(sent[1].msg, "celebrations"), "boss loot: posts once the rolls are done")

    Kill(); Until(4); Roll(53, 7); Roll(54, 8); Until(9); FireEvent("LOOT_ROLLS_COMPLETE", 7); Until(16)
    check(#sent == 0, "boss loot: one item done, still waiting for the other")
    Until(24)
    check(#sent == 1, "boss loot: doesn't wait for ever for someone who hasn't rolled")

    Kill(); Until(4); Roll(55, 7)
    for t = 5, 44 do Until(t); LootChat() end
    check(#sent == 0, "boss loot: still busy, still waiting")
    for t = 45, 50 do Until(t); LootChat() end
    check(#sent == 1, "boss loot: posts in the end, however busy it is")

    -- An older copy answers straight away. We're still waiting long after its 30-second gap.
    Kill(); Until(2); FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Zed")
    for t = 3, 44 do Until(t); LootChat() end
    RunTimers()
    check(#sent == 0, "boss loot: another copy already posted, so ours doesn't")

    -- A trash roll we never heard the end of doesn't hold up a later boss.
    AutoParty(); Roll(56, 9); now = now + 66; killedAt = now
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); LootChat(); Until(12)
    check(#sent == 1, "boss loot: old rolls are forgotten")

    AutoParty(); FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 0); killedAt = now; Until(4)
    check(#sent == 1 and InPool(sent[1].msg, "wipes"), "boss loot: wipes don't wait")
end

-- WoW Forever has surnames, not realms: ours must never be added to someone else's name.
do
    AutoParty({ toc = 16001, noRealm = true })
    world.unitNames.player, world.unitSeconds.player = "Cantankerous", "Girth"
    UnitFullName = function(unit) return world.unitNames[unit], world.unitSeconds[unit] end
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot(); RunNextTimer()
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", world.intro, "PARTY", "Cantankerous Girth")
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Cantankerous Girth")
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Burt Cutter")
    RunTimers()
    local log = table.concat(CorpCelebrateDB.log, "\n")
    check(#sent == 0 and log:find("win answered by Burt Cutter$") ~= nil, "Forever: the winner's own name is logged")
    check(not log:find("-Girth", 1, true) and not log:find("the game calls us", 1, true), "Forever: our surname isn't used as a realm")
    check(table.concat(printed, "|"):find("Burt Cutter's CorpCelebrate", 1, true) ~= nil, "Forever: the note names them in full")

    -- Same first name, different surname: two different people.
    AutoParty({ toc = 16001, noRealm = true })
    world.unitNames.player, world.unitSeconds.player = "Cantankerous", "Girth"
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1); WaitOutLoot(); RunNextTimer()
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Cantankerous Abbott")
    RunTimers()
    check(#sent == 0, "Forever: a shared first name isn't us")
end

-- Food and water from a trade.
do
    ERR_TRADE_COMPLETE = "Trade complete."
    local theirs, mine, gold
    local function Trade(guid, their, my, money)
        world.guids.NPC = guid
        world.unitNames.NPC, world.unitSeconds.NPC = unpack(world.names[guid] or {})
        theirs, mine, gold = their or {}, my or {}, money or 0
        GetTradeTargetItemInfo = function(i) return theirs[i] and theirs[i].name end
        GetTradeTargetItemLink = function(i) return theirs[i] and theirs[i].link end
        GetTradePlayerItemInfo = function(i) return mine[i] and mine[i].name end
        GetPlayerTradeMoney = function() return gold end
        C_Item = C_Item or {}
        C_Item.GetItemInfoInstant = function(link)
            local sub = world.itemClass[link]
            return sub and sub[3] or 1, "t", "s", "", 0, sub and sub[1], sub and sub[2]
        end
        FireEvent("TRADE_SHOW")
        FireEvent("TRADE_ACCEPT_UPDATE", 1, 1)
    end
    local WATER = { name = "Conjured Water", link = "item:WATER" }
    local MUFFIN = { name = "Conjured Muffin", link = "item:MUFFIN" }
    local GEM = { name = "Mana Ruby", link = "item:GEM" }
    local function Done() FireEvent("UI_INFO_MESSAGE", 1, ERR_TRADE_COMPLETE) end
    local function Gifts(extra)
        Outdoors(extra)
        ns.SetAuto("gifts", true)
        world.itemClass = { ["item:WATER"] = { 0, 5 }, ["item:MUFFIN"] = { 0, 5 }, ["item:GEM"] = { 0, 1 } }
    end

    Load()
    check(ns.GetAuto("gifts") == false, "gifts: off by default")
    Outdoors(); world.itemClass = { ["item:WATER"] = { 0, 5 } }
    Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 0, "gifts unticked: water gets no whisper")

    Gifts(); Trade(BOB, { WATER }); RunTimers()
    check(#sent == 0, "gifts: nothing until the trade completes")
    Done(); RunTimers()
    check(#sent == 1 and sent[1].chan == "WHISPER" and sent[1].target == "Bob", "gifts: whispers the mage")
    check(sent[1].msg:find("Conjured Water", 1, true) and not sent[1].msg:find("{", 1, true), "gifts: names what they gave")
    Trade(BOB, { MUFFIN }); Done(); RunTimers()
    check(#sent == 1, "gifts: food after water, no second whisper")
    now = now + 31 * 60; Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 2, "gifts: again after half an hour")

    Gifts(); Trade(BOB, { WATER, MUFFIN }); Done(); RunTimers()
    check(#sent == 1 and sent[1].msg:find("Conjured Water and Conjured Muffin", 1, true), "gifts: names both")
    Buff(BOB); RunTimers()
    check(#sent == 1, "gifts: a buff from the same person right after isn't a second whisper")
    Gifts(); ns.SetAuto("thanks", true); Buff(BOB); Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 1, "gifts: water while a buff thank-you is on its way, still one whisper")

    Gifts(); Trade(BOB, { GEM }); Done(); RunTimers()
    check(#sent == 0, "gifts: other items don't count")
    Gifts(); Trade(BOB, { WATER }, { { name = "Linen Cloth" } }); Done(); RunTimers()
    check(#sent == 0, "gifts: a swap isn't a gift")
    Gifts(); Trade(BOB, { WATER }, {}, 5000); Done(); RunTimers()
    check(#sent == 0, "gifts: a purchase isn't a gift")
    Gifts(); Trade(BOB, { WATER }); RunTimers()
    FireEvent("TRADE_CLOSED"); RunTimers()
    check(#sent == 0, "gifts: a cancelled trade gets no whisper")
    Trade(ANN, {}); Done(); RunTimers()
    check(#sent == 0, "gifts: a trade with nothing in it, and no stale water from the last one")
    Gifts(); Trade("Creature-0-1", { WATER }); Done(); RunTimers()
    check(#sent == 0, "gifts: only players")

    Gifts({ home = true }); world.guids.party1 = BOB
    Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 1 and sent[1].target == "Bob", "gifts: group members are thanked too")
    Trade(ANN, { WATER }); Done(); RunTimers()
    check(#sent == 2 and sent[2].target == "Ann-RealmB", "gifts: another realm is addressed Name-Realm")

    Gifts(); Corp("auto off"); Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 0, "gifts: nothing while automatic posting is off")
    Gifts(); Trade(BOB, { WATER }); Done(); ns.SetAuto("gifts", false); RunTimers()
    check(#sent == 0, "gifts: switched off while waiting")
    Gifts({ instance = "pvp" }); Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 0, "gifts: not in battlegrounds unless they're ticked")

    Gifts(); ns.SetAuto("test", true); Trade(BOB, { WATER }); Done(); RunTimers()
    check(#sent == 0 and LastPrinted():find("only you see this)|r To Bob: ", 1, true), "gifts: test mode shows it to you only")

    Gifts(); fighting = true; InCombatLockdown = function() return fighting end
    Trade(BOB, { WATER }); Done(); RunNextTimer(); RunNextTimer()
    check(#sent == 0 and #timers == 1, "gifts: waits while you're fighting")
    fighting = false; RunNextTimer()
    check(#sent == 1 and #timers == 0, "gifts: goes out once the fight ends")
    InCombatLockdown = nil

    -- Healthstones: same tick box and limits, their own lines.
    local STONE = { name = "Greater Healthstone", link = "item:STONE" }
    local function IsStoneLine(msg, item)
        for _, line in ipairs(ns.personas.influencer.healthstones) do
            if ns.Fill(line, { item = item }) == msg then return true end
        end
        return false
    end
    Gifts(); world.itemClass["item:STONE"] = { 0, 8 }
    Trade(BOB, { STONE }); Done(); RunTimers()
    check(#sent == 1 and sent[1].target == "Bob" and IsStoneLine(sent[1].msg, "Greater Healthstone"), "healthstone: a healthstone line")
    Trade(BOB, { STONE }); Done(); RunTimers()
    check(#sent == 1, "healthstone: shares the half-hour limit")
    Gifts(); world.itemClass["item:STEIN"] = { 0, 8, 5510 }
    Trade(BOB, { { name = "Grosser Gesundheitsstein", link = "item:STEIN" } }); Done(); RunTimers()
    check(#sent == 1 and IsStoneLine(sent[1].msg, "Grosser Gesundheitsstein"), "healthstone: known by id in other languages")
    Gifts(); world.itemClass["item:STONE"] = { 0, 8 }
    Trade(BOB, { STONE, WATER }); Done(); RunTimers()
    check(#sent == 1 and sent[1].msg:find("Greater Healthstone and Conjured Water", 1, true) and not IsStoneLine(sent[1].msg, "Greater Healthstone and Conjured Water"),
        "healthstone: with water, one food line naming both")
    Gifts(); world.itemClass["item:STONE"] = { 0, 8 }
    Trade(BOB, { STONE }, { { name = "Linen Cloth" } }); Done(); RunTimers()
    check(#sent == 0, "healthstone: a swap isn't a gift")
    Gifts(); world.itemClass["item:BOOK"] = { 9, 0 }
    Trade(BOB, { { name = "Book of Healthstone", link = "item:BOOK" } }); Done(); RunTimers()
    check(#sent == 0, "healthstone: only the stone itself")

    -- A rogue opening our lockbox in the "will not be traded" slot.
    do
        LOCKED = "Locked"
        local BOX = { name = "Strong Iron Lockbox", link = "|Hitem:4637::|h", id = 4637 }
        local bags, slot7
        local function Boxes(extra)
            Gifts(extra); ns.SetAuto("gifts", false); ns.SetAuto("favours", true)
            slot7 = BOX
            bags = { { id = 4637, locked = true }, { id = 4637, locked = true }, { id = 4637 }, { id = 117 } }
            C_Container = {
                GetContainerNumSlots = function(bag) return bag == 0 and 6 or 0 end,
                GetContainerItemID = function(_, slot) return bags[slot] and bags[slot].id end,
            }
            C_TooltipInfo = { GetBagItem = function(_, slot)
                return { lines = { { leftText = "An item" }, { leftText = bags[slot].locked and LOCKED or "Right-click to open" } } }
            end }
            GetTradePlayerItemLink = function(i) return i == 7 and slot7 and slot7.link or nil end
        end
        local function Swap(guid, my, money)
            Trade(guid, {}, my, money)
            local others = GetTradePlayerItemInfo
            GetTradePlayerItemInfo = function(i) if i == 7 then return slot7 and slot7.name end return others(i) end
            FireEvent("TRADE_PLAYER_ITEM_CHANGED", 7)
        end
        local function IsLockLine(msg)
            for _, line in ipairs(ns.personas.influencer.lockpicks) do
                if ns.Fill(line, { item = BOX.name }) == msg then return true end
            end
            return false
        end

        Boxes(); Swap(BOB); bags[1].locked = nil; Done(); RunTimers()
        check(#sent == 1 and sent[1].chan == "WHISPER" and sent[1].target == "Bob" and IsLockLine(sent[1].msg), "lockbox: thanks the rogue")
        Swap(BOB); bags[2].locked = nil; Done(); RunTimers()
        check(#sent == 1, "lockbox: a second box, no second whisper")
        Boxes(); Swap(BOB); Done(); RunNextTimer(); bags[1].locked = nil; RunTimers()
        check(#sent == 1, "lockbox: waits for the box to show as unlocked")
        Boxes(); Swap(BOB, {}, 5000); bags[1].locked = nil; Done(); RunTimers()
        check(#sent == 1, "lockbox: a tip doesn't stop the thanks")
        Boxes(); Swap(BOB); Done(); RunTimers()
        check(#sent == 0 and #timers == 0, "lockbox: still locked, no whisper")
        Boxes(); Swap(BOB); FireEvent("TRADE_CLOSED"); RunTimers()
        check(#sent == 0, "lockbox: a cancelled trade gets no whisper")
        Boxes(); slot7 = { name = "Sword", link = "|Hitem:117::|h" }; Swap(BOB); Done(); RunTimers()
        check(#sent == 0 and #timers == 0, "lockbox: an enchanted item isn't a lockbox")
        Boxes(); ns.SetAuto("favours", false); Swap(BOB); bags[1].locked = nil; Done(); RunTimers()
        check(#sent == 0, "lockbox: nothing while unticked")
        Boxes(); ns.SetAuto("gifts", true); Trade(BOB, { WATER }); Swap(BOB); bags[1].locked = nil
        theirs = { WATER }; FireEvent("TRADE_ACCEPT_UPDATE", 1, 1); Done(); RunTimers()
        check(#sent == 1, "lockbox: water and a lockpick in one trade is one whisper")
        Boxes(); C_TooltipInfo = nil; Swap(BOB); bags[1].locked = nil; Done(); RunTimers()
        check(#sent == 0, "lockbox: no error where the game can't say what's locked")
        C_Container, C_TooltipInfo, GetTradePlayerItemLink, LOCKED = nil, nil, nil, nil
    end

    -- WoW Forever: the second name is a surname, and whispers need "First Surname".
    local function Log() return table.concat(CorpCelebrateDB.log or {}, "\n") end
    local JAINA = "Player-1-JAINA"
    Gifts({ toc = 16001, noRealm = true }); world.names[JAINA] = { "Jaina", "Proudmoore" }
    Trade(JAINA, { WATER }); FireEvent("TRADE_CLOSED"); Done(); RunTimers()
    check(#sent == 1 and sent[1].target == "Jaina Proudmoore", "gifts: Forever, whispers First Surname")
    check(Log():find("got Conjured Water (0/5) - whispering", 1, true) and Log():find("whisper to Jaina Proudmoore sent", 1, true),
        "gifts: the log says what happened")
    Trade(JAINA, { WATER }); Done(); RunTimers()
    check(#sent == 1 and Log():find("thanked them in the last half hour", 1, true), "gifts: the log says why not")
    Gifts({ toc = 16001 }); ns.SetAuto("thanks", true); world.names[JAINA] = { "Jaina", "Proudmoore" }
    Buff(JAINA); RunTimers()
    check(#sent == 1 and sent[1].target == "Jaina Proudmoore", "thanks: Forever, whispers First Surname")
    Gifts({ toc = 16001 }); ns.SetAuto("thanks", true); world.names[JAINA] = { "Jaina" }
    GetPlayerInfoByGUID = function() return "Mage", "MAGE", "Human", "Human", 3, "Jaina", "Proudmoore" end
    Buff(JAINA); RunTimers()
    check(sent[1] and sent[1].target == "Jaina Proudmoore", "thanks: Forever, finds a missing surname")
    GetPlayerInfoByGUID = nil
    Gifts({ toc = 16001 }); world.names[JAINA] = { "Jaina Proudmoore", "Proudmoore" }
    Trade(JAINA, { WATER }); Done(); RunTimers()
    check(sent[1] and sent[1].target == "Jaina Proudmoore", "gifts: Forever, surname not added twice")
    -- The partner is gone but the window still has news: keep what we saw.
    Gifts(); Trade(BOB, { WATER }); world.guids.NPC, theirs = nil, {}
    FireEvent("TRADE_ACCEPT_UPDATE", 0, 0); Done(); RunTimers()
    check(#sent == 1, "gifts: emptying the closing window doesn't lose the water")
    -- A rez names only the first name; the group knows the rest.
    Gifts({ toc = 16001, home = true }); ns.SetAuto("favours", true)
    world.unitNames.party2, world.unitSeconds.party2 = "Jaina", "Proudmoore"
    world.dead.player = true; FireEvent("RESURRECT_REQUEST", "Jaina"); world.dead.player = nil
    FireEvent("PLAYER_ALIVE"); RunTimers()
    check(sent[1] and sent[1].target == "Jaina Proudmoore", "favours: Forever, whispers First Surname")

    Gifts()
    check(pcall(FireEvent, "UI_INFO_MESSAGE", 1, "SECRET") and pcall(FireEvent, "UI_INFO_MESSAGE") and #timers == 0, "gifts: hidden or missing messages are skipped")
    GetTradeTargetItemInfo, GetTradePlayerItemInfo = nil, nil
    check(pcall(FireEvent, "TRADE_SHOW") and pcall(Done) and #timers == 0, "gifts: a client without trade functions causes no error")
end

-- Resurrections and summons.
do
    local function Favours(extra)
        Outdoors(extra)
        ns.SetAuto("favours", true)
    end
    local function Rez(name)
        world.dead.player = true
        FireEvent("RESURRECT_REQUEST", name)
    end
    local function AcceptRez() world.dead.player = nil; FireEvent("PLAYER_ALIVE") end
    local function Summon(name) world.summoner = name; FireEvent("CONFIRM_SUMMON") end
    local function AcceptSummon() C_SummonInfo.ConfirmSummon() end

    Load()
    check(ns.GetAuto("favours") == false, "favours: off by default")
    Outdoors(); Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 0, "favours unticked: a rez gets no whisper")

    Favours(); Rez("Bob"); RunTimers()
    check(#sent == 0, "favours: nothing until you accept")
    AcceptRez(); RunTimers()
    check(#sent == 1 and sent[1].chan == "WHISPER" and sent[1].target == "Bob", "favours: whispers the rezzer")
    check(sent[1].msg:find("the resurrection", 1, true) and not sent[1].msg:find("{", 1, true), "favours: names the rez")
    Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 1, "favours: once per person")
    now = now + 31 * 60; Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 2, "favours: again after half an hour")

    Favours(); world.guids.Bob = BOB; Rez("Bob"); AcceptRez(); Summon("Bob"); AcceptSummon(); RunTimers()
    check(#sent == 1 and sent[1].msg:find("the resurrection and the summon", 1, true), "favours: a rez then a summon, one whisper naming both")
    Buff(BOB); RunTimers()
    check(#sent == 1, "favours: a buff from the same person afterwards isn't a second whisper")

    Favours(); Rez("Bob"); AcceptRez(); FireEvent("PLAYER_ALIVE"); RunTimers()
    check(#sent == 1, "favours: coming back to life twice thanks once")
    Favours(); Rez("Bob"); FireEvent("PLAYER_ALIVE"); world.dead.player = nil; RunTimers()
    check(#sent == 0, "favours: still dead when it fires (released to a graveyard): no thanks")
    Favours(); Rez("Bob"); now = now + 200; AcceptRez(); RunTimers()
    check(#sent == 0, "favours: an old offer isn't thanked")
    Favours(); Rez("Me"); AcceptRez(); RunTimers()
    check(#sent == 0, "favours: resurrecting yourself isn't thanked")
    Favours(); world.secret = "SECRET"; Rez("SECRET"); AcceptRez(); RunTimers()
    check(#sent == 0, "favours: a hidden name is skipped"); world.secret = nil

    -- Summons.
    Favours(); Summon("Ann-RealmB"); RunTimers()
    check(#sent == 0, "favours: a summon offer on its own isn't thanked")
    AcceptSummon(); RunTimers()
    check(#sent == 1 and sent[1].target == "Ann-RealmB" and sent[1].msg:find("the summon", 1, true), "favours: whispers the summoner once you accept")
    Favours(); Summon("Bob"); FireEvent("CANCEL_SUMMON"); AcceptSummon(); RunTimers()
    check(#sent == 0, "favours: a withdrawn summon isn't thanked")
    Favours(); Summon("Bob"); FireEvent("PLAYER_ENTERING_WORLD"); RunTimers()
    check(#sent == 0, "favours: arriving without pressing accept isn't a thanks while the button can be listened to")
    Favours({ noHook = true }); Summon("Bob"); FireEvent("PLAYER_ENTERING_WORLD"); RunTimers()
    check(#sent == 1, "favours: with no button to listen to, arriving after an offer is thanked")
    Favours(); AcceptSummon(); RunTimers()
    check(#sent == 0, "favours: pressing accept with no offer does nothing")

    Favours({ home = true }); world.guids.party1 = BOB; world.guids.Bob = BOB
    Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 1 and sent[1].target == "Bob", "favours: group members are thanked")

    Favours(); Corp("auto off"); Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 0, "favours: nothing while automatic posting is off")
    Favours(); Rez("Bob"); AcceptRez(); ns.SetAuto("favours", false); RunTimers()
    check(#sent == 0, "favours: switched off while waiting")
    Favours({ instance = "raid" }); Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 0, "favours: not in raids unless they're ticked")
    Favours(); ns.SetAuto("test", true); Rez("Bob"); AcceptRez(); RunTimers()
    check(#sent == 0 and LastPrinted():find("only you see this)|r To Bob: ", 1, true), "favours: test mode shows it to you only")

    Favours(); C_SummonInfo = nil
    check(pcall(FireEvent, "CONFIRM_SUMMON") and pcall(FireEvent, "CANCEL_SUMMON") and #timers == 0, "favours: a client with no summon API causes no error")
end

-- /corp thanks, preview and the options page.
Load()
Corp("thanks on")
check(ns.GetAuto("thanks") and LastPrinted():find("only you see them", 1, true), "/corp thanks on says Just me whispers nobody")
Corp("auto off"); Corp("thanks on")
check(LastPrinted():find("/corp auto on", 1, true), "/corp thanks on says automatic posting is off")
Corp("thanks off")
check(not ns.GetAuto("thanks") and LastPrinted():find("are off"), "/corp thanks off")
Corp("thanks maybe")
check(LastPrinted():find("use /corp thanks on"), "/corp thanks with another word explains itself")
local strayBuff = false
for _ = 1, 300 do if (ns.PreviewPersona("gavin") or ""):find("{", 1, true) then strayBuff = true end end
check(not strayBuff, "Preview fills in a buff name")

Load({ settings = true })
local thanksBox = WithText("CheckButton", "^Whisper a thank%-you to strangers")[1]
check(thanksBox and not thanksBox._checked, "options: thanks starts unticked")
thanksBox:Click()
check(ns.GetAuto("thanks") == true, "options: ticking it turns thanks on")
WithText("Button", "^Defaults$")[1]:Click()
check(not ns.GetAuto("thanks") and not thanksBox._checked, "options: Defaults turns thanks off again")
local giftsBox = WithText("CheckButton", "^Whisper a thank%-you to anyone who trades")[1]
check(giftsBox and not giftsBox._checked, "options: gifts starts unticked")
giftsBox:Click()
check(ns.GetAuto("gifts") == true and ns.GetAuto("thanks") == false, "options: ticking it turns gifts on, not buff thanks")
local favoursBox = WithText("CheckButton", "^Whisper a thank%-you for resurrections")[1]
check(favoursBox and not favoursBox._checked, "options: favours starts unticked")
favoursBox:Click()
check(ns.GetAuto("favours") == true and ns.GetAuto("gifts") == true, "options: ticking it turns favours on")
ns.ResetAuto()
check(not ns.GetAuto("gifts") and not ns.GetAuto("favours"), "options: Defaults turns both off again")
local notesBox = Box("^Tell me why")
check(notesBox and notesBox._checked, "options: held-back notes start ticked")
notesBox:Click()
check(ns.GetAuto("notes") == false and not notesBox._checked, "options: unticking hides held-back notes")

-- Whispers can have a persona of their own, whatever's ticked for group chat.
local function From(line, id, key)
    for _, known in ipairs(ns.personas[id][key]) do
        if known == line then return true end
    end
    return false
end
Load({ settings = true })
local picker
for _, f in ipairs(frames) do if f._template == "WowStyle1DropdownTemplate" then picker = f end end
check(picker and picker._text == "Same as group chat", "options: whispers start the same as group chat")
check(From(ns.PickMessage("thanks"), "influencer", "thanks"), "whispers: follow the ticks to begin with")
local choices = {}
local function Menu()
    return {
        CreateRadio = function(_, text, isSelected, setSelected, data)
            choices[text] = { isSelected = isSelected, click = function() setSelected(data) end, data = data }
        end,
        CreateButton = function() return Menu() end,
    }
end
picker._menu(picker, Menu())
local offered = 0
for _ in pairs(choices) do offered = offered + 1 end
check(offered == #ns.personaOrder + 1, "options: the menu offers every persona, plus following the ticks")
choices["Gordon Ramsay"].click()
check(picker._text == "Gordon Ramsay" and choices["Gordon Ramsay"].isSelected("ramsay"), "options: shows the chosen persona")
for _, key in ipairs({ "thanks", "gifts", "healthstones", "favours" }) do
    local all = true
    for _ = 1, 40 do all = all and From(ns.PickMessage(key), "ramsay", key) end
    check(all, "whispers: " .. key .. " come from the chosen persona")
end
check(From(ns.PickMessage("celebrations"), "influencer", "celebrations"), "whispers: group lines still follow the ticks")
ns.SetAuto("whisperAs", "somebody who was removed")
check(From(ns.PickMessage("thanks"), "influencer", "thanks"), "whispers: an unknown persona falls back to the ticks")
ns.SetAuto("whisperAs", "ramsay")
ns.ResetAuto()
check(picker._text == "Same as group chat" and From(ns.PickMessage("thanks"), "influencer", "thanks"), "options: Defaults follows the ticks again")

---------------------------------------------------------------------------
-- Location-aware lines and {boss}/{zone} placeholders
---------------------------------------------------------------------------

-- Dungeon encounter fills both {boss} and {zone}, and never leaks literal placeholders.
Load({ instance = "party", zone = "The Deadmines" })
Corp("off influencer"); Corp("on president")
local sawBoss, sawZone, leaked = false, false, false
for _ = 1, 200 do
    ns.Post("celebrations", false, "PARTY", { boss = "Edwin VanCleef" })
    local msg = sent[#sent].msg
    if msg:find("Edwin VanCleef", 1, true) then sawBoss = true end
    if msg:find("The Deadmines", 1, true) then sawZone = true end
    if msg:find("{boss}", 1, true) or msg:find("{zone}", 1, true) then leaked = true end
end
check(sawBoss and sawZone, "places: dungeon celebration fills {boss} and {zone}")
check(not leaked, "places: no literal {boss} or {zone} ever sent")

-- Manual /corpwin in a dungeon without a boss name skips {boss} lines cleanly.
Load({ instance = "party", zone = "The Deadmines" })
Corp("off influencer"); Corp("on president")
leaked = false
for _ = 1, 100 do
    SlashCmdList.CORPCELEBRATE_WIN("")
    local msg = sent[#sent].msg
    if msg:find("{boss}", 1, true) or msg:find("{zone}", 1, true) then leaked = true end
end
check(not leaked, "places: manual /corpwin skips {boss} lines without leaking")

-- Raid lines appear in raids and never in dungeons; PvP lines appear in PvP and never in dungeons.
Load({ instance = "raid", zone = "Molten Core" })
Corp("off influencer"); Corp("on president")
local sawRaid, sawPvp = false, false
for _ = 1, 200 do
    ns.Post("celebrations", false, "RAID", { boss = "Ragnaros" })
    local msg = sent[#sent].msg
    if msg:find("An entire raid, all winners", 1, true) then sawRaid = true end
    if msg:find("Landslide victory", 1, true) then sawPvp = true end
end
check(sawRaid, "places: raid-specific celebration appears in raids")
check(not sawPvp, "places: pvp-specific celebration does not appear in raids")

Load({ instance = "pvp", zone = "Warsong Gulch", faction = "Alliance" })
Corp("off influencer"); Corp("on president")
sawRaid, sawPvp = false, false
for _ = 1, 200 do
    ns.Post("celebrations", false, "INSTANCE_CHAT")
    local msg = sent[#sent].msg
    if msg:find("An entire raid, all winners", 1, true) then sawRaid = true end
    if msg:find("Landslide victory in Warsong Gulch! We crushed the Horde!", 1, true) then sawPvp = true end
end
check(sawPvp, "places: pvp-specific celebration fills {zone} and {enemy} for Alliance")
check(not sawRaid, "places: raid-specific celebration does not appear in battlegrounds")

-- Horde players get "the Alliance" for {enemy}; neutral skips {enemy} lines cleanly.
Load({ instance = "pvp", zone = "Arathi Basin", faction = "Horde" })
Corp("off influencer"); Corp("on president")
local sawAllianceEnemy = false
for _ = 1, 200 do
    ns.Post("celebrations", false, "INSTANCE_CHAT")
    if sent[#sent].msg:find("We crushed the Alliance!", 1, true) then sawAllianceEnemy = true end
end
check(sawAllianceEnemy, "places: Horde gets 'the Alliance' for {enemy}")

Load({ instance = "pvp", zone = "Arathi Basin", faction = "Neutral" })
Corp("off influencer"); Corp("on president")
leaked = false
for _ = 1, 100 do
    ns.Post("celebrations", false, "INSTANCE_CHAT")
    if sent[#sent].msg:find("{enemy}", 1, true) then leaked = true end
end
check(not leaked, "places: neutral faction skips {enemy} lines without leaking")

-- {item} on loot rolls: filled when provided, skipped on manual /corploot.
Load({ instance = "party", zone = "The Deadmines" })
Corp("off influencer"); Corp("on president")
local sawItem = false
leaked = false
for _ = 1, 150 do
    ns.Post("loot", false, "PARTY", { item = "Cruel Barb" })
    local msg = sent[#sent].msg
    if msg:find("Cruel Barb", 1, true) then sawItem = true end
    if msg:find("{item}", 1, true) then leaked = true end
end
check(sawItem and not leaked, "context: loot fills {item} cleanly")

Load({ instance = "party", zone = "The Deadmines" })
Corp("off influencer"); Corp("on president")
leaked = false
for _ = 1, 100 do
    SlashCmdList.CORPCELEBRATE_LOOT("")
    if sent[#sent].msg:find("{item}", 1, true) then leaked = true end
end
check(not leaked, "context: manual /corploot skips {item} lines without leaking")

-- Late-night lines appear at 2am and NOT at 2pm.
Load({ instance = "party", hour = 2 })
Corp("off influencer"); Corp("on ramsay")
local sawLate = false
for _ = 1, 200 do
    SlashCmdList.CORPCELEBRATE_WIPE("")
    if sent[#sent].msg:find("PAST MIDNIGHT", 1, true) then sawLate = true end
end
check(sawLate, "lateNight: late-night wipe line appears at 2am")

Load({ instance = "party", hour = 14 })
Corp("off influencer"); Corp("on ramsay")
sawLate = false
for _ = 1, 200 do
    SlashCmdList.CORPCELEBRATE_WIPE("")
    if sent[#sent].msg:find("PAST MIDNIGHT", 1, true) then sawLate = true end
end
check(not sawLate, "lateNight: late-night wipe line does not appear at 2pm")

-- {class} on dings: filled when class is known, skipped cleanly when unknown.
Load()
Corp("off influencer"); Corp("on president")
local sawClass = false
leaked = false
for _ = 1, 150 do
    ns.PostDing("Thrall", 60, false, "PARTY", "Shaman")
    local msg = sent[#sent].msg
    if msg:find("Shaman", 1, true) then sawClass = true end
    if msg:find("{class}", 1, true) then leaked = true end
end
check(sawClass and not leaked, "context: PostDing fills {class} cleanly")

Load()
Corp("off influencer"); Corp("on president")
leaked = false
for _ = 1, 100 do
    ns.PostDing("Thrall", 60, false, "PARTY")
    if sent[#sent].msg:find("{class}", 1, true) then leaked = true end
end
check(not leaked, "context: PostDing without class skips {class} lines without leaking")

-- ENCOUNTER_END passes the boss name through automation into the posted line.
Load({ instance = "party", zone = "Shadowfang Keep", home = true })
Corp("auto on"); Corp("auto group"); Corp("off influencer"); Corp("on captain")
ns.SetAuto("odds", "win", 1)
-- Force captain's dungeon line by replacing base celebrations temporarily in this test.
local origCel = ns.personas.captain.celebrations
ns.personas.captain.celebrations = {}
ns.InvalidatePools()
for _, f in ipairs(frames) do
    if f._events.ENCOUNTER_END and f._scripts.OnEvent then
        f._scripts.OnEvent(f, "ENCOUNTER_END", 1, "Archmage Arugal", 1, 5, 1)
    end
end
RunTimers()
ns.personas.captain.celebrations = origCel
check(#sent == 1 and sent[1].msg:find("Archmage Arugal", 1, true) and sent[1].msg:find("Shadowfang Keep", 1, true),
    "automation: ENCOUNTER_END fills {boss} and {zone} automatically")

---------------------------------------------------------------------------
-- Out-of-Office AFK, Per-character personas, Bindings, Compartment, Health watch
---------------------------------------------------------------------------

-- /corpafk sets <AFK> Out-of-Office auto-reply when not already AFK.
do
    Load({ home = true })
    local isAfk = false
    UnitIsAFK = function() return isAfk end
    Run(CMDS.afk)
    check(#sent == 2 and sent[1].chan == "PARTY" and sent[2].chan == "AFK" and sent[1].msg == sent[2].msg,
        "/corpafk: posts to group and sets matching <AFK> Out-of-Office auto-reply")
    isAfk = true
    Run(CMDS.afk)
    check(#sent == 3 and sent[3].chan == "PARTY", "/corpafk: when already AFK, posts without toggling AFK off")
    isAfk = "SECRET"; world.secret = "SECRET"
    Run(CMDS.afk)
    check(#sent == 4 and sent[4].chan == "PARTY", "/corpafk: skips <AFK> when UnitIsAFK is secret")
    UnitIsAFK = nil

    -- Never set <AFK> inside a battleground or arena (WoW kicks AFK players with Deserter).
    for _, instType in ipairs({ "pvp", "arena" }) do
        Load({ inst = true, instance = instType })
        UnitIsAFK = function() return false end
        Run(CMDS.afk)
        check(#sent == 1 and sent[1].chan == "INSTANCE_CHAT",
            "/corpafk: in " .. instType .. ", posts line only and never flags <AFK>")
        UnitIsAFK = nil
    end
end

-- Per-character persona profiles.
do
    Load({ settings = true })
    Corp("on michael")
    check(not ns.IsPerCharacterPersonas(), "per-char: starts shared across characters")
    local perCharBox = WithText("CheckButton", "^Separate for this character$")[1]
    check(perCharBox and not perCharBox._checked, "per-char: options checkbox starts unticked")
    perCharBox:Click()
    check(ns.IsPerCharacterPersonas() and perCharBox._checked, "per-char: ticking enables per-character personas")
    check(ns.IsPersonaEnabled("michael") and ns.IsPersonaEnabled("influencer"), "per-char: snapshots account-wide choices")
    check(#WithText("FontString", "%(this character%)") == 1, "per-char: summary notes (this character)")
    Corp("off influencer"); Corp("on ramsay")
    check(ns.IsPersonaEnabled("ramsay") and not ns.IsPersonaEnabled("influencer"), "per-char: character overrides apply")
    check(CorpCelebrateDB.enabled.ramsay == nil and CorpCelebrateDB.enabled.michael == true, "per-char: account-wide untouched")

    -- Switching to an alt uses account-wide choices.
    local savedDB = CorpCelebrateDB
    Load({ db = savedDB, settings = true })
    world.unitNames.player = "Alt"
    ns.InvalidatePools()
    check(not ns.IsPerCharacterPersonas(), "per-char: alt starts on shared personas")
    check(ns.IsPersonaEnabled("influencer") and ns.IsPersonaEnabled("michael") and not ns.IsPersonaEnabled("ramsay"),
        "per-char: alt sees account-wide choices, not main's")

    -- Switching back to main keeps main's choices; /corp reset only resets main; /corp char off reverts.
    Load({ db = savedDB, settings = true })
    world.unitNames.player = "Me"
    ns.InvalidatePools()
    check(ns.IsPerCharacterPersonas() and ns.IsPersonaEnabled("ramsay") and not ns.IsPersonaEnabled("influencer"),
        "per-char: main keeps its own choices across reload")
    Corp("reset")
    check(ns.IsPerCharacterPersonas() and ns.IsPersonaEnabled("influencer") and not ns.IsPersonaEnabled("ramsay"),
        "per-char: /corp reset resets only this character")
    check(CorpCelebrateDB.enabled.michael == true, "per-char: /corp reset leaves account-wide intact")
    Corp("on gavin")
    Corp("char off")
    check(not ns.IsPerCharacterPersonas() and ns.IsPersonaEnabled("michael") and not ns.IsPersonaEnabled("gavin"),
        "per-char: /corp char off returns to account-wide")
    check(CorpCelebrateDB.perCharacter == nil, "per-char: cleans up empty perCharacter flag table")
    Corp("char on")
    check(ns.IsPerCharacterPersonas() and ns.IsPersonaEnabled("gavin") and not ns.IsPersonaEnabled("michael"),
        "per-char: /corp char on restores this character's previously saved picks")
    check(LastPrinted():find("separately for this character", 1, true), "/corp char on prints status")
    Corp("char bogus")
    check(LastPrinted():find("use /corp char on", 1, true), "/corp char invalid arg prints usage")
end

-- Minimap Addon Compartment button and tooltip.
do
    Load({ settings = true })
    local tipLines, tipShown = {}, false
    GameTooltip = {
        SetOwner = function() tipLines = {}; tipShown = false end,
        AddLine = function(_, text) tipLines[#tipLines + 1] = text end,
        Show = function() tipShown = true end,
        Hide = function() tipShown = false end,
    }
    CorpCelebrate_OnAddonCompartmentEnter(ADDON_NAME, {})
    local joined = table.concat(tipLines, "\n")
    check(tipShown and joined:find("CorpCelebrate", 1, true) and joined:find("Just me", 1, true),
        "compartment: hover shows tooltip with current mode")
    CorpCelebrate_OnAddonCompartmentLeave()
    check(not tipShown, "compartment: leave hides tooltip")

    CorpCelebrate_OnAddonCompartmentClick(ADDON_NAME, "LeftButton")
    check(settingsState.opened == 7, "compartment: left-click opens options")
    CorpCelebrate_OnAddonCompartmentClick(ADDON_NAME, "RightButton")
    check(ns.GetMode() == "group", "compartment: right-click cycles test -> group")
    CorpCelebrate_OnAddonCompartmentClick(ADDON_NAME, "RightButton")
    check(ns.GetMode() == "off", "compartment: right-click cycles group -> off")
    CorpCelebrate_OnAddonCompartmentClick(ADDON_NAME, "RightButton")
    check(ns.GetMode() == "test", "compartment: right-click cycles off -> test")
    local printedBefore = #printed
    CorpCelebrate_OnAddonCompartmentClick(ADDON_NAME, "MiddleButton")
    check(#printed == printedBefore + 1 and #sent == 0, "compartment: middle-click previews locally without chatting")
    GameTooltip = nil
end

-- Keybindings (Bindings.xml + globals + CorpCelebrate_RunCommand).
do
    Load({ home = true })
    check(BINDING_HEADER_CORPCELEBRATE == "CorpCelebrate", "bindings: header defined")
    local xml = assert(io.open(ROOT .. "/Bindings.xml", "r")):read("*a")
    for _, name in ipairs({ "WIN", "WIPE", "LOOT", "PULL", "AFK", "FIRE", "DING", "WELCOME" }) do
        local label = _G["BINDING_NAME_CORPCELEBRATE_" .. name]
        check(type(label) == "string" and label:find("^CorpCelebrate: ") ~= nil, "bindings: prefixed label for " .. name)
        check(xml:find("CORPCELEBRATE_" .. name, 1, true) ~= nil, "Bindings.xml declares " .. name)
    end
    CorpCelebrate_RunCommand("win")
    CorpCelebrate_RunCommand("fire")
    check(#sent == 2 and sent[1].chan == "PARTY" and sent[2].chan == "SAY", "bindings: CorpCelebrate_RunCommand dispatches commands")
end

-- Dynamic UNIT_HEALTH registration optimization.
do
    local function HealthRegistered()
        for _, f in ipairs(frames) do
            if f._events.UNIT_HEALTH then return true end
        end
        return false
    end

    -- Solo outdoors: never watches UNIT_HEALTH.
    Load({ home = false, instance = false })
    check(not HealthRegistered(), "health watch: unregistered when solo")

    -- Group in dungeon with automation on: watches UNIT_HEALTH, drops it during boss encounters.
    AutoParty()
    check(HealthRegistered(), "health watch: registered in dungeon group")
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5)
    check(not HealthRegistered(), "health watch: unregistered during boss encounter")
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
    check(HealthRegistered(), "health watch: re-registered after boss encounter")

    -- Unticking wipe, turning automation off, or entering unticked place unregisters UNIT_HEALTH.
    ns.SetAuto("triggers", "wipe", false)
    check(not HealthRegistered(), "health watch: unregistered when wipe trigger unticked")
    ns.SetAuto("triggers", "wipe", true)
    check(HealthRegistered(), "health watch: re-registered when wipe trigger ticked")
    Corp("auto off")
    check(not HealthRegistered(), "health watch: unregistered when automation off")

    -- Raid unticked by default: unregistered in raid.
    Load({ home = true, raid = true, instance = "raid" })
    check(not HealthRegistered(), "health watch: unregistered in raid by default")

    -- Missed ENCOUNTER_END recovery: combat end, loot roll, and dying mid-fight.
    AutoParty({ encounterAPI = true })
    world.encounter = true
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5)
    check(not HealthRegistered(), "missed encounter end: unregistered during fight")
    world.encounter = false -- game never sent ENCOUNTER_END
    FireEvent("PLAYER_REGEN_ENABLED")
    check(HealthRegistered(), "missed encounter end: PLAYER_REGEN_ENABLED re-enables UNIT_HEALTH")

    -- Boss loot arriving after IsEncounterInProgress flips false but before ENCOUNTER_END: no double post.
    AutoParty({ encounterAPI = true })
    world.encounter = true
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5)
    world.encounter = false -- fight ended in game state just before ENCOUNTER_END arrives
    world.lootQuality[41] = 3
    FireEvent("START_LOOT_ROLL", 41, 60)
    FireEvent("ENCOUNTER_END", 1, "Boss", 1, 5, 1)
    RunTimers()
    check(#sent == 1 and InPool(sent[1].msg, "celebrations") and HealthRegistered(),
        "boss loot before ENCOUNTER_END: skipped so only the boss kill posts")

    -- Missed ENCOUNTER_END (e.g. boss reset): after the brief grace window, later trash loot posts again.
    AutoParty({ encounterAPI = true })
    world.encounter = true
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5)
    world.encounter = false
    FireEvent("PLAYER_REGEN_ENABLED")
    world.lootQuality[42] = 3
    FireEvent("START_LOOT_ROLL", 42, 60); RunTimers()
    check(#sent == 0, "missed encounter end: loot inside grace window still treated as boss loot")
    now = now + 15
    world.lootQuality[43] = 3
    FireEvent("START_LOOT_ROLL", 43, 60); RunTimers()
    check(#sent == 1 and InPool(sent[1].msg, "loot"), "missed encounter end: trash loot after grace window posts")

    AutoParty({ encounterAPI = true })
    world.encounter = true
    FireEvent("ENCOUNTER_START", 1, "Boss", 1, 5)
    world.dead.player = true
    FireEvent("PLAYER_DEAD")
    check(HealthRegistered(), "missed encounter end: dying mid-fight re-enables UNIT_HEALTH")
    world.encounter = false -- boss resets without ENCOUNTER_END while player is dead, then rest of group wipes
    for _, u in ipairs({ "party1", "party2", "party3", "party4" }) do world.dead[u] = true end
    FireEvent("UNIT_HEALTH", "party4"); RunTimers()
    check(#sent == 1, "missed encounter end: group wipe after player died still detected")
end

-- Arena lines leave out {enemy} (opponents can be the same faction), while battlegrounds include it.
do
    Load({ instance = "arena", zone = "Nagrand Arena", faction = "Alliance" })
    Corp("off influencer"); Corp("on president")
    local sawEnemy, sawArenaZone, leakedEnemy = false, false, false
    for _ = 1, 200 do
        ns.Post("celebrations", false, "INSTANCE_CHAT")
        local msg = sent[#sent].msg
        if msg:find("the Horde", 1, true) or msg:find("the Alliance", 1, true) then sawEnemy = true end
        if msg:find("Nagrand Arena", 1, true) then sawArenaZone = true end
        if msg:find("{enemy}", 1, true) then leakedEnemy = true end
    end
    check(not sawEnemy and not leakedEnemy and sawArenaZone,
        "arena: omits opposing faction ({enemy}) while still using {zone}-only lines")
end

-- Pending boss wipe keeps its boss name even if the last survivor dies before the line posts.
do
    AutoParty({ zone = "Shadowfang Keep" })
    Corp("off influencer"); Corp("on captain")
    local origWipes = ns.personas.captain.wipes
    ns.personas.captain.wipes = {}
    ns.InvalidatePools()
    world.dead.player, world.dead.party1, world.dead.party2, world.dead.party3 = true, true, true, true
    world.dead.party4 = nil -- one survivor when ENCOUNTER_END fires
    FireEvent("ENCOUNTER_START", 1, "Archmage Arugal", 1, 5)
    FireEvent("ENCOUNTER_END", 1, "Archmage Arugal", 1, 5, 0)
    -- Last survivor dies before Answer() runs: must NOT erase Archmage Arugal.
    world.dead.party4 = true
    FireEvent("UNIT_HEALTH", "party4")
    RunTimers()
    ns.personas.captain.wipes = origWipes
    check(#sent == 1 and sent[1].msg:find("Archmage Arugal", 1, true),
        "boss wipe: subsequent AllGroupDead() does not erase pending boss name")

    -- Fallback boss name from ENCOUNTER_START when ENCOUNTER_END omits it.
    AutoParty({ zone = "Shadowfang Keep" })
    Corp("off influencer"); Corp("on captain")
    local origCel = ns.personas.captain.celebrations
    ns.personas.captain.celebrations = {}
    ns.InvalidatePools()
    FireEvent("ENCOUNTER_START", 1, "Baron Silverlaine", 1, 5)
    FireEvent("ENCOUNTER_END", 1, "", 1, 5, 1)
    RunTimers()
    ns.personas.captain.celebrations = origCel
    check(#sent == 1 and sent[1].msg:find("Baron Silverlaine", 1, true),
        "boss kill: falls back to ENCOUNTER_START boss name when ENCOUNTER_END omits it")
end

-- Manual /corpding passes target's {class} cleanly (mixes in occasionally, never leaks).
do
    Load({ home = true })
    Corp("off influencer"); Corp("on president")
    world.guids.target = "BOB"
    world.unitNames.target = "Bob"
    world.levels.target = 60
    world.classes.target = "Mage"
    world.targetInGroup = true
    local sawMage, sawNoMage, leakedClass = false, false, false
    for _ = 1, 150 do
        Run("CORPCELEBRATE_DING")
        local msg = sent[#sent].msg
        if msg:find("Mage", 1, true) then sawMage = true else sawNoMage = true end
        if msg:find("{class}", 1, true) then leakedClass = true end
    end
    check(sawMage and sawNoMage and not leakedClass, "/corpding: mixes in {class} lines without leaking")
end

-- Preview includes places, context, and lateNight lines and fills loot with Cruel Barb.
do
    Load()
    local sawBoss, sawZone, sawLootItem, sawClass, leakedAny = false, false, false, false, false
    for _ = 1, 800 do
        local text = ns.PreviewPersona("president") or ""
        if text:find("Hogger", 1, true) then sawBoss = true end
        if text:find("The Deadmines", 1, true) then sawZone = true end
        if text:find("Cruel Barb", 1, true) then sawLootItem = true end
        if text:find("Paladin", 1, true) then sawClass = true end
        if text:find("{", 1, true) then leakedAny = true end
    end
    check(sawBoss and sawZone and sawLootItem and sawClass and not leakedAny,
        "preview: includes places/context lines and fills all sample placeholders cleanly")
end

-- Stale triggerContext is cleared when a rival wins the claim.
do
    AutoParty()
    Corp("off influencer"); Corp("on president")
    FireEvent("ENCOUNTER_END", 1, "Edwin VanCleef", 1, 5, 1); WaitOutLoot()
    RunNextTimer() -- we claim
    FireEvent("CHAT_MSG_ADDON", "CorpCeleb", "CLAIM:win:1", "PARTY", "Aaron-RealmA") -- rival wins
    RunTimers()
    check(#sent == 0, "stale context: rival won first kill")
    now = now + 60
    -- Next win has no boss name; old boss name must not leak into it.
    local leakedOldBoss = false
    for _ = 1, 40 do
        FireEvent("ENCOUNTER_END", 2, "", 1, 5, 1)
        RunTimers()
        if sent[#sent] and sent[#sent].msg:find("Edwin VanCleef", 1, true) then leakedOldBoss = true end
        now = now + 60
    end
    check(not leakedOldBoss, "stale context: old boss name cleared after losing claim")
end

-- Context/location lines surface ~30% of the time when fresh, even on large personas like Influencer.
do
    local specialHits, trials = 0, 250
    for _ = 1, trials do
        Load({ instance = "party", zone = "The Deadmines" })
        local line = ns.PickMessage("celebrations", "dungeon", { boss = "Edwin VanCleef", zone = "The Deadmines" }, false)
        if line and (line:find("{boss}", 1, true) or line:find("{zone}", 1, true)) then
            specialHits = specialHits + 1
        end
    end
    check(specialHits >= 45 and specialHits <= 110,
        "special weighting: Influencer dungeon boss line shows ~30% on fresh pool (got " .. specialHits .. "/" .. trials .. ")")
end

print(string.format("%d/%d checks passed", checks - failures, checks))
os.exit(failures == 0 and 0 or 1)
