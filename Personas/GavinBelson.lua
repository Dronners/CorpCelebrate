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
        "Huge win. My spiritual advisor predicted this. He charges extra for predictions.",
        "Let's take a moment of mindful silence to honour the boss's data. Okay, that's enough. Loot.",
        "We moved fast and we broke things. Mainly the boss. Ship it.",
        "This kill will be the centrepiece of my keynote. Black turtleneck. Dramatic pause. Standing ovation.",
        "Our kill-to-wipe ratio is now best in category. I'm announcing a Series B.",
        "Congratulations, team. You are all now founding members of a boss-free future.",
        "Consider that boss. Big, old, scary. Like a fax machine, now obsolete. We are email. Please subscribe to our newsletter.",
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
        "Comparing this wipe to a tragedy is unfair. Tragedies happen to regular people, whereas this happened to me.",
    },

    loot = {
        "This loot is going to make the world a better place. My world. Specifically, my bags.",
        "I'm not taking that. I'm acquiring its team and rebranding it.",
        "Loot should be open source. Except this piece. This one's proprietary.",
        "I'll be rolling on that as part of our strategic realignment towards me.",
        "We're democratising loot. Everyone gets a vote. My vote counts for 51 percent.",
        "If I lose this roll, I'll just build a competitor. Ours will be better. Eventually. After funding.",
        "That item is the future, and I am the future's largest shareholder.",
        "Don't think of it as me winning loot. Think of it as an exit.",
        "I've copyrighted the colour purple. Every time an epic drops, you owe me a licensing fee.",
        "Give me that. If I don't get it, I will buy the dungeon, turn it into a parking lot, and vendor your mount.",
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
        "Thank you for {buff}. My spiritual advisor said a kind stranger would appear. I didn't believe him.",
        "Thank you for {buff}! I'd hire you on the spot.",
        "Thank you for {buff}. I'll be mentioning you on stage, which I never do for other people.",
        "Thank you for {buff}. I've never felt so empowered by somebody I don't pay.",
    },

    campfire = {
        "Fire. Community. Warmth. I'd like to announce that I have invented all three.",
        "I don't want to live in a world where somebody else makes a campfire better than we do. Thank you.",
        "What you've built here is beautiful. I'd like to buy it. Thank you, all of you.",
    },

    gifts = {
        "Thank you for the {item}. You're a visionary of hospitality, and I don't call many people that. Just me.",
        "Thanks for the {item}. You're disrupting hunger and making my corner of the world a better place.",
        "Many thanks for the {item}. Better than my private chef's artisan bone broth. Don't tell him.",
        "Thank you for the {item}. A small snack, a giant leap for hydration. Let's talk.",
    },
    healthstones = {
        "Thank you for the {item}. My longevity team has spent nine billion trying to build one of these.",
        "Many thanks for the {item}. My survival matters to so many people. Mostly me, but so many people.",
    },

    favours = {
        "Thank you for {favour}. Saving a visionary is a thankless job, yet here you are.",
        "Thanks for {favour}. You've kept the mission alive, and I mean that sincerely.",
        "Many thanks for {favour}. I'm moved. Genuinely. The keynote will mention you briefly.",
        "Thank you for {favour}. Seamless logistics. I'd acquire your entire operation on the spot.",
    },
    lockpicks = {
        "Thank you for opening my {item}. You found a flaw in its security. My lawyers usually respond differently.",
        "Many thanks for opening my {item}. I only support open systems when they're somebody else's, but well done.",
    },

    dings = {
        "Congratulations to {name} on level {level}. When one of us grows, we all grow. Mostly me.",
        "Congratulations, {name}! You've scaled to level {level}. I couldn't be prouder.",
        "Congratulations on level {level}, {name}. You're making the world a better place, one level at a time.",
        "Congratulations, {name}, on level {level}. I've always believed in you. Please quote me.",
        "Congratulations to {name} on level {level}! Today the caterpillar becomes the butterfly.",
        "Well done, {name}, on level {level}! I'm announcing a foundation in your name.",
        "Congratulations on level {level}, {name}. Truly disruptive. I mean that as a compliment.",
    },

    mydings = {
        "I've reached level {level}. It isn't about me. But I've hired a string quartet, and they only know my name.",
        "I am now level {level}. I'd like to thank the team, all of whom have been reassigned.",
        "Level {level}. I don't want to live in a world where somebody else levels up better than I do.",
    },

    welcomes = {
        "Welcome to the team, {name}. You're now part of something bigger than yourself. Me.",
        "Welcome, {name}. Everything you think of from this moment on belongs to me. Congratulations.",
        "Welcome, {name}. My spiritual adviser said someone important would join today. We'll wait for them together.",
        "Welcome aboard, {name}. I see enormous potential in you. If I stop seeing it, security will see you out.",
    },

    groupwelcomes = {
        "Welcome, all of you. Together we'll make the world a better place, and I'll accept the award.",
        "Welcome to the team. I don't think of you as employees. My lawyers insist that I don't.",
        "Welcome, everyone. Look to your left. Look to your right. I'll be replacing both of those people.",
    },

    places = {
        dungeon = {
            celebrations = {
                "We just disrupted {zone} and made {boss} completely obsolete. Investors, form an orderly queue.",
            },
            wipes = {
                "{boss} in {zone} was merely a beta test with brutally honest user feedback. We'll iterate.",
            },
        },
        raid = {
            celebrations = {
                "This raid in {zone} proves what happens when an entire organisation aligns behind one visionary: me. Goodbye, {boss}.",
            },
            wipes = {
                "I'm shutting down {zone}, suing {boss}, and replacing this entire raid with a proprietary AI.",
            },
        },
        pvp = {
            celebrations = {
                "We didn't just win {zone}. We crushed {enemy} and absorbed their market share.",
            },
            wipes = {
                "Clearly {enemy} in {zone} stole our intellectual property. My lawyers are already zoning in.",
            },
        },
        world = {
            celebrations = {
                "Making {zone} a better place, one outdoor disruption at a time. You're welcome, Azeroth.",
            },
        },
    },

    context = {
        loot = {
            "Loot should be open source. Except {item}. {item} is proprietary, and it belongs in my bags.",
        },
        dings = {
            "Congratulations to {name} on level {level}! Truly a visionary {class}. Please quote me.",
        },
    },

    lateNight = {
        wipes = {
            "It's past midnight and we're wiping. Even my spiritual advisor is asleep, and I pay him to stay awake.",
        },
    },
})
