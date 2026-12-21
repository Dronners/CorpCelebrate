local ADDON = arg[1] or "CorpCelebrate.lua"
local failures, checks = 0, 0
local function check(cond, label)
  checks = checks + 1
  if not cond then failures = failures + 1; print("FAIL: " .. label) end
end

local sent, printed
local function reset_env(opts)
  sent, printed = {}, {}
  SlashCmdList = {}
  IsInRaid, IsInGroup, GetNumRaidMembers, GetNumPartyMembers = nil, nil, nil, nil
  LE_PARTY_CATEGORY_HOME, LE_PARTY_CATEGORY_INSTANCE = nil, nil
  C_ChatInfo, SendChatMessage = nil, nil
  local sender = function(msg, chan)
    if opts.sendErrors then error("protected") end
    sent[#sent + 1] = { msg = msg, chan = chan }
  end
  if opts.cChatInfo then C_ChatInfo = { SendChatMessage = sender } else SendChatMessage = sender end
  DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) printed[#printed + 1] = m end }
  if opts.api == "modern" then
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
  dofile(ADDON)
end

-- Slash command registration
reset_env{ api = "modern" }
check(SLASH_CORPCELEBRATE_WIN1 == "/corpwin", "/corpwin registered")
check(SLASH_CORPCELEBRATE_WIPE1 == "/corpwipe", "/corpwipe registered")
check(SLASH_CORPCELEBRATE_LOOT1 == "/corploot", "/corploot registered")
for _, k in ipairs{ "CORPCELEBRATE_WIN", "CORPCELEBRATE_WIPE", "CORPCELEBRATE_LOOT" } do
  check(type(SlashCmdList[k]) == "function", k .. " handler")
end

-- Channel detection
local cases = {
  { "modern solo",            { api = "modern" },                                   "SAY" },
  { "modern party",           { api = "modern", home = true },                      "PARTY" },
  { "modern raid",            { api = "modern", home = true, raid = true },         "RAID" },
  { "modern instance-only",   { api = "modern", inst = true },                      "INSTANCE_CHAT" },
  { "modern home+instance",   { api = "modern", home = true, inst = true },         "PARTY" },
  { "legacy solo",            { api = "legacy" },                                   "SAY" },
  { "legacy party",           { api = "legacy", home = true },                      "PARTY" },
  { "legacy raid",            { api = "legacy", home = true, raid = true },         "RAID" },
  { "C_ChatInfo raid",        { api = "modern", home = true, raid = true, cChatInfo = true }, "RAID" },
}
for _, c in ipairs(cases) do
  reset_env(c[2])
  for _, k in ipairs{ "CORPCELEBRATE_WIN", "CORPCELEBRATE_WIPE", "CORPCELEBRATE_LOOT" } do
    SlashCmdList[k]("")
  end
  check(#sent == 3, c[1] .. ": 3 messages sent (got " .. #sent .. ")")
  for _, s in ipairs(sent) do
    check(s.chan == c[3], c[1] .. ": expected " .. c[3] .. ", got " .. tostring(s.chan))
    check(type(s.msg) == "string" and #s.msg > 0 and #s.msg <= 255, c[1] .. ": valid message")
  end
end

-- No back-to-back repeats, and every line eventually used
for _, k in ipairs{ "CORPCELEBRATE_WIN", "CORPCELEBRATE_WIPE", "CORPCELEBRATE_LOOT" } do
  reset_env{ api = "modern" }
  local seen, repeats, prev = {}, 0, nil
  for i = 1, 20000 do
    SlashCmdList[k]("")
    local m = sent[#sent].msg
    if m == prev then repeats = repeats + 1 end
    seen[m] = true; prev = m
  end
  local distinct = 0; for _ in pairs(seen) do distinct = distinct + 1 end
  check(repeats == 0, k .. ": no back-to-back repeats (got " .. repeats .. ")")
  print(string.format("%-20s 20000 posts, %d distinct lines, %d back-to-back repeats", k, distinct, repeats))
end

-- Send failure falls back to local print instead of erroring
reset_env{ api = "modern", sendErrors = true }
local ok = pcall(SlashCmdList["CORPCELEBRATE_WIN"], "")
check(ok, "send error does not propagate")
check(#printed == 1 and printed[1]:find("CorpCelebrate:"), "send error prints locally")

print(string.format("%d/%d checks passed", checks - failures, checks))
os.exit(failures == 0 and 0 or 1)
