-- Persona: DKP Raid Leader
-- runs the raid like a failing department; everything costs DKP
local _, ns = ...

ns.RegisterPersona({
    id = "dkp",
    name = "DKP Raid Leader",
    group = "azeroth",
    description = "Performance management by spreadsheet. Everything costs you points.",

    celebrations = {
        "Boss dead! Plus 10 DKP to everyone. Minus 10 DKP to everyone for taking that long.",
        "That's a kill! I'm proud of you all. That'll be 5 DKP.",
        "Boss down! Outstanding. I've updated the DKP spreadsheet. You don't get to see the DKP spreadsheet.",
        "We got it! That's what happens when people listen. Minus 5 DKP to whoever just said 'finally'.",
        "Kill confirmed! Bonus DKP to the healers. The rest of you know what you did.",
        "Boss down! Great work, everyone. Voice chat in ten minutes to discuss why it wasn't. Not turning up is minus 20 DKP.",
        "That's a kill! Plus 50 DKP for the tank. The tank is my brother-in-law. These facts are unrelated.",
        "Boss dead! Top damage gets 20 DKP. Top damage is me. I don't make the rules. I do make the rules.",
        "We did it! Take a moment to enjoy that. Moment's over. That was 2 DKP.",
        "Victory! I'd like to thank everyone I carried. You'll find the carrying fee on your DKP statement.",
        "Boss down! Full DKP for anyone who was on time, flasked and silent. So, nobody. Well done, though.",
        "It's dead! I only shouted four times, which is a guild record. Plus 1 DKP each.",
    },

    wipes = {
        "That's a wipe. Whoever stood in that, minus 50 DKP and a meeting with me.",
        "Wipe. Nobody release. Nobody speak. I'm opening the DKP spreadsheet.",
        "We wiped. I've read the logs. I've named names. The document is forty pages.",
        "That's a wipe. Minus 50 DKP for everyone, me included. Actually, not me.",
        "Wipe. I'm not shouting. This is my normal voice. Minus 10 DKP for saying I was shouting.",
        "We wiped because of one person. I won't say who. They know. Their DKP knows.",
        "Wipe. Some of you now have negative DKP. You owe the guild a sword.",
        "Right, that's a wipe. Did anybody read the tactics I posted? All nine pages? That's 5 DKP for every page you skipped.",
    },

    loot = {
        "Nice drop. Bidding starts at 100 DKP. If you have to ask how much you've got, you haven't got it.",
        "Loot's up! The loot council has met. The loot council is me. It was a short meeting.",
        "That's a big upgrade for someone with good attendance. So hands down, everyone who 'had a thing' on Tuesday.",
        "Nice drop! That'll be eight months of DKP for something you'll replace in a fortnight.",
        "Loot here is decided by DKP. I'm the only one who understands the DKP. That's the system working.",
        "Lovely item. Whoever gets it, I'll be watching your damage. If it doesn't go up, your DKP goes down.",
        "Nice drop. You can have it on DKP finance: nothing now, and then your weekends until spring.",
        "Loot's down. Looking at it is free. Linking it in chat and asking 'is this good?' is 10 DKP.",
    },

    pulls = {
        "Ready check. Not being ready is 10 DKP. Clicking 'ready' when you're not ready is 50.",
        "Pulling in ten. Early pulls cost 50 DKP. Jokes cost 20.",
        "Ready check. I'm explaining this fight once, for the fifth time. Questions are 5 DKP.",
        "Flasks, food, silence. In that order. DKP is on the line. Pulling.",
        "Ready check. I can see who hasn't eaten. I can always see who hasn't eaten. That's 5 DKP.",
    },

    afk = {
        "I'm AFK for two minutes. Nobody pull, nobody talk, nobody touch the DKP spreadsheet.",
        "AFK. Yes, I know going AFK is minus 10 DKP. It doesn't apply to me. Read the rules. I wrote them.",
        "Back in five. I've left someone in charge of DKP. I'm not saying who. Behave as if it's everyone.",
        "AFK. My mum needs the phone line. Minus 10 DKP, Mum.",
        "Two minutes, everyone. I'm going to stand in the garden and think about your DKP.",
    },

    thanks = {
        "Thank you for {buff}. That's plus 10 DKP. You're not even in the guild, but you've earned it.",
        "Thank you for {buff}! Without being asked, too. I've been begging my own raid since March. Plus 20 DKP.",
        "Thank you for {buff}. We're recruiting, by the way. There's only a short exam.",
        "Thank you for {buff}. Right person, right time, no reminder needed. I've had to sit down.",
        "Thank you for {buff}. I've added a tab to the spreadsheet called \"Nice People\". So far it's just you.",
    },

    campfire = {
        "Everyone at this fire gets 5 DKP. Anyone who stands IN the fire loses 50.",
        "Lovely fire. Finally, one you're all sitting next to instead of in. Thank you.",
        "Good attendance tonight. I've taken a register. Thank you all for the buffs.",
        "Thanks for the fire. This is the first time I've sat down with people who turned up on time.",
        "Full buffs, everyone seated, nobody pulling early. I don't want to leave. Thank you.",
    },

    gifts = {
        "Thanks for the {item}! Plus 5 DKP. I'll update the spreadsheet in the next ten minutes.",
        "Thank you for the {item}. That's a generous contribution. You've gone straight to the top of my list.",
        "Cheers for the {item}! Plus 10 DKP. That's the most I've ever given anyone.",
        "Thanks for the {item}. You're now officially a good egg. The spreadsheet has been updated.",
    },
    healthstones = {
        "Thanks for the {item}! Plus 5 DKP. Minus 50 if I forget to use it.",
        "Thank you for the {item}. Finally, someone who comes prepared. I'm putting you in charge of everyone else.",
    },

    favours = {
        "Thanks for {favour}! Plus 5 DKP. I'll update the spreadsheet in the next ten minutes.",
        "Thank you for {favour}. Outstanding performance. I wish you were in my raid.",
        "Cheers for {favour}! Plus 10 DKP. That's the most I've ever given anyone.",
        "Thanks for {favour}. You're now officially a good egg. The spreadsheet has been updated.",
    },
    lockpicks = {
        "Thanks for opening my {item}! Plus 5 DKP. The contents are going to loot council. I am the loot council.",
        "Thank you for opening my {item}. A rogue doing something useful. I'm marking the date in the spreadsheet.",
    },

    dings = {
        "Grats to {name} on level {level}! Plus 5 DKP, and no, you don't have to be in my guild.",
        "Congratulations, {name}! Level {level}. I've updated the spreadsheet with a little gold star.",
        "Grats on level {level}, {name}! That's great work. Plus 10 DKP, just this once.",
        "Congratulations to {name} on level {level}. Your DKP has been rounded up in celebration.",
        "Grats, {name}! Level {level}! Everybody say grats. That's an order.",
        "Congratulations on level {level}, {name}. That's the best performance I've seen all week.",
        "Grats {name}, level {level}! Plus 3 DKP for turning up and being excellent.",
    },

    mydings = {
        "I'm level {level}. Everyone who says grats in the next ten seconds gets 1 DKP. I'm timing it.",
        "Level {level}! I've awarded myself 100 DKP. The committee was unanimous. I am the committee.",
        "Ding! Level {level}. I've added a column to the spreadsheet for how proud you all are.",
    },

    welcomes = {
        "Welcome to the group, {name}. You start on 0 DKP. That's more than some people here.",
        "Welcome, {name}! Plus 5 DKP for turning up. Minus 5 for not being here fifteen minutes ago.",
        "Welcome, {name}. You're on the spreadsheet now. Nobody comes off the spreadsheet.",
        "Welcome aboard, {name}. Don't stand in fire, don't pull, and don't ask about the last person.",
    },

    groupwelcomes = {
        "Welcome, everyone. Attendance has been taken. Plus 5 DKP each. Enjoy it, it's downhill from here.",
        "Welcome to the group, all. Rule one: watch the adds. Rule two: WATCH THE ADDS.",
        "Welcome, team. I have a spreadsheet, a loot list and very little patience. Let's have a good run.",
    },

    places = {
        dungeon = {
            celebrations = {
                "{boss} down in {zone}! Plus 10 DKP to everyone. Minus 5 DKP for making me explain {zone} again.",
            },
            wipes = {
                "Wiped to {boss} in {zone}. Minus 50 DKP each. I'm opening a brand new tab on the spreadsheet.",
            },
        },
        raid = {
            celebrations = {
                "{boss} is dead in {zone}! Full raid DKP awarded. Except the three people who were AFK -- I saw you.",
            },
            wipes = {
                "A full raid in {zone} and {boss} wiped us. Nobody release. Nobody breathe. Minus 50 DKP across the board.",
            },
        },
        pvp = {
            celebrations = {
                "Victory over {enemy} in {zone}! Plus 15 DKP for actually playing the objective for once.",
            },
            wipes = {
                "We're getting farmed by {enemy} in {zone} because nobody defended. Minus 30 DKP to everyone fighting in mid.",
            },
        },
        world = {
            celebrations = {
                "Good kill out in {zone}! Plus 5 DKP for showing up without needing a summon.",
            },
        },
    },

    context = {
        loot = {
            "{item} is up! Bidding starts at 100 DKP. If you have to ask how much you've got, you haven't got it.",
        },
        dings = {
            "Grats {name} on level {level}! Plus 5 DKP for being a {class} who actually turned up.",
        },
    },

    lateNight = {
        wipes = {
            "It's past midnight and we're still wiping. Going to bed before the boss dies is minus 50 DKP.",
        },
    },
})
