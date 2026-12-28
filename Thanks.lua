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
-- A second, separate tickbox thanks anyone who trades you food, water or a healthstone, and
-- gives nothing back. Group members count too. Once per person every half hour
-- (shared with the buff thank-yous), never mid-fight. Trades only: a conjured
-- table doesn't say who made it. Each trade is noted in /corp log.
--
-- A third tickbox thanks whoever resurrects or summons you, once you accept. Unlike
-- buffs these are rare, so group members count too. The same half-hour limit applies.
-- It also thanks a rogue who opens the lockbox in your "will not be traded" slot.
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

local Readable = ns.Readable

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

local function Active(setting)
    if not (ns.GetAuto("enabled") and ns.GetAuto(setting or "thanks")) then return false end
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

local HasSurnames, Address = ns.HasSurnames, ns.Address

local function NameFor(guid)
    local name, second = Ask(UnitNameFromGUID, guid)
    if GetPlayerInfoByGUID and (not name or (HasSurnames() and (second or "") == "")) then
        local ok, _, _, _, _, _, n, s = pcall(GetPlayerInfoByGUID, guid)
        if ok and Readable(n) and Readable(s) and n and n ~= "" then name, second = n, s end
    end
    return Address(name, second)
end

-- Resurrections and summons only give us a name. If it's just a first name, our group may know the rest.
local function WithSurname(name)
    if not HasSurnames() or name:find(" ", 1, true) then return name end
    local found
    local prefix = IsInRaid and IsInRaid() and "raid" or "party"
    for i = 1, GetNumGroupMembers and GetNumGroupMembers() or 0 do
        local first, surname = Ask(UnitName, prefix .. i)
        if first == name then
            if found then return name end -- two of them: can't tell which
            found = Address(first, surname)
        end
    end
    return found or name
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
    -- A stranger's name, or their surname, can take the game a moment to find.
    if (not name or (HasSurnames() and not name:find(" ", 1, true))) and guid:find("^Player%-") then
        name = NameFor(guid) or name
    end
    local fighting = InCombatLockdown and InCombatLockdown()
    if (fighting or not name) and GetTime() < giveUp then
        C_Timer.After(FIGHT_CHECK, function() SendThanks(guid, name, giveUp) end)
        return
    end
    local buffs = pending[guid]
    pending[guid] = nil
    local kind = buffs.kind or "thanks"
    if fighting or not name then
        ns.Log(kind, "no whisper to", name or "?", "for", JoinNames(buffs, #buffs) .. ":",
            fighting and "the fight went on too long" or "couldn't find out their name")
        return
    end
    if not Active(kind) then return end -- switched off, or moved somewhere it's unticked, while waiting
    local line = ns.PickMessage(buffs.lines or kind)
    if not line then return end
    local count = #buffs
    local function Filled() local text = JoinNames(buffs, count); return ns.Fill(line, { buff = text, item = text, favour = text }) end
    local filled = Filled()
    while #filled > 255 and count > 1 do -- too long for one message: name fewer
        count = count - 1
        filled = Filled()
    end
    line = filled
    if ns.GetAuto("test") then
        ns.Print("|cff999999(only you see this)|r To " .. name .. ": " .. line)
    else
        local sent = ns.Whisper(line, name)
        ns.Log(kind, "whisper to", name, sent and "sent" or "blocked by the game")
        if not sent then return end
    end
    Thanked()[guid] = Clock()
end

local function Queue(key, name)
    local at = math.max(GetTime() + DELAY_MIN + math.random() * DELAY_SPREAD, nextFree)
    nextFree = at + SPACING
    C_Timer.After(at - GetTime(), function() SendThanks(key, name, at + FIGHT_WAIT) end)
end

local function AddName(names, buff)
    if not buff then return end
    for _, known in ipairs(names) do
        if known == buff then return end
    end
    names[#names + 1] = buff
end

-- Shouts are for fighting, not a favour. They last long enough to count, and only the
-- group check would stop them otherwise. Matched by name, so every rank and language works.
local SHOUTS = { 6673, 469 } -- Battle Shout, Commanding Shout
local function IsShout(aura)
    local nameOf = C_Spell and C_Spell.GetSpellName or GetSpellInfo
    for _, id in ipairs(SHOUTS) do
        if Readable(aura.spellId) and aura.spellId == id then return true end
        local shout = Ask(nameOf, id)
        if shout and Readable(aura.name) and aura.name == shout then return true end
    end
    return false
end

-- For /corp log. One buff can arrive as several updates, so the same line isn't repeated.
local lastSkip, lastSkipAt
local function LogSkip(guid, buff, why)
    local line = string.format("buff: %s from %s - no whisper: %s", buff or "?", NameFor(guid) or "?", why)
    if line == lastSkip and GetTime() - lastSkipAt < 60 then return end
    lastSkip, lastSkipAt = line, GetTime()
    ns.Log(line)
end

local function Consider(aura)
    if not Readable(aura) or type(aura) ~= "table" then return end
    local duration, expires = aura.duration, aura.expirationTime
    if not (Readable(aura.isHelpful) and Readable(aura.auraInstanceID) and Readable(duration) and Readable(expires)) then return end
    if not aura.isHelpful or not duration or not expires or duration < MIN_DURATION then return end
    if GetTime() - (expires - duration) > JUST_CAST then return end
    if IsShout(aura) then return end

    local guid = CasterGUID(aura)
    if type(guid) ~= "string" or not guid:find("^Player%-") or guid == Ask(UnitGUID, "player") then return end
    local buff = Readable(aura.name) and aura.name or nil
    if pending[guid] then AddName(pending[guid], buff) return end -- covered by the whisper on its way
    if ThankedRecently(guid) then return LogSkip(guid, buff, "thanked them in the last half hour") end
    if InMyGroup(guid) then return LogSkip(guid, buff, "they're in your group") end

    pending[guid] = {}
    AddName(pending[guid], buff)
    Queue(guid, NameFor(guid)) -- no name yet is fine: it's looked up again before sending
end

---------------------------------------------------------------------------
-- Food, water and healthstones from a trade
---------------------------------------------------------------------------

local MAX_TRADE_SLOTS = 6
local FOOD_AND_DRINK = 5 -- item subclass of consumables you eat or drink
local trade             -- what the last trade window looked like: { guid, name, gifts, food, items, gave, box }

-- Minor, Lesser, plain, Greater and Major, then the two talented versions of each.
local HEALTHSTONES = { [5512] = true, [5511] = true, [5509] = true, [5510] = true, [9421] = true }
for id = 19004, 19013 do HEALTHSTONES[id] = true end

-- "food", "healthstone" or nil, and the item's class for the log.
local function GiftKind(link, name)
    local info = C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant
    if not (info and link) then return nil, "?" end
    local ok, id, _, _, _, _, class, subclass = pcall(info, link)
    if not (ok and Readable(class) and Readable(subclass)) then return nil, "?" end
    local kind
    if class == 0 and subclass == FOOD_AND_DRINK then kind = "food"
    -- The name is for any the list doesn't know; other languages rely on the list.
    elseif class == 0 and (Readable(id) and HEALTHSTONES[id] or name:find("Healthstone", 1, true)) then kind = "healthstone" end
    return kind, tostring(class) .. "/" .. tostring(subclass)
end

local NOT_TRADED = 7      -- the "will not be traded" slot, where a rogue can open a lockbox
local BOX_CHECKS = 4      -- after the trade, look for the opened box this many times, a second apart

local function SaysLocked(bag, slot)
    local data = Ask(C_TooltipInfo.GetBagItem, bag, slot)
    if type(data) ~= "table" or not Readable(data.lines) or type(data.lines) ~= "table" then return nil end
    for _, line in ipairs(data.lines) do
        local text = Readable(line) and line.leftText
        if Readable(text) and text == LOCKED then return true end
    end
    return false
end

-- How many of this item in our bags are locked, and how many aren't.
local function CountBoxes(id)
    local locked, open = 0, 0
    for bag = 0, NUM_BAG_SLOTS or 4 do
        for slot = 1, Ask(C_Container.GetContainerNumSlots, bag) or 0 do
            if Ask(C_Container.GetContainerItemID, bag, slot) == id then
                local isLocked = SaysLocked(bag, slot)
                if isLocked then locked = locked + 1 elseif isLocked == false then open = open + 1 end
            end
        end
    end
    return locked, open
end

-- Our lockbox in the trade window. It never leaves our bags, so the sign that it was
-- picked is one more unlocked box in there afterwards than when it was put in.
local function LookAtBox(last)
    if not (C_TooltipInfo and C_TooltipInfo.GetBagItem and C_Container and LOCKED) then return nil end
    local name = Ask(GetTradePlayerItemInfo, NOT_TRADED)
    local link = Ask(GetTradePlayerItemLink, NOT_TRADED)
    local id = name and link and tonumber(link:match("item:(%d+)"))
    if not id then return nil end
    if last and last.id == id then return last end
    local locked, open = CountBoxes(id)
    return locked > 0 and { id = id, name = name, open = open } or nil
end

-- The trade window is gone by the time "Trade complete" arrives, so keep a copy.
local function LookAtTrade()
    local guid = Ask(UnitGUID, "NPC")
    if not guid and trade then return end -- already closing: keep the last good look
    local snap = { guid = guid, gifts = {}, food = false, items = {}, gave = false }
    snap.name = Address(Ask(UnitName, "NPC")) or (guid and NameFor(guid))
    for slot = 1, MAX_TRADE_SLOTS do
        local theirs = Ask(GetTradeTargetItemInfo, slot)
        if theirs then
            local kind, class = GiftKind((Ask(GetTradeTargetItemLink, slot)), theirs)
            if kind then AddName(snap.gifts, theirs) end
            if kind == "food" then snap.food = true end
            snap.items[#snap.items + 1] = theirs .. " (" .. class .. ")"
        end
        if Ask(GetTradePlayerItemInfo, slot) then snap.gave = true end
    end
    local money = Ask(GetPlayerTradeMoney)
    if money and money > 0 then snap.gave = true end
    snap.box = LookAtBox(trade and trade.box)
    trade = snap
end

local function IsOtherPlayer(guid, name)
    return type(guid) == "string" and guid:find("^Player%-") and guid ~= Ask(UnitGUID, "player")
        and type(name) == "string" and name ~= ""
end

-- The box can take a moment to show as unlocked.
local function ThankForBox(snap, checksLeft)
    local guid, name, box = snap.guid, snap.name, snap.box
    local why
    local _, open = CountBoxes(box.id)
    if open <= box.open then
        if checksLeft > 1 then
            C_Timer.After(1, function() ThankForBox(snap, checksLeft - 1) end)
            return
        end
        why = "it's still locked"
    elseif not Active("favours") then why = "automatic posting is off, or this place is unticked"
    elseif not IsOtherPlayer(guid, name) then why = "can't tell who it was"
    elseif pending[guid] then why = "a whisper to them is already on its way"
    elseif ThankedRecently(guid) then why = "thanked them in the last half hour" end
    ns.Log("lockbox:", box.name, "with", name or "?", "-", why and "no whisper: " .. why or "whispering")
    if why then return end
    pending[guid] = { box.name, kind = "favours", lines = "lockpicks" }
    Queue(guid, name)
end

local function TradeDone()
    local snap = trade
    trade = nil
    if snap and snap.box and ns.GetAuto("favours") then
        C_Timer.After(1, function() ThankForBox(snap, BOX_CHECKS) end)
    end
    if not ns.GetAuto("gifts") then return end
    if not snap then ns.Log("trade: complete, but we never saw what was in it") return end
    local guid, name = snap.guid, snap.name
    local why
    if not Active("gifts") then why = "automatic posting is off, or this place is unticked"
    elseif #snap.gifts == 0 then why = "no food, water or healthstone"
    elseif snap.gave then why = "we gave something back"
    elseif not IsOtherPlayer(guid, name) then why = "can't tell who it was"
    elseif pending[guid] then why = "a whisper to them is already on its way"
    elseif ThankedRecently(guid) then why = "thanked them in the last half hour" end
    ns.Log("trade: complete with", name or "?", "- got", #snap.items > 0 and table.concat(snap.items, ", ") or "nothing",
        "-", why and "no whisper: " .. why or "whispering")
    if why then return end

    pending[guid] = snap.gifts
    pending[guid].kind = "gifts"
    -- The gift lines are about eating and drinking, so healthstones have their own.
    if not snap.food then pending[guid].lines = "healthstones" end
    Queue(guid, name)
end

---------------------------------------------------------------------------
-- Resurrections and summons
---------------------------------------------------------------------------

local OFFER_LIFE = 120   -- seconds an offer stays valid; the game withdraws them sooner
local offers = {}        -- [kind] = { name =, at = }: what we've been offered and not yet accepted

local function Favour(kind, label)
    local offer = offers[kind]
    offers[kind] = nil
    if not offer or GetTime() - offer.at > OFFER_LIFE or not Active("favours") then return end
    if offer.name == Ask(UnitName, "player") then return end
    local name = WithSurname(offer.name)
    local guid = Ask(UnitGUID, name)
    local key = type(guid) == "string" and guid or "name:" .. name
    if pending[key] then AddName(pending[key], label) return end
    if ThankedRecently(key) then return end
    pending[key] = { kind = "favours" }
    AddName(pending[key], label)
    Queue(key, name)
end

local function Offer(kind, name)
    if type(name) == "string" and name ~= "" and Readable(name) then
        offers[kind] = { name = name, at = GetTime() }
    else
        offers[kind] = nil
    end
end

local summonHooked = false

if CreateFrame and C_Timer and C_Timer.After then
    local favours = CreateFrame("Frame")
    for _, event in ipairs({ "RESURRECT_REQUEST", "PLAYER_ALIVE", "PLAYER_UNGHOST", "CONFIRM_SUMMON",
        "CANCEL_SUMMON", "PLAYER_ENTERING_WORLD" }) do
        pcall(favours.RegisterEvent, favours, event)
    end
    -- Accepting a summon has no event of its own, so listen for the button press.
    if hooksecurefunc and C_SummonInfo and C_SummonInfo.ConfirmSummon then
        summonHooked = pcall(hooksecurefunc, C_SummonInfo, "ConfirmSummon", function() Favour("summon", "the summon") end)
    end
    favours:SetScript("OnEvent", function(_, event, arg)
        if event == "RESURRECT_REQUEST" then
            Offer("rez", arg)
        elseif event == "PLAYER_ALIVE" or event == "PLAYER_UNGHOST" then
            if UnitIsDeadOrGhost and not Ask(UnitIsDeadOrGhost, "player") then Favour("rez", "the resurrection") end
        elseif event == "CONFIRM_SUMMON" then
            Offer("summon", C_SummonInfo and C_SummonInfo.GetSummonConfirmSummoner and (Ask(C_SummonInfo.GetSummonConfirmSummoner)))
        elseif event == "CANCEL_SUMMON" then
            offers.summon = nil
        elseif event == "PLAYER_ENTERING_WORLD" and not summonHooked then
            Favour("summon", "the summon") -- no button to listen to: arriving after an offer is the next best sign
        end
    end)
end

if CreateFrame and C_Timer and C_Timer.After then
    local trades = CreateFrame("Frame")
    for _, event in ipairs({ "TRADE_SHOW", "TRADE_ACCEPT_UPDATE", "TRADE_TARGET_ITEM_CHANGED",
        "TRADE_PLAYER_ITEM_CHANGED", "TRADE_MONEY_CHANGED", "TRADE_CLOSED", "UI_INFO_MESSAGE" }) do
        pcall(trades.RegisterEvent, trades, event)
    end
    trades:SetScript("OnEvent", function(_, event, _, message)
        if event == "UI_INFO_MESSAGE" then
            if Readable(message) and ERR_TRADE_COMPLETE and message == ERR_TRADE_COMPLETE then TradeDone() end
        elseif event == "TRADE_SHOW" then
            trade = nil
            LookAtTrade()
        elseif event == "TRADE_CLOSED" then -- done or cancelled: only the message above says which
            if ns.GetAuto("gifts") then ns.Log("trade: window closed") end
        else
            LookAtTrade()
        end
    end)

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
