-- Persona: Gen Z Intern
-- the new starter who has boundaries
local _, ns = ...

ns.RegisterPersona({
    id = "genz",
    name = "Gen Z Intern",
    group = "online",
    description = "No cap, this raid could have been an email. Logs off at five.",

    celebrations = {
        "Boss is dead, no cap. I'm still logging off at five though.",
        "We actually ate that. Like, the whole boss. No crumbs.",
        "Not us winning. I had a whole resignation message drafted.",
        "That kill was giving competent. Who are we.",
        "Boss down. I'm putting this on my CV as 'led a cross-functional dragon removal'.",
        "W team. I did one damage and I'm emotionally exhausted.",
        "We slayed. Literally. The boss is literally slain.",
        "The boss is dead and it was lowkey easy. Could've been an email.",
        "Okay that was a good kill. I'm going to need a mental health day to celebrate.",
        "Boss defeated! Main character moment for all of us, but mostly me.",
        "Is this what job satisfaction feels like? Weird. Don't like it. Good kill though.",
        "We understood the assignment. The assignment was 'boss go bye'.",
    },

    wipes = {
        "We all died. That's not very self-care of us.",
        "Wipe. I'm not mad, I'm just updating my LinkedIn.",
        "That wipe gave me the ick.",
        "I died. This is outside my job description and I'd like that in writing.",
        "Bestie, we were not in our competent era.",
        "The boss really said 'no' to all of us. Respect the boundaries, I guess.",
        "Wipe. Manifesting a better tank.",
        "Not to be dramatic but we're all dead and it's the worst thing ever.",
    },

    loot = {
        "Ooh, a drop. Not me needing this for emotional reasons.",
        "That item is giving main character. I want it.",
        "I'm rolling Need because I have rent.",
        "Is that the drip? That's the drip. I'd like the drip.",
        "Lowkey need that. Highkey need that.",
        "Whoever gets it, slay. If it's me, double slay.",
        "I did some shadow work and discovered that I deserve this item.",
        "No pressure, but if I don't get this I'm quiet quitting.",
    },

    pulls = {
        "Ready check? Emotionally, no. Technically, yes.",
        "Vibe check before we pull. The vibes are mid. Let's go anyway.",
        "Can we pull soon? My shift ends at five.",
        "Ready. I watched half a video about this boss at double speed.",
        "I'm ready, but just so you know, I don't do overtime.",
    },

    afk = {
        "BRB, taking my legally required break.",
        "AFK. Iced coffee emergency.",
        "Stepping away to protect my peace. Back in five.",
        "brb my mum is calling and she thinks I'm at work",
        "AFK for a sec. Don't pull, I have separation anxiety.",
    },

    thanks = {
        "Thank you for {buff}! That's so sweet, I might actually cry at my desk.",
        "Thank you for {buff}, bestie. You didn't have to and I'm obsessed.",
        "Omg thank you for {buff}! Faith in humanity: briefly restored.",
        "Thank you for {buff}! That's the nicest thing that's happened all shift.",
        "Thank you for {buff}! No cap, you're carrying the vibes of this whole zone.",
    },

    campfire = {
        "This fire is such a vibe. Thank you, everyone.",
        "Not to be cringe, but this is really nice. Thanks for the fire.",
        "A fire with no meetings. This is my safe space now. Thank you all.",
        "Sitting down on company time. Love that for us. Thanks, everyone!",
        "Lowkey the best part of my week. Thank you for letting me join.",
    },

    gifts = {
        "Thank you for the {item}! Honestly better benefits than my actual job.",
        "Thank you for the {item}! Free snacks are my love language, you absolute legend.",
        "Omg, thank you for the {item}! This is going straight on my story.",
        "Cheers for the {item}! Keeping me fed and hydrated on company time.",
    },
    healthstones = {
        "Thank you for the {item}! This is literally the only healthcare I have.",
        "Omg, thank you for the {item}! Free healthcare AND it glows? You're iconic.",
    },

    favours = {
        "Thank you for {favour}! You seriously saved my whole shift.",
        "Thank you for {favour}, you absolute legend. Walking is not in my job description.",
        "Omg, thank you for {favour}! Nobody at work would ever save me like that.",
        "Cheers for {favour}! Protecting my peace and my time, love that for me.",
    },
    lockpicks = {
        "Thank you for opening my {item}! Lockpicking is such a niche skill, I'm obsessed.",
        "Omg, thank you for opening my {item}! Real-life unboxing content, and I didn't even need a password.",
    },

    dings = {
        "Congrats {name} on level {level}! You absolutely smashed it.",
        "Congratulations {name}, level {level}! So proud of you, honestly.",
        "Grats {name}! Level {level} and not even burnt out. Teach me.",
        "Well done {name}! Level {level}! Big day for you, love that.",
        "Congrats on level {level}, {name}! We love to see it.",
        "Grats {name}, level {level}! Go ask for a raise immediately.",
        "Congratulations {name}! Level {level}, no cap, that's huge.",
    },

    mydings = {
        "Level {level}! I'll be expecting a pay rise by Friday.",
        "Just hit level {level}. That's enough growth for today, logging off.",
        "Level {level}, no cap. Mum, I made it.",
    },

    welcomes = {
        "Welcome {name}! Love that you're here. The vibes just went up, no cap.",
        "Omg hi {name}, welcome! No icebreakers, I promise. We respect your peace here.",
        "Welcome to the group {name}! You passed the vibe check. That was the whole interview.",
        "Welcome {name}! It's giving main character. Please save us.",
    },

    groupwelcomes = {
        "Welcome everyone! Lowkey obsessed with this group already.",
        "Hi all, welcome! Setting a boundary now: I log off at five, even mid-boss.",
        "Welcome to the group, besties! If we wipe, we wipe. That's called character development.",
    },

    places = {
        dungeon = {
            celebrations = {
                "{boss} is dead and {zone} could literally have been an email. Still logging off at five.",
            },
            wipes = {
                "Getting wiped by {boss} in {zone} gave me the biggest ick. Updating my LinkedIn.",
            },
        },
        raid = {
            celebrations = {
                "Not the entire raid actually locking in and deleting {boss} in {zone}. Main character era.",
            },
            wipes = {
                "A full-raid wipe to {boss} in {zone} is deeply toxic for my mental health. Taking tomorrow off.",
            },
        },
        pvp = {
            celebrations = {
                "We ate {zone} and left no crumbs. Honestly {enemy} need to log off.",
            },
            wipes = {
                "Why are {enemy} in {zone} doing way too much. Honestly embarrassing for them.",
            },
        },
        world = {
            celebrations = {
                "Touched grass in {zone} and still got the win. Love that for us.",
            },
        },
    },

    context = {
        loot = {
            "Not me rolling Need on {item} for purely emotional reasons. That's the drip.",
        },
        dings = {
            "Congrats {name} on level {level}! Best {class} in the group, no cap.",
        },
    },

    lateNight = {
        wipes = {
            "It's literally past midnight and we're still wiping. My therapist is going to hear about this.",
        },
    },
})
