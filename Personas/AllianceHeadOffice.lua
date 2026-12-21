-- Persona: Alliance Head Office
-- Stormwind middle management: the Light, the King and the quarterly review.
local _, ns = ...

ns.RegisterPersona({
    id = "alliance",
    name = "Alliance Head Office",
    description = "Stormwind middle management. The Light, the King and the quarterly review.",

    celebrations = {
        "For the Alliance! And for the quarterly targets, which we have also, technically, killed.",
        "Boss down. On behalf of Stormwind Head Office, I'd like to thank the Light, the King, and whoever finally read the strat.",
        "That's a win for the Alliance. The Stonemasons' Guild have already quoted us for a statue. We will not be paying them.",
        "Victory! Please collect your commemorative Stormwind lanyard from the Cathedral on your way out.",
        "We won, and I couldn't be prouder. When I joined the Alliance I was a humble farmhand in Elwynn. Today I lead a cross-functional team of dwarves, gnomes and elves who mostly speak to each other. Never stop believing.",
        "Excellent work. The gnomes in R&D gave us a 12% chance of success. The gnomes in R&D are being restructured.",
        "Boss down! Ironforge Bank confirms our shared values are up 300% this quarter. The actual gold remains in committee.",
        "Win secured. SI:7 have asked me to remind you this kill is confidential until the press release. Mostly because of how the hunter died.",
        "Light be praised, that's a kill! Paladins, you can stop bubbling now. The meeting is over.",
        "Victory for the Alliance! The House of Nobles will be voting themselves a bonus to celebrate.",
        "That's a kill. Lovely. Proper teamwork, that: night elves on strategy, dwarves on delivery, gnomes on fire, but cheerfully.",
        "Boss defeated! This victory has been approved by Stormwind, Ironforge, Darnassus and Gnomeregan. Gnomeregan approved it from a temporary office.",
        "Fantastic result, team. Somewhere in Orgrimmar, a goblin is updating his CV.",
        "We did it! Let's carry this energy into Monday, which in Stormwind is always raining.",
    },

    wipes = {
        "Right. That was not the Alliance at its best. That was the Alliance at its Goldshire.",
        "Wipe. The Light is still with us. It just wants a quick word first.",
        "Disappointing. I'll be raising this with the King, who will raise it with a council, who will form a committee, who will lose the minutes.",
        "We wiped. Let's not call it a failure. Let's call it a Westfall: it fell apart, and nobody will fix it for years.",
        "Team, a wipe is just a defeat that hasn't been rebranded yet. I'm told 'tactical regroup to the graveyard' tests well.",
        "Everyone to the spirit healer, please. Form an orderly queue. We are not the Horde.",
        "I've spoken to the priests and this quarter's res budget is fully spent. Please die more efficiently.",
        "That wipe has been logged with SI:7 as a 'learning event'. Ironforge has logged it as 'Tuesday'.",
        "Quick retro. What went well: the buffs. What didn't: everything after the buffs.",
        "Chin up. Stormwind was burnt to the ground once, and they rebuilt it with better plumbing. We can rebuild a pull.",
    },

    loot = {
        "Loot! Under Alliance policy, gear is distributed fairly, transparently, and to whoever the raid leader likes most.",
        "Congratulations on your new item. The Stormwind Treasury will be in touch about the tax.",
        "Lovely drop. Please sign for it at the Ironforge Bank and allow three to five working days.",
        "Ooh, shiny. The Light provides. Mainly to paladins, if we're honest.",
        "An item! Need before Greed, in the true spirit of the Alliance and its many land disputes.",
        "Well deserved. I'm putting you forward for the Order of the Silver Hand, or at least the staff newsletter.",
        "Loot drop! The gnomes want to take it apart to see how it works. Please say no.",
        "Congratulations. This is what meritocracy looks like when it also rolls a 100.",
    },

    pulls = {
        "Right, team: for the King, for the Alliance, for the Q3 deliverables. Pull when ready.",
        "Buffs on, flasks in, sense of noble purpose engaged. Let's go.",
        "Ready check passed. We're the Alliance: we stand together, we fight together, and we file the paperwork together.",
        "Tank, you're our shield wall. Healers, you're our Light. DPS, you're our... enthusiasm. Pull.",
        "This is our moment. Stormwind is watching. Mostly from the Pig and Whistle, but watching.",
    },

    afk = {
        "Popping to the Cathedral for a quick blessing. Two minutes. Don't pull.",
        "AFK, the King has summoned me to a meeting about a meeting. Back shortly.",
        "Just nipping to the Ironforge Bank. If I'm not back in five, the queue has claimed me.",
        "Stepping away to feed the gryphon. It's been on hold for ages.",
        "BRB, someone in Goldshire is dancing on a table again and HR needs a witness.",
    },
})
