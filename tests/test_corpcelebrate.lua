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
}
local KEY_FOR = {
    win = "celebrations",
    wipe = "wipes",
    loot = "loot",
    pull = "pulls",
    afk = "afk",
}
local MIN_LINES = { celebrations = 8, wipes = 8, loot = 8, pulls = 5, afk = 5 }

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

local function NewFrame(kind)
    local f = { _kind = kind, _scripts = {}, _events = {}, _checked = false }
    setmetatable(f, { __index = function() return function() end end })
    f.SetScript = function(self, name, fn) self._scripts[name] = fn end
    f.RegisterEvent = function(self, e) self._events[e] = true end
    f.UnregisterEvent = function(self, e) self._events[e] = nil end
    f.SetText = function(self, t) self._text = t end
    f.SetChecked = function(self, v) self._checked = v and true or false end
    f.GetChecked = function(self) return self._checked end
    f.CreateFontString = function() return NewFrame("FontString") end
    -- Like WoW, a check button flips its state before OnClick runs.
    f.Click = function(self)
        if self._kind == "CheckButton" then self._checked = not self._checked end
        if self._scripts.OnClick then self._scripts.OnClick(self) end
    end
    frames[#frames + 1] = f
    return f
end

local function FramesOfKind(kind)
    local out = {}
    for _, f in ipairs(frames) do if f._kind == kind then out[#out + 1] = f end end
    return out
end

-- opts: api = "modern"|"legacy", raid/home/inst = group state, cChatInfo,
-- sendErrors, settings (provide the Settings API), db (saved variables).
local function Load(opts)
    opts = opts or {}
    sent, printed, frames, ns = {}, {}, {}, {}
    settingsState = {}

    SlashCmdList = {}
    IsInRaid, IsInGroup, GetNumRaidMembers, GetNumPartyMembers = nil, nil, nil, nil
    LE_PARTY_CATEGORY_HOME, LE_PARTY_CATEGORY_INSTANCE = nil, nil
    C_ChatInfo, SendChatMessage, Settings = nil, nil, nil
    CorpCelebrateDB = opts.db

    local sender = function(msg, chan)
        if opts.sendErrors then error("protected") end
        sent[#sent + 1] = { msg = msg, chan = chan }
    end
    if opts.cChatInfo then C_ChatInfo = { SendChatMessage = sender } else SendChatMessage = sender end
    DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) printed[#printed + 1] = m end }
    CreateFrame = function(kind) return NewFrame(kind) end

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
local function Corp(input) Run("CORPCELEBRATE", input) end

local function LineSet(...)
    local set, count = {}, 0
    for _, id in ipairs({ ... }) do
        for _, key in ipairs({ "celebrations", "wipes", "loot", "pulls", "afk" }) do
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
-- Persona content
---------------------------------------------------------------------------

Load()
check(#ns.personaOrder == 15, "15 personas registered (got " .. #ns.personaOrder .. ")")
check(ns.personaOrder[1] == "influencer", "default persona listed first")
local defaults = 0
for _, id in ipairs(ns.personaOrder) do
    local p = ns.personas[id]
    if p.enabledByDefault then defaults = defaults + 1 end
    check(type(p.name) == "string" and type(p.description) == "string", id .. ": has a name and description")
    local seenInPersona = {}
    for _, key in ipairs({ "celebrations", "wipes", "loot", "pulls", "afk" }) do
        local minCount = MIN_LINES[key]
        check(type(p[key]) == "table" and #p[key] >= minCount, id .. ": at least " .. minCount .. " " .. key)
        for _, line in ipairs(p[key] or {}) do
            check(type(line) == "string" and #line > 0 and #line <= 255, id .. ": line under 255 chars: " .. tostring(line))
            check(not line:find("[\128-\255]"), id .. ": plain ASCII: " .. line)
            check(not line:lower():find("pizza"), id .. ": no pizza: " .. line)
            check(not seenInPersona[line], id .. ": no duplicate lines: " .. line)
            seenInPersona[line] = true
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
    for _, cmd in pairs(CMDS) do Run(cmd) end
    check(#sent == 5, c[1] .. ": 5 messages sent (got " .. #sent .. ")")
    for _, s in ipairs(sent) do
        check(s.chan == c[3], c[1] .. ": expected " .. c[3] .. ", got " .. tostring(s.chan))
    end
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
Load({ db = { enabled = { influencer = false, gekko = true } } })
seen = Sample("loot", 2000)
check(AllFrom(seen, LineSet("gekko")), "saved settings: Gekko only after reload")

-- Persona name matching.
Load()
Corp("on Bill Lumbergh")
check(ns.IsPersonaEnabled("lumbergh"), "matches by full name with spaces")
Corp("on gek")
check(ns.IsPersonaEnabled("gekko"), "matches by a unique start of the id")
Corp("on gord")
check(LastPrinted():find("no persona matches"), "ambiguous prefix 'gord' prints a hint")
Corp("on nobody")
check(LastPrinted():find("no persona matches"), "unknown persona prints a hint")
Corp("on ")
check(LastPrinted():find("no persona matches"), "missing persona name prints a hint")
local before = #printed
Corp("preview tucker")
check(#printed == before + 1 and LastPrinted():find("Malcolm Tucker"), "preview prints a line locally")
check(#sent == 0, "preview sends nothing to chat")
Corp("list")
local listed = table.concat(printed, "\n")
check(listed:find("Gavin Belson") and listed:find("Patrick Bateman"), "/corp list shows personas")
Corp("nonsense")
check(LastPrinted():find("/corp preview"), "unknown subcommand shows help")

---------------------------------------------------------------------------
-- Options panel
---------------------------------------------------------------------------

-- Without the Settings API: /corp shows help instead of erroring.
Load()
check(pcall(Corp, ""), "/corp without Settings API does not error")
check(LastPrinted():find("/corp preview"), "/corp without Settings API shows help")

-- With the Settings API.
Load({ settings = true })
local cat = settingsState.registered
check(cat and cat.name == "CorpCelebrate", "options category registered")
check(#FramesOfKind("ScrollFrame") == 1, "options panel uses a ScrollFrame")
local boxes = FramesOfKind("CheckButton")
check(#boxes == #ns.personaOrder, "one tick box per persona (got " .. #boxes .. ")")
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

local buttons = FramesOfKind("Button")
local tickAll, defaultOnly
for _, b in ipairs(buttons) do
    if b._text == "Tick all" then tickAll = b end
    if b._text == "Default only" then defaultOnly = b end
end
check(defaultOnly ~= nil and tickAll ~= nil, "Tick all and Default only buttons exist")
defaultOnly:Click()
check(boxes[1]._checked and not boxes[2]._checked, "Default only button resets the boxes")
tickAll:Click()
check(boxes[#ns.personaOrder]._checked, "Tick all button ticks every box")

Corp("")
check(settingsState.opened == 7, "/corp opens the options panel")

print(string.format("%d/%d checks passed", checks - failures, checks))
os.exit(failures == 0 and 0 or 1)
