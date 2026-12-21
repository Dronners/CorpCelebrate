-- CorpCelebrate
-- Random corporate-jargon chat lines for boss kills, wipes and loot.
-- Slash commands: /corpwin  /corpwipe  /corploot

---------------------------------------------------------------------------
-- Message tables (every line must stay under WoW's 255-character limit)
---------------------------------------------------------------------------

local celebrations = {
    -- Short and punchy
    "Synergy!",
    "Target hit!",
    "Pure execution.",
    "Ship it!",
    "Shareholder value!",
    "Deliverable delivered.",
    "KPIs: smashed.",
    "Ahead of schedule!",
    "Win-win!",
    "Green across the board!",
    "Quick win, team.",
    "Value unlocked.",
    "Quarterly targets exceeded.",
    "Best-in-class.",
    "Stakeholders delighted.",
    "Moving the needle!",
    "Outcome achieved.",
    "Milestone complete.",
    "Closed-won!",
    "Nailed the brief.",
    "RAG status: green.",
    "Exceeds expectations.",
    "Paradigm: shifted.",
    "Boss offboarded.",
    "Objective actioned.",

    -- Longer LinkedIn / middle-management speeches
    "Huge shout-out to the whole team. That wasn't just a boss kill, that was a masterclass in cross-functional alignment. Proud to be part of this journey.",
    "I'm humbled and honoured to announce that we have successfully actioned the boss. Thank you to everyone who leaned in. Agree?",
    "What this boss taught me about B2B sales: he had a plan, but we had a better process. Thoughts? #Leadership #Growth",
    "Let's take a moment to celebrate this win before we pivot to the next opportunity. Fantastic energy in the room today, team.",
    "Can we get that minuted? Boss: actioned. Team: exceeded expectations. Healer: going in the appraisal.",
    "I'll be honest, I had a little cry in the car park after that one. Not because it was hard, but because I'm so proud of this team. #Grateful",
    "This is what happens when you empower your people and get out of their way. Absolutely textbook delivery, everyone.",
    "Fantastic result. I'll be cascading this success up to senior leadership and taking appropriate credit on everyone's behalf.",
    "Brilliant work, team. There are biscuits in the break room. The nice ones, not the Rich Teas.",
    "Boss neutralised, objectives met, synergies realised. I'd call that a very productive meeting. No follow-up required.",
    "Another successful quarter in the books. Well done all, let's get this into the all-hands deck before another department claims it.",
    "Big congratulations, everyone. I'm nominating the whole party for Employee of the Month. There can only be one, so: the tank.",
    "Today we didn't just kill a boss. We redefined what killing a boss means in this space. Genuinely disruptive stuff.",
    "Shout-out to our healer for going above and beyond. Your reward is more responsibility and the same salary. Well done!",
    "Delighted to share that our strategic initiative to remove that boss from the org chart has completed successfully.",
    "I asked the team for 110%. They gave 112%. Finance are investigating, but for now let's just enjoy the moment.",
    "A proud moment. I want everyone to remember this feeling the next time I ask for weekend overtime.",
    "Well done all. That's going straight into the case study. Names removed, obviously, but the vibes will be there.",
    "We said we'd deliver and we delivered. On time, on budget, and only slightly on fire. Great job, team.",
    "Thrilled to announce the boss has been offboarded. HR will be in touch about returning his laptop and lanyard.",
    "Absolutely superb. That boss has been right-sized, effective immediately. Thanks for all your hard work, everyone.",
    "A win like that doesn't happen by accident. It happens through alignment, accountability and a tank who holds threat. Agree?",
    "Let's give ourselves a round of applause. Then a round of applause for the round of applause. That's culture.",
    "Now that's what I call a successful exit strategy. Congratulations to all stakeholders on a really clean close.",
    "Gold stars all round! Certificates will be printed on the good paper and left on your desks by Monday.",
    "Celebrating this team win. And also me, for my leadership. #Blessed #ServantLeader",
    "Friday drinks are on me. Well, on the cost centre. Well, on the cost centre if procurement approve it by Thursday.",
}

local wipes = {
    "Learning opportunity.",
    "Pivoting strategy.",
    "Scope creep.",
    "Unscheduled downtime.",
    "Let's circle back.",
    "Blameless post-mortem.",
    "That was a soft launch.",
    "Lessons learned. Actioning now.",
    "Resource constraints.",
    "Challenging market conditions.",
    "Not a failure, a data point.",
    "Let's take this offline.",
    "Known issue.",
    "Working as intended.",
    "Fail fast, fail often.",
    "Stakeholder misalignment.",
    "Strategic retreat.",
    "Headcount reduction.",
    "Rightsizing the party.",
    "That was the beta.",
    "Capacity issues.",
    "No blame game. (It was the hunter.)",
    "Out of scope.",
    "Unforeseen dependencies.",
    "Ticket raised with IT.",
    "Per my last email: don't pull.",
    "Reconvening at the graveyard.",
    "Minor reputational damage.",
    "Let's park that one.",
    "Rebaselining the timeline.",
    "Short-term pain, long-term value.",
    "Agile, not fragile. Mostly fragile.",
    "That's one for the risk register.",

    -- Longer LinkedIn / middle-management post-mortems
    "I'm not calling that a wipe. I'm calling it an unplanned team-building exercise in the graveyard. And honestly? We grew.",
    "Let's be clear: nobody failed today. The process failed. And the process will be receiving some very direct feedback in its one-to-one.",
    "Before anyone says anything, this is a safe space. No blame. I'll just be noting down names for completely unrelated reasons.",
    "Three years ago I wiped on this boss and lost everything. Today I wiped again and gained something far more valuable: content for this post. #Resilience",
    "Great energy on that pull, team. Unfortunately energy isn't a KPI. Let's regroup, rehydrate and re-engage.",
    "What I'm hearing is the tank pulled, the healer went OOM and the rogue was AFK. What I'm saying is: we're all on a journey.",
    "Can I just say, I've never been prouder to die alongside such a talented group of individual contributors.",
    "Let's not dwell on the negatives. We hit our target of engaging the boss. Surviving the boss was always a stretch goal.",
    "I'll be scheduling a blameless post-mortem for 8am Monday. Attendance is optional. Non-attendance will be noted.",
    "Failure is just success that hasn't been reframed yet. Let me get comms to put a positive spin on this before the guild finds out.",
    "Some people see a wipe. I see a twenty-minute corpse run I can log as a wellness walk. Agree?",
    "Quick reminder that we don't do finger-pointing on this team. Also, unrelated, could whoever pulled that please see me after?",
    "That's on me. I take full responsibility. Which, to be clear, means nothing will change and nobody will be held accountable.",
    "Hard truths: we were under-resourced, over-ambitious and slightly too keen. That's not a wipe, that's a startup.",
    "Let's raise a ticket, assign it to the hunter's pet, and agree never to speak of this outside the quarterly review.",
    "I want to thank everyone who died today. Your sacrifice will be acknowledged in a brief bullet point on slide 47.",
    "The board wanted a kill. We delivered a robust dataset on how not to get one. I'd call that value-add.",
}

local loot = {
    "Procurement approved.",
    "Budget sign-off!",
    "Reallocating assets.",
    "Capital expenditure.",
    "Bonus pool distributed.",
    "Trickle-down loot.",
    "Submitted my expense claim.",
    "Raising a purchase order.",
    "Strategic acquisition.",
    "Need-based resourcing.",
    "That's in my budget line.",
    "Asset secured.",
    "Depreciating that over five years.",
    "Awaiting finance approval.",
    "Can I see a business case?",
    "Cost centre: me.",
    "Performance-related pay.",
    "Rolling for shareholder value.",
    "Budget frozen. Passing.",
    "Unfair distribution. Escalating to HR.",
    "Synergy says it's mine.",
    "Off-balance-sheet item.",
    "Spending the Q4 budget before it expires!",
    "Reinvesting in core talent: me.",
    "Golden handcuffs acquired.",
    "Tax-deductible, surely.",
    "Lost the roll. Appealing to the board.",
    "Need or greed? In this economy, why not both.",

    -- Longer LinkedIn / middle-management loot announcements
    "Excited to share that I've been allocated a new piece of equipment! Grateful to the RNG and to leadership for believing in me. #NewGear #Blessed",
    "I'll be honest, I didn't need it. But I identified a strategic opportunity, and I'd be doing the shareholders a disservice if I passed.",
    "Before anyone rolls, let's align on a fair distribution framework. The framework is: me first, then the steering committee, which is also me.",
    "Losing that roll taught me more about leadership than any MBA ever could. Mainly that the system is rigged. #Lessons",
    "Thrilled to announce I've won the roll! This is the result of years of hard work, sacrifice, and typing /roll at exactly the right moment.",
    "I appreciate it's technically for your class, but I've put together a business case and the numbers are frankly undeniable.",
    "Let's think of this loot as an investment in our people. Specifically, this person. The one typing right now.",
    "Delighted to welcome this sword to the team. It brings a wealth of experience and will be reporting directly to me.",
    "I didn't win the roll, but I did win something far more important: the right to raise a formal grievance.",
    "We are a meritocracy. That's why loot goes to whoever has the most seniority. Which happens to be whoever wrote that rule.",
    "Some say I ninja'd it. I say I executed a hostile takeover with remarkable agility. Agree?",
    "Good news: the bonus pool has been distributed. Bad news: it's been distributed to me. Neutral news: there are biscuits in the kitchen.",
    "This upgrade is a testament to what's possible when you surround yourself with talented people and then outroll them.",
    "On reflection, I'm going to pass. The item's values just don't align with ours. Also I rolled a 3.",
    "Just to manage expectations: loot will be distributed fairly, transparently, and according to a spreadsheet only I have access to.",
    "Please give a warm welcome to my new trinket. It joins us from the boss's inventory and I know it'll be a great culture fit.",
}

---------------------------------------------------------------------------
-- Internals
---------------------------------------------------------------------------

local messageTables = {
    celebrations = celebrations,
    wipes        = wipes,
    loot         = loot,
}

-- Last index sent per table, so the same line never repeats twice in a row.
local lastIndex = {}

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

-- Pick a random line from a table, never the same index twice in a row.
local function PickMessage(key)
    local list = messageTables[key]
    local n = list and #list or 0
    if n == 0 then return nil end

    local idx = math.random(n)
    local last = lastIndex[key]
    if n > 1 and idx == last then
        -- Choose uniformly from the other n-1 entries.
        idx = math.random(n - 1)
        if idx >= last then idx = idx + 1 end
    end

    lastIndex[key] = idx
    return list[idx]
end

local function Post(key)
    local msg = PickMessage(key)
    if not msg then return end
    if #msg > 255 then msg = msg:sub(1, 255) end

    local ok = pcall(SendChat, msg, GetChatChannel())
    if not ok and DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99CorpCelebrate:|r " .. msg)
    end
end

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------

SLASH_CORPCELEBRATE_WIN1 = "/corpwin"
SlashCmdList["CORPCELEBRATE_WIN"] = function() Post("celebrations") end

SLASH_CORPCELEBRATE_WIPE1 = "/corpwipe"
SlashCmdList["CORPCELEBRATE_WIPE"] = function() Post("wipes") end

SLASH_CORPCELEBRATE_LOOT1 = "/corploot"
SlashCmdList["CORPCELEBRATE_LOOT"] = function() Post("loot") end
