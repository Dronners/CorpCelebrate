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
        "Consider the bulldog: wheezing, bow-legged, chronically flatulent. That boss was the bulldog. We, of course, are the vet.",
        "I believe we can only achieve greatness if first we achieve goodness. We've now done greatness. I've cancelled the goodness.",
        "If we can make this boss smaller, we can make hunger smaller. We made him much smaller. I've done my bit for hunger.",
        "I want to thank that boss for his honesty, and repay him with my own: I never want to see him in my dungeon again. You're fired.",
        "Some will say it took a team. My lawyers will be contacting them.",
        "I'd like us all to take credit for this. I'll go first. That's all we have time for.",
        "I brought an elephant to celebrate. There's been a development with the elephant. Let's just focus on the win.",
        "A hundred years ago, men like me would have paid somebody to do that. Today I also paid somebody. But I watched.",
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
        "We LOST? How did we lose? I have eleven lawyers and a man who only does breathing.",
        "I had my blood tested this morning. At this rate I'll be dead at a hundred and twenty. Today, apparently, I'm dead at half past eight.",
        "This group was the result of inbreeding between two of my worst ideas. Take it away. I can't look at it.",
        "I take full responsibility for this wipe, in the sense that I'm taking responsibility for finding out whose fault it was.",
        "The healers proved very entitled. They wanted mana. They wanted breaks. This is what happens.",
        "I've brought in a goat to show you how I feel. Look at the goat. Now look at yourselves. The goat is disappointed.",
        "Death is a legacy system. I have four hundred people working on it. After today, I'll have two hundred.",
        "I'm willing to move past this. I'm also willing to have each of you followed.",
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
        "Anyone who tells you their roll is higher than mine had better have good lawyers.",
        "I came here to offer you a partnership. You pass, I take the item, and we both say it was your idea.",
        "I don't take this loot for myself. I take it for a foundation. The foundation is a cupboard in my house.",
        "I had a man value that item. He cried. I had him removed, but I kept the valuation.",
        "I'm not going to beg for that item. I've acquired a company that does that.",
    },

    pulls = {
        "Wait. Before we pull, let's ask: does this boss even align with our vision?",
        "Initiating disruption in 3, 2, 1. Or whenever my advisor finishes aligning my chakras.",
        "Hold the pull. I'm having someone paint a huge mural of us standing here looking visionary.",
        "Are we ready to ship this pull to production? No staging environment. I like danger.",
        "Let's move fast, pull recklessly, and blame the beta testers if anything goes wrong.",
        "Consider the lemming. Loyal. Fast. No questions about the plan. Be the lemming. Pulling now.",
        "I don't want to live in a world where somebody else pulls this boss better than we do. So let's pull it.",
        "You'll each find a waiver in your bags. Don't read it aloud. Pulling.",
        "I've had this pull tested on a smaller, cheaper group. I'm told their families were very understanding. Ready?",
    },

    afk = {
        "Taking five minutes for a cold plunge and a blood-oxygen reset. Stand by.",
        "Stepping away for a quick call with my spiritual advisor. Do not innovate without me.",
        "AFK briefly. My chef brought me an artisan bone broth.",
        "BRB. I'm firing an entire floor of developers in another tab.",
        "Two minutes. Putting the raid on standby while I acquire a coffee chain.",
        "Stepping away. A young man is about to give me some of his blood. It's all above board. Five minutes.",
        "AFK. I'm being interviewed about humility. It should run long.",
        "I'll be back shortly. My board has called an emergency meeting, and I need to go and be surprised.",
    },

    thanks = {
        "Thank you for {buff}. You've made the world a better place. Specifically, the bit I'm standing on.",
        "Thank you for {buff}. My spiritual advisor said a kind stranger would appear. I didn't believe him.",
        "Thank you for {buff}! I'd hire you on the spot.",
        "Thank you for {buff}. I'll be mentioning you on stage, which I never do for other people.",
        "Thank you for {buff}. I've never felt so empowered by somebody I don't pay.",
        "Thank you for {buff}. Please don't be alarmed if a drone follows you home. That's gratitude.",
        "Thank you for {buff}. I feel goodness. I feel greatness. I'll be filing a patent on both by lunchtime.",
    },

    campfire = {
        "Fire. Community. Warmth. I'd like to announce that I have invented all three.",
        "I don't want to live in a world where somebody else makes a campfire better than we do. Thank you.",
        "What you've built here is beautiful. I'd like to buy it. Thank you, all of you.",
        "Consider the marshmallow. Soft. White. Burnt by its own ambition. I had a rival like that. Thank you for the fire.",
        "This is what I miss, being so rich. Simple people. A simple fire. I'll have mine built by the weekend. Thank you all.",
    },

    gifts = {
        "Thank you for the {item}. You're a visionary of hospitality, and I don't call many people that. Just me.",
        "Thanks for the {item}. You're disrupting hunger and making my corner of the world a better place.",
        "Many thanks for the {item}. Better than my private chef's artisan bone broth. Don't tell him.",
        "Thank you for the {item}. A small snack, a giant leap for hydration. Let's talk.",
        "Thank you for the {item}. I'll have someone taste it first. It isn't about you. It's about the last three.",
    },
    healthstones = {
        "Thank you for the {item}. My longevity team has spent nine billion trying to build one of these.",
        "Many thanks for the {item}. My survival matters to so many people. Mostly me, but so many people.",
        "Thank you for the {item}. My doctors say I'll only live to a hundred and twenty. This is a start.",
    },

    favours = {
        "Thank you for {favour}. Saving a visionary is a thankless job, yet here you are.",
        "Thanks for {favour}. You've kept the mission alive, and I mean that sincerely.",
        "Many thanks for {favour}. I'm moved. Genuinely. The keynote will mention you briefly.",
        "Thank you for {favour}. Seamless logistics. I'd acquire your entire operation on the spot.",
        "Thank you for {favour}. I'd name a building after you, but they're all named after me. Perhaps a lift.",
    },
    lockpicks = {
        "Thank you for opening my {item}. You found a flaw in its security. My lawyers usually respond differently.",
        "Many thanks for opening my {item}. I only support open systems when they're somebody else's, but well done.",
        "Thank you for opening my {item}. Please sign this form saying you didn't see inside it.",
    },

    dings = {
        "Congratulations to {name} on level {level}. When one of us grows, we all grow. Mostly me.",
        "Congratulations, {name}! You've scaled to level {level}. I couldn't be prouder.",
        "Congratulations on level {level}, {name}. You're making the world a better place, one level at a time.",
        "Congratulations, {name}, on level {level}. I've always believed in you. Please quote me.",
        "Congratulations to {name} on level {level}! Today the caterpillar becomes the butterfly.",
        "Well done, {name}, on level {level}! I'm announcing a foundation in your name.",
        "Congratulations on level {level}, {name}. Truly disruptive. I mean that as a compliment.",
        "Congratulations, {name}, on level {level}. Consider the salmon. It struggles, it leaps, it arrives. Then a bear. But well done.",
        "Congratulations, {name}! Level {level}! I was asked for a comment, and my comment is that I taught you.",
    },

    mydings = {
        "I've reached level {level}. It isn't about me. But I've hired a string quartet, and they only know my name.",
        "I am now level {level}. I'd like to thank the team, all of whom have been reassigned.",
        "Level {level}. I don't want to live in a world where somebody else levels up better than I do.",
        "Level {level}. My blood is now measurably younger than yours. I've had yours checked.",
    },

    welcomes = {
        "Welcome to the team, {name}. You're now part of something bigger than yourself. Me.",
        "Welcome, {name}. Everything you think of from this moment on belongs to me. Congratulations.",
        "Welcome, {name}. My spiritual adviser said someone important would join today. We'll wait for them together.",
        "Welcome aboard, {name}. I see enormous potential in you. If I stop seeing it, security will see you out.",
        "Welcome, {name}. You've been brought in at great expense to replace someone who's standing right next to you.",
    },

    groupwelcomes = {
        "Welcome, all of you. Together we'll make the world a better place, and I'll accept the award.",
        "Welcome to the team. I don't think of you as employees. My lawyers insist that I don't.",
        "Welcome, everyone. Look to your left. Look to your right. I'll be replacing both of those people.",
        "Welcome. This isn't just another group. This group is about people. I forget which people, but it's in the brochure.",
    },

    places = {
        dungeon = {
            celebrations = {
                "We just disrupted {zone} and made {boss} completely obsolete. Investors, form an orderly queue.",
                "I came to {zone} with a dream, and {boss} was standing in front of it. I've had {boss} removed. The dream is a car park.",
            },
            wipes = {
                "{boss} in {zone} was merely a beta test with brutally honest user feedback. We'll iterate.",
                "I offered {boss} a generous exit package. He counter-offered with his fists. We'll see him in court, or back in {zone}.",
            },
        },
        raid = {
            celebrations = {
                "This raid in {zone} proves what happens when an entire organisation aligns behind one visionary: me. Goodbye, {boss}.",
            },
            wipes = {
                "I'm shutting down {zone}, suing {boss}, and replacing this entire raid with a proprietary AI.",
                "I've assembled the finest minds in the industry, flown them to {zone}, and {boss} has stepped on all of them.",
            },
        },
        pvp = {
            celebrations = {
                "We didn't just win {zone}. We crushed {enemy} and absorbed their market share.",
                "I wish {enemy} well. I wish them well a long way from {zone}, with no funding.",
            },
            wipes = {
                "Clearly {enemy} in {zone} stole our intellectual property. My lawyers are already zoning in.",
            },
        },
        world = {
            celebrations = {
                "Making {zone} a better place, one outdoor disruption at a time. You're welcome, Azeroth.",
                "I've just bought a view of {zone}. Not the land. The view. Everyone else will need to look away.",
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
            "It's the middle of the night, we've wiped, and I've woken my entire legal team. They're also upset with you.",
        },
    },
})
