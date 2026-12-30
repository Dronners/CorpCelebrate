-- Persona: Horde Head Office
-- Orgrimmar middle management: blood, thunder and blue-sky thinking.
local _, ns = ...

ns.RegisterPersona({
    id = "horde",
    name = "Horde Head Office",
    group = "azeroth",
    description = "Orgrimmar middle management. Blood, thunder and blue-sky thinking.",

    celebrations = {
        "For the Horde! Lok'tar ogar, and also, great work on the KPIs.",
        "Boss down! Strength and honour, team. Mostly strength. The honour is pending legal review.",
        "Victory! The Warchief sends his congratulations, and will be taking full credit at the Grommash Hold all-hands.",
        "That's a kill! Blood and thunder! Mostly thunder. The healers kept the blood in.",
        "We won, and I'm so proud. Before Orgrimmar I was a peon in Durotar. Every day: work work, zug zug. Today I manage peons. The journey is real. Lok'tar.",
        "Boss slain! Orcs, trolls, tauren, the undead: real diversity of thought. Mostly thoughts about hitting things.",
        "Victory for the Horde! The goblins in finance have already invoiced the boss's next of kin.",
        "Win secured. The Forsaken would like it noted that dying is, statistically, survivable.",
        "We did it! The tauren call this walking with the Earth Mother. I call it a deliverable.",
        "Lok'tar! That's a kill. Somewhere in Stormwind, a paladin is writing a strongly worded letter.",
        "Boss down. Excellent. That's the kind of savage efficiency they talk about in Barrens chat.",
        "That's a win! The trolls have proposed a team-building voodoo session. It's optional. It's not optional.",
        "Victory! Throm-Ka! The Kor'kron are handing out commemorative axes at the door. Please don't use them on each other.",
        "We crushed it. Literally. Peons, please sweep up.",
        "Victory! Thrall sent his congratulations. It's mostly about the elements. I've no idea what the elements want, but they seem pleased.",
        "Boss down! Rexxar's been invited to the celebration drinks. He won't come. He never comes. He'll send the bear.",
        "That's a kill! Sylvanas would like to congratulate the team. She smiled. Nobody's comfortable about it.",
        "We won! Cairne says he's proud of us, and he's nine foot of tauren, so that's nine foot of proud.",
        "Victory! Our sources confirm Stormwind is furious. Our source is a cheese shop in the Trade District. Don't ask, the gouda is excellent.",
        "Boss down! Drinks are on Marin Noggenfogger in Gadgetzan. You might shrink, float or turn into a skeleton. The Forsaken don't see the problem.",
        "Victory! Ragnaros sends his congratulations. Well, he said 'TOO SOON', but he says that about everything.",
        "Boss down! Hemet Nesingwary wants the head for his lodge, next to the pages of a book nobody has ever finished.",
        "Victory! Even Onyxia couldn't handle us. Many whelps? Handled.",
        "Boss down! Lord Kazzak gets stronger every time someone dies. We get stronger every time someone says 'one more go'. Same energy.",
        "We won! Mograine and Whitemane send their congratulations. Separately. They're 'just colleagues'. Nobody believes them.",
    },

    wipes = {
        "Wipe. In the Horde we don't fail, we just die gloriously and run back. Run back, please.",
        "That was not blood and thunder. That was blood and a long corpse run.",
        "The Warchief will hear of this. The Warchief hears of everything. He's on every distribution list.",
        "We wiped. In my performance review I'll be calling this an aggressive pivot to the graveyard.",
        "Lok'tar... less ogar. More loss, really. Let's run it back.",
        "Forsaken in the group: great news, you're used to this. Everyone else: spirit healer, chop chop.",
        "I've seen better coordination from a raptor at the Crossroads. And that raptor was asleep.",
        "The goblins are already billing us for the repairs. In advance. With interest.",
        "Team, that wasn't a wipe. That was a strategic return to the Earth Mother. Now get up.",
        "When the orcs came through the Dark Portal, they had a plan. Well, a sort of plan. More of a shout. Let's shout better.",
        "Wipe. I told Thrall. He didn't shout. He just looked out of the window and said 'for the Horde', very quietly. Worst one-to-one of my life.",
        "We wiped. Sylvanas says death is just a career change, and the Forsaken are hiring.",
        "That was rough. Even Rexxar would have struggled, and he solo-queues everything with a bear.",
        "We wiped. Mankrik is still looking for his wife, and frankly he's having more success than this group.",
        "That was a full Leeroy. Next time, could we at least have chicken?",
        "Wipe. Whitemane would have had us all back up by now. Our healers are still looking for the button.",
        "We wiped. It's like the Emerald Dragons put the raid to sleep, except they weren't even here. That was all us.",
    },

    loot = {
        "Loot! In the Horde, gear goes to the strongest. In this guild, it goes to whoever's still online. Good luck.",
        "Shiny! The goblin auctioneer in Orgrimmar is already weeping with joy.",
        "Whoever wins this: if anyone asks, it was taken in honourable combat, not a /roll.",
        "An item! The Warchief says wear it with honour. The goblins say flip it on the Auction House. Your call.",
        "Lovely drop. The trolls have blessed it. I'd still give it a wash.",
        "Whoever gets it: wear it with pride, or sell it to a goblin for slightly less pride and a lot more gold.",
        "Loot! Need, Greed, or Horde, which is Need but louder.",
        "Shiny gear. The Kor'kron will want to inspect it. Act natural.",
        "Shiny! Rexxar says real heroes don't need loot. Rexxar also wears the same outfit every day. Take the loot.",
        "Nice drop. Sylvanas would like to have it 'appraised'. Do not let it out of your sight.",
        "Lovely drop. The goblins in Gadgetzan will swap it for a crate of Noggenfogger. Don't take the deal. Grukk from accounts took the deal. Grukk is a skeleton now.",
        "Take that to Booty Bay and the goblins will value it at 'nothing', then sell it back to you for 'everything'.",
        "Lovely drop! Rarer than Baron Rivendare's horse, and that's been 'in the loot table' since the dawn of time.",
    },

    pulls = {
        "Ready check done. Lok'tar ogar, and let's circle back to this boss's face.",
        "Blood and thunder, team! Mostly thunder. Please keep your own blood in.",
        "Strength and honour. And a clean pull. Mostly the clean pull.",
        "Right, for the Horde! Tank pulls, everyone else waits. Yes, orcs, waiting is a skill.",
        "Zug zug. That's orcish for 'let's align on execution'.",
        "Ready check done. Thrall's sent his best wishes and a thunderstorm. The thunderstorm is for the boss. Probably.",
        "Before we pull: Jaina's dialled in from the Alliance side, so be polite, nobody mention the incident, and nobody ask which incident.",
        "Ready check done. Reminder: Noggenfogger is not a performance enhancer. Last time the tank went tiny mid-pull and the boss stepped on him.",
        "Ready check done. Nat Pagle says patience wins the day. Nat Pagle also hasn't left his boat in years. Pull when ready.",
        "Ready check done. Millhouse Manastorm wants to tank. He has been told no. He is pulling anyway.",
    },

    afk = {
        "AFK, a peon's asking for more work. Never seen that before. Back in two.",
        "Nipping to Grommash Hold. The Warchief wants a quick sync. Don't pull.",
        "BRB, my wolf needs walking, and it's not the patient kind.",
        "Stepping out, someone's started a fight in Barrens chat again and I'm the moderator.",
        "Two minutes, I'm on the zeppelin. If it crashes, start without me.",
        "AFK, Rexxar's asked me to mind his bear. The bear has not asked to be minded.",
        "Nipping out. Thrall wants a one-to-one about my connection to the elements. I've a feeling it's about the kettle.",
        "BRB, the murlocs have got into the break room again. Mrglglgl, apparently. HR is investigating.",
        "BRB, Azuregos has teleported me to Azshara for surprise team-building. I didn't bring a coat.",
    },

    thanks = {
        "Thank you for {buff}! Orgrimmar Head Office salutes you! Blood and thunder!",
        "Lok'tar! Thank you for {buff}! You have honour. HR will confirm this in writing.",
        "Thank you for {buff}. The Warchief will hear of this. It's on the agenda, under Any Other Business.",
        "Thank you for {buff}! You have strength, honour and excellent manners.",
        "Thank you for {buff}. A wolf never forgets a kindness, and neither will I.",
    },

    campfire = {
        "Sit, warriors! Tonight we share fire, stories and the quarterly figures! Thank you all!",
        "Orgrimmar Head Office thanks you for this fire! It burns with honour, and within budget!",
        "A good fire! In Durotar we call this \"a meeting room\". Thank you, all of you.",
        "Lok'tar, colleagues! Rest now. The blood and thunder resumes at nine sharp.",
        "Strong fire. Strong company. Weak coffee. Thank you all!",
    },

    gifts = {
        "Lok'tar! Thank you for the {item}. The Warchief has been informed. He is very pleased.",
        "Thanks for the {item}, friend. Blood and thunder, and also courtesy.",
        "Many thanks for the {item}. You bring great honour to the Horde. Or to whoever you're with.",
        "Thank you for the {item}. Strength and honour. And hydration.",
    },
    healthstones = {
        "Lok'tar! Thank you for the {item}. I'll die gloriously some other day. It's in the calendar.",
        "Many thanks for the {item}. A warrior needs no healing. This one will keep it in his bag, just in case.",
    },

    favours = {
        "Lok'tar! Thank you for {favour}. The Warchief has been informed. He is very pleased.",
        "Thanks for {favour}, friend. Blood and thunder, and also courtesy.",
        "Many thanks for {favour}. You have great honour, and excellent timing.",
        "Thank you for {favour}. Strength and honour. And a reasonable turnaround time.",
    },
    lockpicks = {
        "Lok'tar! Thank you for opening my {item}. We were going to use an axe. We always use an axe.",
        "Many thanks for opening my {item}. Subtle work. The Warchief didn't know there was any other kind.",
    },

    dings = {
        "Lok'tar! Congratulations, {name}, on level {level}! The Horde salutes you!",
        "Blood and thunder! Congratulations to {name} on level {level}! The Warchief is proud.",
        "Congratulations, {name}! You've been promoted to level {level}. There is feasting in meeting room two.",
        "Strength and honour to {name}! Well done on level {level}! The goblins have sent a card.",
        "Congratulations on level {level}, {name}! The tauren wept. The trolls danced.",
        "ZUG ZUG, {name}! Well done on level {level}! The Warchief is very impressed.",
        "Congratulations, {name}, on level {level}! Orgrimmar is stronger for it.",
    },

    mydings = {
        "Lok'tar! I am level {level}! I was a peon once. Now I have a peon. He seems tired. I remember tired.",
        "Level {level}! Orgrimmar has given me a bigger axe and a smaller office. I can no longer turn round.",
        "I have reached level {level}, with honour. Also with a lot of boars. HR says to lead with the honour.",
    },

    welcomes = {
        "Lok'tar, {name}! Welcome to the group! Blood and thunder start at nine. Biscuits at eleven.",
        "Welcome, {name}! Orgrimmar Head Office has carved your name on a rock. It is your contract.",
        "Throm-Ka, {name}, and welcome! Strength and honour! The parking is behind the zeppelin tower.",
        "Welcome to the warband, {name}! The tauren will hug you now. This is not optional.",
    },

    groupwelcomes = {
        "Lok'tar, warriors! Welcome, all of you! Today we meet our targets, and then we hit them!",
        "Orgrimmar Head Office welcomes this fine group! The Warchief expects victory, and receipts.",
        "Welcome, all! Strength! Honour! And a short presentation from the goblins about liability!",
    },

    places = {
        dungeon = {
            celebrations = {
                "Lok'tar! {boss} has been forcefully offboarded from {zone}. The Warchief is already taking credit.",
            },
            wipes = {
                "Blood and a very long corpse run back to {zone}. {boss} will hear from our legal department.",
            },
        },
        raid = {
            celebrations = {
                "A whole raid of Horde warriors in {zone} and {boss} is dust! That's what Orgrimmar calls an all-hands!",
            },
            wipes = {
                "An entire Horde raid flattened by {boss} in {zone}. The goblins are already invoicing us for the repairs.",
            },
        },
        pvp = {
            celebrations = {
                "For the Horde! {zone} is ours! Somewhere in Stormwind, a paladin is crying into his spreadsheet.",
            },
            wipes = {
                "Rough outing in {zone}. We'll call this an aggressive strategic pivot back to the graveyard.",
            },
        },
        world = {
            celebrations = {
                "Victory under the open sky of {zone}! Strength, honour, and zero meeting rooms.",
            },
        },
    },

    context = {
        loot = {
            "{item}! The Warchief says wear it with honour. The goblins say flip {item} on the Auction House.",
        },
        dings = {
            "Lok'tar! Congratulations to {name} on level {level}! A truly fearsome {class} of the Horde!",
        },
    },

    lateNight = {
        wipes = {
            "Past midnight and we're wiping. Even the zeppelins have stopped running. One more go, lok'tar.",
        },
    },
})
