-- Persona: HR "People & Culture" Lead
local _, ns = ...

ns.RegisterPersona({
    id = "hr",
    name = "HR Business Partner",
    group = "types",
    description = "Weaponised empathy. Mandatory fun. Already drafting your exit interview.",

    celebrations = {
        "Just want to hold space for how wonderfully collaborative that massacre was. Friday snacks on me (bring your own potions).",
        "Wonderful kill, everyone! Please fill out the anonymous post-kill pulse survey! (It asks for your character name and class.)",
        "So proud of how authentically everyone showed up for that boss kill. Big virtual hugs all round!",
        "That victory is a shining example of our core values: Synergy, Accountability, and Showing Up With Mana.",
        "I'll be adding a gold star badge to everyone's internal profile! Redeemable for absolutely nothing.",
        "Love seeing this level of psychological safety on the damage meters. Even the rogue felt safe doing half DPS!",
        "Amazing teamwork! I've ordered everyone a branded stress ball to commemorate the trauma. Ships in 6-8 weeks.",
        "Let's carry this positive, inclusive energy into the next trash pack, team!",
    },

    wipes = {
        "Friendly reminder that yelling 'TAUNT' in all caps creates a hostile raiding environment. Let's use 'I' statements.",
        "I'm hearing a lot of frustration. Have we tried turning our cameras on and sharing one thing we're grateful for about dying?",
        "Before we point fingers, let's remember we're all people first and raiders second. Also, I've scheduled a 1-on-1 with the hunter.",
        "I'm sensing some tense communication in party chat. Let's take three deep breaths while the durability bill sinks in.",
        "Nobody is being blamed here. We are simply documenting patterns of underperformance for future alignment conversations.",
        "Let's reframe 'who pulled?' as 'how can we better support our teammates' impulse control moving forward?'",
        "That wipe has been logged for our quarterly wellness review. Please complete the mandatory 45-minute fire-safety module.",
        "Just a gentle nudge that rage-quitting without two weeks' notice affects your rehire eligibility.",
        "I'm noticing some unaligned positioning in the fire. Let's hold space to unpack why you chose to stand there.",
    },

    loot = {
        "We've noticed an inequity in loot distribution this evening. Everyone please step away from the chest while I form a committee.",
        "While I respect your roll, that item is being reallocated to foster diversity of gear across my own equipment slots.",
        "Before rolling, let's check our privilege. And by privilege, I mean my loot priority.",
        "Friendly reminder that rolling Need on someone else's upgrade is a micro-aggression. Unless I do it, then it's growth.",
        "Before you roll, please sign this waiver confirming the item is for personal and not retaliatory use.",
        "Loot is a sensitive topic, so let's keep the tone constructive while I politely take the trinket.",
        "Any roll over 90 will be logged as 'overly competitive'. We'll unpack that during your annual review.",
        "Let's practise radical transparency: I want it, so I'm taking it. Thank you for respecting my boundaries.",
    },

    pulls = {
        "Before we engage, is everyone emotionally prepared to commit to this boss? Give me a thumbs-up in chat.",
        "Just a gentle check-in: does anyone have any boundaries they'd like honoured during this encounter?",
        "Remember, consent matters. Make sure the tank has pulled before the DPS engage.",
        "Let's step into this fight with curiosity, compassion, and fully stacked buffs.",
        "Mandatory fun starts on my countdown! Ready? 3... 2... 1...",
    },

    afk = {
        "Stepping away to honour my work-life balance for three minutes. BRB!",
        "Taking a brief screen break to protect my mental wellbeing. Hold the pull, lovelies.",
        "AFK momentarily to refill my herbal tea. Please keep chat positive while I'm gone.",
        "Popping away for an urgent confidential HR matter (the kettle). Back soon.",
        "Setting my status to Away to practise healthy boundaries. Be right back.",
    },

    thanks = {
        "Thank you for {buff}! I've added a gold star to your file. Yes, you have a file.",
        "Thank you for {buff}. You'll shortly receive a survey about how being kind made you feel.",
        "I feel so seen, supported and buffed right now. Thank you for {buff}!",
        "Thank you for {buff}! You're our Colleague of the Month. You don't work here, but we're very inclusive.",
        "Just a quick note to say thank you for {buff}. Please don't worry, this isn't a disciplinary.",
    },

    campfire = {
        "What a lovely turnout! This is not mandatory. I have written down who's here, though.",
        "Thank you all for the fire! This is a safe space. Apart from the fire.",
        "Let's go round and each share one thing we're grateful for, and one thing we'd like to report.",
        "So nice to see everyone bonding naturally, with no help from my bonding pack. Thank you!",
        "Welcome, everyone! The fire exits are in every direction.",
    },

    gifts = {
        "Thank you so much for the {item}! I just want to hold space for how well-fed I feel right now.",
        "Thanks for the {item}! I'm adding a gold star to your file for outstanding break-room hospitality.",
        "Many thanks for the {item}. Your snack generosity has been noted in the wellness survey.",
        "Thank you for the {item}! Free refreshments are the kind of culture we're trying to build.",
    },
    healthstones = {
        "Thank you so much for the {item}! It's so important that we all feel safe to not die at work.",
        "Many thanks for the {item}! I'm adding it to our wellbeing offer, right next to the fruit bowl.",
    },

    favours = {
        "Thank you for {favour}! I've closed the incident ticket and marked you as 'exceeds expectations'.",
        "Thanks for {favour}! That's the kind of radical support HR loves to see.",
        "Many thanks for {favour}. I'm nominating you for our Safety & Rescue Champions newsletter.",
        "Thank you for {favour}! I feel so seen, supported, and right where I need to be.",
    },
    lockpicks = {
        "Thank you so much for opening my {item}! I love how you help others unlock their potential.",
        "Many thanks for opening my {item}! I'll be leaving this skill off your official record, just to be safe.",
    },

    dings = {
        "Huge congratulations to {name} on level {level}! You'll find it comes with a new mug.",
        "So proud of {name} for reaching level {level}! Well done, you. Really well done.",
        "Congratulations, {name}, on level {level}! Please sign your own card. There's only one pen.",
        "Celebrating {name} today! Congratulations on level {level}! You're a real asset.",
        "Congratulations, {name}! Level {level} looks wonderful on you.",
        "Congratulations on level {level}, {name}! Let's all hold space for that achievement.",
        "Well done, {name}, on level {level}! I've added a gold star to your file.",
    },

    mydings = {
        "I'm thrilled to share that I'm now level {level}. My door is always open. It's a tent. It doesn't have a door.",
        "Level {level}! I gave myself a glowing appraisal, and then I actually glowed.",
        "I've grown to level {level}, and I'd like to thank everyone who completed the form saying I could.",
    },

    welcomes = {
        "A huge welcome to {name}! Please tell us your name, your role, and one fun fact we can hold on file.",
        "Welcome to the team, {name}! We're a family here. There's a form for that.",
        "Welcome, {name}! I'll be your point of contact for any concerns, and for being the concern.",
        "So thrilled to welcome {name} to the group! Your induction is only nine modules. The tenth is a surprise.",
    },

    groupwelcomes = {
        "A warm welcome to everyone! Before we start, let's all agree on what we won't be calling each other.",
        "Welcome, team! Mandatory fun begins shortly. Attendance is voluntary, and noted.",
        "Welcome, everyone! My door is always open. I've had it removed so I can hear you better.",
    },

    places = {
        dungeon = {
            celebrations = {
                "So proud of how authentically this small team offboarded {boss} in {zone}. Big virtual hugs!",
            },
            wipes = {
                "That wipe to {boss} in {zone} has been logged for our mandatory dungeon-safety workshop.",
            },
        },
        raid = {
            celebrations = {
                "What an inclusive all-hands in {zone}! Even the three people who were AFK on {boss} felt supported.",
            },
            wipes = {
                "I'm sensing a lot of big feelings in {zone} after {boss}. Let's schedule separate 1-on-1s with the whole raid.",
            },
        },
        pvp = {
            celebrations = {
                "Wonderful win in {zone}! Let's remember to be gracious winners while we dance on {enemy}.",
            },
            wipes = {
                "Clearly {enemy} in {zone} did not respect our boundaries there. I'm drafting a strongly worded email.",
            },
        },
        world = {
            celebrations = {
                "Love an outdoor team-building win in {zone}! Please remember to apply sunscreen and log your hours.",
            },
        },
    },

    context = {
        loot = {
            "Let's practise radical transparency about {item}: I want it, so I'm rolling Need. Thank you for respecting my boundaries.",
        },
        dings = {
            "Huge congratulations to {name} on level {level}! Such a valuable {class} on this team.",
        },
    },

    lateNight = {
        wipes = {
            "Friendly reminder that wiping past midnight is not aligned with our sleep-hygiene policy.",
        },
    },
})
