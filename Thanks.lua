-- CorpCelebrate thank-yous: whisper a line to someone who buffs you. Off until the player ticks it.
--
-- It follows "Automatic posting" like everything else: nothing when that's off,
-- and only your own chat window in test mode.
--
-- What counts: a helpful buff of two minutes or more, just cast on you by another
-- player outside your group; topping up one you already have counts too. One whisper
-- per person every half hour, naming every buff they'd given you by the time it goes
-- out. Nothing goes out while you're fighting; it waits a minute for the fight to end.
--
-- In fights the game hides buff details from add-ons ("secret" values). Anything
-- we can't read is skipped, so those buffs go unthanked.

local _, ns = ...

local MIN_DURATION = 120                 -- seconds; leaves out heals over time and shields
local JUST_CAST = 5                      -- older than this is a buff we already had (login, new zone)
local PER_PERSON = 30 * 60               -- seconds between whispers to the same person
local DELAY_MIN, DELAY_SPREAD = 3, 3     -- wait before whispering, so it isn't instant
local SPACING = 4                        -- seconds between whispers when several people buff you
local FIGHT_CHECK, FIGHT_WAIT = 5, 60    -- mid-fight: look again this often, give up after this long

local pending = {}     -- [guid] = names of their buffs, while a whisper to them is waiting
local testThanked = {} -- test mode keeps its own record, so trying it out doesn't use up real thanks
local nextFree = 0     -- when the next whisper may go

local function Readable(value)
    if issecretvalue and issecretvalue(value) then return false end
    if canaccessvalue and not canaccessvalue(value) then return false end
    return true
end

-- Calls a game function and returns its results only if they can all be read.
local function Ask(fn, ...)
    if not fn then return nil end
    local ok, a, b = pcall(fn, ...)
    if ok and Readable(a) and Readable(b) then return a, b end
end

local function Clock() return time and time() or GetTime() end -- wall clock: survives /reload

-- Who we've thanked and when. Saved, so a /reload doesn't thank someone twice.
local function Thanked()
    if ns.GetAuto("test") then return testThanked end
    local db = ns.GetDB()
    if type(db.thanked) ~= "table" then db.thanked = {} end
    return db.thanked
end

local function ThankedRecently(guid)
    local thanked, now = Thanked(), Clock()
    for id, at in pairs(thanked) do
        if now - at >= PER_PERSON then thanked[id] = nil end
    end
    return thanked[guid] ~= nil
end

local function Active()
    if not (ns.GetAuto("enabled") and ns.GetAuto("thanks")) then return false end
    local place = ns.CurrentPlace()
    return place == "world" or ns.GetAuto("places", place) -- strangers are mostly met outdoors
end

local function CasterGUID(aura)
    if C_UnitAuras and C_UnitAuras.GetAuraCasterGUID then
        return (Ask(C_UnitAuras.GetAuraCasterGUID, "player", aura.auraInstanceID))
    end
    -- Older clients only name casters they have a unit for: your target, your group...
    if Readable(aura.sourceUnit) and aura.sourceUnit then return (Ask(UnitGUID, aura.sourceUnit)) end
end

local function NameFor(guid)
    local name, realm = Ask(UnitNameFromGUID, guid)
    if not name and GetPlayerInfoByGUID then
        local ok, _, _, _, _, _, n, r = pcall(GetPlayerInfoByGUID, guid)
        if ok and Readable(n) and Readable(r) then name, realm = n, r end
    end
    if type(name) ~= "string" or name == "" then return nil end
    if type(realm) == "string" and realm ~= "" then return name .. "-" .. realm end
    return name
end

local function InMyGroup(guid)
    local n = GetNumGroupMembers and GetNumGroupMembers() or 0
    local prefix = IsInRaid and IsInRaid() and "raid" or "party"
    for i = 1, n do
        if Ask(UnitGUID, prefix .. i) == guid then return true end
    end
    return false
end

-- "Arcane Intellect", "Arcane Intellect and Dampen Magic", "A, B and C"
local function JoinNames(names, count)
    if count == 0 then return "that buff" end -- the game hid its name
    if count == 1 then return names[1] end
    return table.concat(names, ", ", 1, count - 1) .. " and " .. names[count]
end

local function SendThanks(guid, name, giveUp)
    if InCombatLockdown and InCombatLockdown() and GetTime() < giveUp then
        C_Timer.After(FIGHT_CHECK, function() SendThanks(guid, name, giveUp) end)
        return
    end
    local buffs = pending[guid]
    pending[guid] = nil
    if InCombatLockdown and InCombatLockdown() then return end
    if not Active() then return end -- switched off, or moved somewhere it's unticked, while waiting
    local line = ns.PickMessage("thanks")
    if not line then return end
    local count = #buffs
    local filled = ns.FillBuff(line, JoinNames(buffs, count))
    while #filled > 255 and count > 1 do -- too long for one message: name fewer
        count = count - 1
        filled = ns.FillBuff(line, JoinNames(buffs, count))
    end
    line = filled
    if ns.GetAuto("test") then
        ns.Print("|cff999999(test, only you see this)|r To " .. name .. ": " .. line)
    elseif not ns.Whisper(line, name) then
        return
    end
    Thanked()[guid] = Clock()
end

local function AddName(names, buff)
    if not buff then return end
    for _, known in ipairs(names) do
        if known == buff then return end
    end
    names[#names + 1] = buff
end

local function Consider(aura)
    if not Readable(aura) or type(aura) ~= "table" then return end
    local duration, expires = aura.duration, aura.expirationTime
    if not (Readable(aura.isHelpful) and Readable(aura.auraInstanceID) and Readable(duration) and Readable(expires)) then return end
    if not aura.isHelpful or not duration or not expires or duration < MIN_DURATION then return end
    if GetTime() - (expires - duration) > JUST_CAST then return end

    local guid = CasterGUID(aura)
    if type(guid) ~= "string" or not guid:find("^Player%-") or guid == Ask(UnitGUID, "player") then return end
    local buff = Readable(aura.name) and aura.name or nil
    if pending[guid] then AddName(pending[guid], buff) return end -- covered by the whisper on its way
    if ThankedRecently(guid) then return end
    if InMyGroup(guid) then return end
    local name = NameFor(guid)
    if not name then return end

    pending[guid] = {}
    AddName(pending[guid], buff)
    local at = math.max(GetTime() + DELAY_MIN + math.random() * DELAY_SPREAD, nextFree)
    nextFree = at + SPACING
    C_Timer.After(at - GetTime(), function() SendThanks(guid, name, at + FIGHT_WAIT) end)
end

if CreateFrame and C_Timer and C_Timer.After then
    local frame = CreateFrame("Frame")
    pcall(frame.RegisterUnitEvent, frame, "UNIT_AURA", "player")
    frame:SetScript("OnEvent", function(_, _, unit, info)
        if not Active() then return end
        if not (Readable(unit) and unit == "player" and Readable(info) and info) then return end
        local added, updated = info.addedAuras, info.updatedAuraInstanceIDs
        if Readable(added) and type(added) == "table" then
            for _, aura in ipairs(added) do Consider(aura) end
        end
        -- Topped-up buffs arrive as updates. Consider skips updates that didn't restart the buff's clock.
        local lookUp = C_UnitAuras and C_UnitAuras.GetAuraDataByAuraInstanceID
        if lookUp and Readable(updated) and type(updated) == "table" then
            for _, id in ipairs(updated) do
                if Readable(id) then Consider((Ask(lookUp, "player", id))) end
            end
        end
    end)
end
