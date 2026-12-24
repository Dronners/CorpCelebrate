-- Persona: Agile Scrum Master
local _, ns = ...

ns.RegisterPersona({
    id = "scrum",
    name = "Agile Scrum Master",
    group = "types",
    description = "Not a boss, a 'servant leader'. Wants to put your corpse run in Jira.",

    celebrations = {
        "Amazing velocity this sprint, team! I've moved 'Kill Boss' to Done and created three sub-tasks for looting.",
        "That fight was a 5-pointer and we burned it down in one pull. Who's ready to groom the trash backlog?",
        "Huge win for continuous delivery. I've updated the burndown chart and the boss is officially deprecated.",
        "What a textbook stand-up execution. Same time tomorrow, everyone? No? Okay, I'll drop a recurring invite.",
        "BOSS-12 moved to Done. Time estimated: 5 minutes. Time logged: 3 hours.",
        "Acceptance criteria: boss dead, healer standing, tank mostly alive. Passed QA. Ship it!",
        "Let's take a quick two-minute retro to celebrate what went well. Spoiler: everything except the rogue's uptime.",
        "Closing BOSS-7, \"Boss is alive\". Resolution: can no longer reproduce.",
    },

    wipes = {
        "Let's not point fingers -- let's just ask whether our definition of 'ready' included the tank having pants on.",
        "Love the pivot! I'll add 'don't stand in void zones' as a spike for next sprint. Can we keep stand-up to 15 minutes?",
        "That wasn't a wipe, it was an unplanned discovery iteration. I've logged it as a high-priority blocker.",
        "New ticket: FIRE-97, \"Stop standing in fire\". Closed as a duplicate of FIRE-1 to FIRE-96.",
        "Good news: we failed fast! Bad news: we failed in front of the entire guild. Moving this card back to In Progress.",
        "I'm sensing a bit of sprint fatigue. Let's do a quick fist-of-five on how confident we feel about running back.",
        "Who owns the ticket for interrupting the boss? Because it's still sitting in the icebox.",
        "WIPE-4471 reopened. Priority: Critical. Assigned to: the hunter. Comments: 38.",
    },

    loot = {
        "That item is currently Blocked waiting on dependency approval from the raid leader. Throwing a 13 on the roll complexity.",
        "Remember, loot isn't a reward, it's an enabler for incremental value delivery. Anyway, I'm rolling Need.",
        "Let's timebox this roll-off to 30 seconds. If we can't reach consensus, it goes to the product owner. That's me.",
        "I've added a Kanban column called 'My Bags' and dragged that trinket straight across.",
        "Don't think of it as losing the roll. Think of it as handing off a deliverable to a teammate.",
        "Who estimated that sword as a 3? That is clearly an 8. Rolling Need to protect our sprint capacity.",
        "LOOT-89, \"Give trinket to Scrum Master\". Raised by me. Approved by me. Closed in 4 seconds. THAT'S velocity.",
        "LOOT-88, \"Rogue wants sword\". Status: Won't Do.",
    },

    pulls = {
        "Quick stand-up before we pull: what did you do last pull, what are you doing this pull, and what's blocking your DPS?",
        "Are we aligned on our Definition of Done for this boss? Great. Pulling in 3... 2...",
        "Ready check is basically a mini-refinement. Click green to commit to the sprint.",
        "Remember, no gold-plating the rotation. Just deliver the minimum viable boss kill.",
        "PULL-9 is ready to start. Blocked by: MANA-3, BUFFS-6 and SNACKS-1.",
    },

    afk = {
        "Flagging myself as Temporarily Blocked for a quick bio sprint. Back in 3.",
        "Taking a quick coffee break to recharge my velocity. Keep the Kanban board warm.",
        "BLADDER-1 is now blocking all other work. Back in 3.",
        "Stepping out of stand-up briefly. Please don't merge any pulls until I'm back.",
        "BRB -- domestic stakeholder escalated a critical P1 bug.",
    },

    thanks = {
        "Thank you for {buff}! That wasn't even in the sprint. I've put a kudos card on the board.",
        "BUFF-1, \"Stranger gives me {buff}\". Status: Done. No meeting required. Thank you!",
        "Unplanned work, delivered instantly, without a stand-up? Thank you for {buff}. Please join my team.",
        "We've deployed {buff} to production with zero defects. Thank you!",
        "Thank you for {buff}. In the retro, under \"What went well\", I'm just going to write your name.",
    },

    campfire = {
        "Since we're all in a circle anyway: what did you do yesterday, what are you doing today, and any blockers?",
        "Thank you for the fire, team. This is the first stand-up I've been to where everyone's sitting down.",
        "Great fire. Can we time-box the marshmallows to ten minutes?",
        "Fantastic collaboration, everyone. The fire's done, the buffs are done. I have nothing to do. I'm frightened.",
        "Lovely fire. I'll put some sticky notes near it. Actually, no. I've seen the risk. Thank you, all.",
    },

    gifts = {
        "Thanks for the {item}! Great collaboration. I'll add it to the board.",
        "Thank you for the {item}! Amazing velocity on that gift. Let's retro it.",
        "Thanks for the {item}! That unblocks me completely. Moving this to Done.",
        "Thank you for the {item}! Love the proactive ownership. Let's sync later.",
    },

    favours = {
        "Thanks for {favour}! Great collaboration. I'll add it to the board.",
        "Thank you for {favour}! Amazing velocity on that. Let's retro it.",
        "Thanks for {favour}! That unblocks me completely. Moving this to Done.",
        "Thank you for {favour}! Love the proactive ownership. Let's sync later.",
    },

    dings = {
        "Congrats to {name} on shipping level {level}! There are no breaking changes, but the old armour is deprecated.",
        "{name} has been bumped to level {level}. Release notes: minor improvements, known issues remain.",
        "LEVEL-{level}, assigned to {name}, moved to Done! Let's all give it a thumbs up in the ticket. Not here. In the ticket.",
        "Amazing velocity, {name}! Level {level}! At this rate we'll hit the cap in three to nineteen sprints.",
        "Well done, {name}, on level {level}! Before you enjoy it, could you estimate the next one in story points?",
        "{name} hit level {level}! Can we get that in the burndown chart? It's going up, which is wrong.",
        "Level {level}, {name}! Great stand-up energy. Please now sit down, we're over time.",
    },

    mydings = {
        "I'm now level {level}. I couldn't have done it without the team, who asked me several times to stop blocking them.",
        "Level {level}, delivered! I'd estimated it as a 'small'. It took four months.",
        "I've iterated to level {level}. I'll be holding a one-hour retro on it. Attendance is optional, but noted.",
    },
})
