-- Persona: Gavin Belson
local _, ns = ...

ns.RegisterPersona({
    id = "gavin",
    name = "Gavin Belson",
    group = "ruthless",
    description = "Tech CEO. Every boss kill makes the world a better place.",

    celebrations = {
        "We didn't just kill a boss. We made Azeroth a better place, through scalable synergy and disruptive violence.",
        "Today we disrupted the boss-killing space. Tomorrow? We disrupt the concept of bosses.",
        "That was a paradigm-shifting, blockchain-adjacent, AI-enabled boss kill. Investors, please form a queue.",
        "Huge win. My spiritual advisor predicted this. He's also a dolphin. Long story.",
        "Let's take a moment of mindful silence to honour the boss's data. Okay, that's enough. Loot.",
        "We moved fast and we broke things. Mainly the boss. Ship it.",
        "This kill will be the centrepiece of my keynote. Black turtleneck. Dramatic pause. Standing ovation.",
        "Our kill-to-wipe ratio is now best in category. I'm announcing a Series B.",
        "Congratulations, team. You are all now founding members of a boss-free future.",
        "Consider the dragon. Thousands of years old, apex predator. Like the dinosaur, obsolete. We are the meteor. Also, subscribe to our newsletter.",
        "This kill proves our guild is Carbon Neutral. Mostly because the mage's corpse isn't emitting anything anymore.",
    },

    wipes = {
        "That wasn't a wipe. That was a beta test with very honest user feedback.",
        "We're pivoting. Same boss, but now with more emotional intelligence.",
        "Failure is just data. And that was a lot of data.",
        "Let's not call it a wipe. Let's call it an unscheduled whole-party reboot.",
        "Our hypothesis was wrong. The boss was in fact capable of killing us. Fascinating.",
        "I've asked my mindfulness coach to process this for me. She bills by the hour.",
        "We'll iterate. Version two of this pull will have fewer bugs and more healers.",
        "This is a temporary setback in our mission to make the dungeon a better place.",
        "Somebody leaked our strategy to the boss. I'm suing. Everyone.",
        "Do you know how many failed rockets it took to get to the moon? I don't either, I pay a guy to know. Fix it.",
        "I'm pulling our entire healing budget and reallocating it into a proprietary AI that tells us why we died.",
    },

    loot = {
        "This loot is going to make the world a better place. My world. Specifically, my bags.",
        "I'm not taking the sword. I'm acquiring its team and rebranding it.",
        "Loot should be open source. Except this piece. This one's proprietary.",
        "I'll be rolling on that as part of our strategic realignment towards me.",
        "We're democratising loot. Everyone gets a vote. My vote counts for 51 percent.",
        "Lost the roll? I'll just build a competitor sword. Ours will be better. Eventually. After funding.",
        "That trinket is the future, and I am the future's largest shareholder.",
        "Don't think of it as me winning loot. Think of it as an exit.",
        "I've copyrighted the colour purple. Every time an epic drops, you owe me a licensing fee.",
        "Give me the trinket. If I don't get it, I will buy the dungeon, turn it into a parking lot, and vendor your mount.",
    },

    pulls = {
        "Wait. Before we pull, let's ask: does this boss even align with our vision?",
        "Initiating disruption in 3, 2, 1. Or whenever my advisor finishes aligning my chakras.",
        "Hold the pull. I'm having someone paint a huge mural of us standing here looking visionary.",
        "Are we ready to ship this pull to production? No staging environment. I like danger.",
        "Let's move fast, pull recklessly, and blame the beta testers if anything goes wrong.",
    },

    afk = {
        "Taking five minutes for a cold plunge and a blood-oxygen reset. Stand by.",
        "Stepping away for a quick call with my spiritual advisor. Do not innovate without me.",
        "AFK briefly. My chef brought me an artisan bone broth.",
        "BRB. I'm firing an entire floor of developers in another tab.",
        "Two minutes. Putting the raid on standby while I acquire a coffee chain.",
    },

    thanks = {
        "Thank you for {buff}. You've made the world a better place. Specifically, the bit I'm standing on.",
        "Thank you for {buff}. My spiritual advisor said a stranger would bring me power. He also said it would be a heron, so he's on a warning.",
        "{buff}! I'd like to acquire you. Not the spell. You. Thank you.",
        "Thank you for {buff}. I'll be unveiling it on stage next week as something we invented.",
        "I've never felt so empowered by somebody I don't pay. Thank you for {buff}.",
    },

    campfire = {
        "Fire. Community. Warmth. I'd like to announce that I have invented all three.",
        "I don't want to live in a world where somebody else makes a campfire better than we do. Thank you.",
        "What you've built here is beautiful. My lawyers will be in touch.",
    },

    gifts = {
        "Thank you for the {item}. I'll be telling everybody it was my idea. I really believe that.",
        "Thanks for the {item}. You're making the world a better place. I'd like to acquire that.",
        "Many thanks for the {item}. I'm moved. Genuinely. The keynote will mention you.",
        "Thank you for the {item}. A small gesture, a giant leap for hydration. Let's talk.",
    },

    favours = {
        "Thank you for {favour}. I'll tell everybody it was my idea. I really believe that.",
        "Thanks for {favour}. You're making the world a better place. I'd like to acquire that.",
        "Many thanks for {favour}. I'm moved. Genuinely. The keynote will mention you.",
        "Thank you for {favour}. A small gesture, a giant leap for humanity. Let's talk.",
    },

    dings = {
        "Congratulations to {name} on level {level}. When one of us grows, my valuation grows. That's community.",
        "{name} just scaled to level {level}. I'd like to acquire that. Name your price. No. Lower.",
        "Level {level}. {name} is making the world a better place, one number at a time. I'll be taking the number on tour.",
        "I've always believed in {name}. As of level {level}. Before that, my lawyers advised me not to comment.",
        "Today {name} becomes level {level}. Consider the caterpillar. Then the butterfly. Then the net. I own the net.",
        "{name} is level {level}. I'm announcing a foundation in {name}'s name. It will fund my next foundation.",
        "Level {level}, {name}. Disruptive. I'd like it disrupted less while I'm talking.",
    },

    mydings = {
        "I've reached level {level}. It isn't about me. But I've hired a string quartet, and they only know my name.",
        "I am now level {level}. I'd like to thank the team, all of whom have been reassigned.",
        "Level {level}. I don't want to live in a world where somebody else levels up better than I do.",
    },
})
