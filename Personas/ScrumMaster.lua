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
        "Love the cross-functional swarming on those adds! Classic Agile in action.",
        "Acceptance criteria: boss dead, healer standing, tank mostly alive. Passed QA. Ship it!",
        "Let's take a quick two-minute retro to celebrate what went well. Spoiler: everything except the rogue's uptime.",
        "That pull just unblocked the entire raid pipeline. Great servant-leadership energy, everyone!",
    },

    wipes = {
        "Let's not point fingers -- let's just ask whether our definition of 'ready' included the tank having pants on.",
        "Love the pivot! I'll add 'don't stand in void zones' as a spike for next sprint. Can we keep stand-up to 15 minutes?",
        "That wasn't a wipe, it was an unplanned discovery iteration. I've logged it as a high-priority blocker.",
        "Looks like we had some scope creep on the aggro table. Let's re-estimate this pull in T-shirt sizes.",
        "Good news: we failed fast! Bad news: we failed in front of the entire guild. Moving this card back to In Progress.",
        "I'm sensing a bit of sprint fatigue. Let's do a quick fist-of-five on how confident we feel about running back.",
        "Who owns the ticket for interrupting the boss? Because it's still sitting in the icebox.",
        "Let's park the blame in the parking lot and focus on actionable takeaways for iteration two.",
    },

    loot = {
        "That item is currently Blocked waiting on dependency approval from the raid leader. Throwing a 13 on the roll complexity.",
        "Remember, loot isn't a reward, it's an enabler for incremental value delivery. Anyway, I'm rolling Need.",
        "Let's timebox this roll-off to 30 seconds. If we can't reach consensus, it goes to the product owner. That's me.",
        "I've added a Kanban column called 'My Bags' and dragged that trinket straight across.",
        "Don't think of it as losing the roll. Think of it as handing off a deliverable to a teammate.",
        "Who estimated that sword as a 3? That is clearly an 8. Rolling Need to protect our sprint capacity.",
        "Before we disenchant that, let's check if any stakeholder has a hidden user story for it.",
        "Awesome drop! I'll schedule a quick refinement session to break down who gets what.",
    },

    pulls = {
        "Quick stand-up before we pull: what did you do last pull, what are you doing this pull, and what's blocking your DPS?",
        "Are we aligned on our Definition of Done for this boss? Great. Pulling in 3... 2...",
        "Ready check is basically a mini-refinement. Click green to commit to the sprint.",
        "Remember, no gold-plating the rotation. Just deliver the minimum viable boss kill.",
        "Timeboxing this pre-pull chat to 15 seconds. Ready? Let's ship!",
    },

    afk = {
        "Flagging myself as Temporarily Blocked for a quick bio sprint. Back in 3.",
        "Taking a quick coffee break to recharge my velocity. Keep the Kanban board warm.",
        "AFK for two minutes. Moving my status to In Review while I grab water.",
        "Stepping out of stand-up briefly. Please don't merge any pulls until I'm back.",
        "BRB -- domestic stakeholder escalated a critical P1 bug.",
    },
})
