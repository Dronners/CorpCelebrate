-- Persona: David Attenborough
-- hushed wildlife narration, with the group as the animals
local _, ns = ...

ns.RegisterPersona({
    id = "attenborough",
    name = "David Attenborough",
    group = "announcers",
    description = "Nature documentary, in a hushed voice. Must never interfere.",

    celebrations = {
        "Victory. And here we see the rogue, approaching the loot. It does not need it. It rolls anyway.",
        "The great beast has fallen. And the herd, against all odds and most of the tactics, has survived.",
        "The boss is dead. Observe the warrior, performing its victory display. The others look away, out of kindness.",
        "A remarkable kill. Moments ago, this group was confused and afraid. It is still confused.",
        "Success. The boss is dead, and the mage sits down to drink. It has been standing for almost eleven seconds.",
        "The hunt is over, and the boss is no more. Now the group must face its deadliest rival: itself, over the loot.",
        "Victory. At the back, the healer watches quietly. It has saved every one of them. Not one of them will mention it.",
        "The boss is dead. And look: a hunter's pet, alone and magnificent, still attacking something three rooms away.",
        "An extraordinary win. In all our years of filming, we have never seen it done so badly, and yet so successfully.",
        "The kill is made. The tank rests. Its armour is broken, and nobody has offered to help with the repairs.",
        "The boss is dead. A hush falls. And then, from the undergrowth, the ancient call of the victors: 'gg'.",
        "The prey is down. Soon the whole pack will gather round it, each one hoping it dropped a hat.",
    },

    wipes = {
        "And so, the group is no more. Nature can be cruel. So can standing in fire.",
        "The young mage has strayed too close to the boss. We wanted to help. But we must never interfere.",
        "Here, the priest faced a terrible choice: save itself, or save the tank. It ran out of mana deciding.",
        "Tragedy. The entire herd followed the tank the wrong way. Scientists still do not know why.",
        "One by one, they fell. The paladin was last, alone in its bubble, trying to go home.",
        "The circle of life. It was red, it was on the floor, and they stood in it.",
        "Now begins the long migration back from the graveyard. Not all of them will remember the way.",
        "Silence. And then, faintly, the cry of a wounded animal: 'heals??'",
    },

    loot = {
        "A rare item appears. Watch closely, as a group of adults pretends not to want it.",
        "The drop has attracted a crowd. The hunter believes it is a hunter weapon. This behaviour is instinctive.",
        "And there it is. Something shiny. In the wild, friendships have ended over less.",
        "One of the herd will win the loot. The others will show their respect with a single, joyless cry: 'gz'.",
        "Here we witness the greed roll, one of nature's quietest disappointments.",
        "This item will be worn with pride for nine days, then shed, like a snakeskin, at the nearest vendor.",
        "The paladin circles the loot. Plate, cloth, a shield, a fishing rod. It has a use for all of them. It always has.",
        "Soon the winner will display its new plumage, and stand very still, hoping someone will notice.",
    },

    pulls = {
        "The herd has gathered at the edge of danger. One of them is not ready. One of them is never ready.",
        "Stillness. The tank sniffs the air. In a moment, everything will go wrong.",
        "Watch the warrior closely. It cannot wait. It has never been able to wait.",
        "The buffs are cast. The food is eaten. And at the back of the herd, the warlock hopes someone will click the portal.",
        "A ready check echoes across the plain. Slowly, shyly, the herd begins to answer. All but one.",
    },

    afk = {
        "The creature leaves the safety of the herd in search of water, or possibly crisps.",
        "And now the player withdraws to its den. It may return in five minutes. It may not.",
        "We must leave this one here. It has heard the kettle, and no force in nature can stop it.",
        "Motionless. Silent. To the untrained eye, it appears to be playing. It is, in fact, in the kitchen.",
        "It has been called away by a larger creature, holding a bin bag. It will not win this fight.",
    },

    thanks = {
        "Thank you for {buff}. Here is something rarely seen in the wild: a creature who asks for nothing in return.",
        "Thank you for {buff}. You approach, you help, you slip back into the long grass. Remarkable.",
        "Thank you for {buff}. In all my years, I have seldom witnessed such generosity.",
        "Thank you for {buff}. A small gesture, but to a creature as fragile as I am, it may mean survival.",
        "Thank you for {buff}. I had thought kindness extinct in these parts. I was delighted to be wrong.",
    },

    campfire = {
        "At dusk, they gather around the warmth. Strangers, all of them. And not one will make eye contact.",
        "The fire is lit, and one by one they emerge from the undergrowth. Some have brought snacks.",
        "Here, natural rivals sit side by side in peace. It will last until somebody mentions loot.",
        "A newcomer approaches the group. Will it be accepted? It shuffles closer. Remarkable. Thank you.",
        "For one precious minute, the adventurer is perfectly still. I may never witness this again.",
        "The fire crackles. The mage stares into it. It could have made one itself, of course. But that is not the point.",
        "Observe the warrior at rest. Without an enemy to hit, it is not entirely sure what to do with its hands.",
        "The rogue has been here for some time. Nobody has noticed. That is how the rogue prefers it.",
        "The hunter has brought its bear. The others make room. They always make room.",
        "One of them has begun to dance. There is no music. Scientists have yet to explain this behaviour.",
        "A gnome settles close to the flames. From a distance, it is easily mistaken for luggage.",
        "Warmed and fed, the herd grows restless. Soon they will mount up and leave, without a single goodbye.",
        "And so the fire burns low. They came as strangers. They leave as strangers, but slightly stronger ones. Thank you.",
    },

    gifts = {
        "Thank you for the {item}. In all my years, I have rarely seen such kindness between strangers.",
        "Thank you for the {item}. You expected nothing in return. The whole herd is impressed.",
        "Many thanks for the {item}. A truly magnificent example of a kind creature.",
        "Thank you for the {item}. I shall remember this at the watering hole.",
    },
    healthstones = {
        "Thank you for the {item}. With this small green stone, an ageing creature may yet see another spring.",
        "Many thanks for the {item}. The warlock, so often misunderstood, turns out to be a most caring animal.",
    },

    favours = {
        "Thank you for {favour}. In all my years, I have rarely seen such kindness.",
        "Thank you for {favour}. A magnificent act. The whole herd is impressed.",
        "Many thanks for {favour}. Without you, this documentary would be over.",
        "Thank you for {favour}. I shall remember this at the watering hole.",
    },
    lockpicks = {
        "Thank you for opening my {item}. Such nimble fingers. The rogue, at work in its natural habitat.",
        "Many thanks for opening my {item}. A rare sight: a rogue handing something back.",
    },

    dings = {
        "Congratulations, {name}, on level {level}. A flash of golden light, and there you stand. Remarkable.",
        "Congratulations to {name} on level {level}. Few creatures work so hard, and it has paid off.",
        "Well done, {name}. Before our very eyes, you have emerged at level {level}. Magnificent.",
        "Congratulations, {name}, fresh to level {level}. A long journey to your trainer now awaits.",
        "Congratulations to {name} on level {level}. The herd gathers round and makes the traditional call: 'grats'.",
        "Congratulations, {name}, on level {level}. After many long hours in the undergrowth, a triumph.",
        "Well done, {name}! Level {level}. Bathed in golden light, you are a truly splendid specimen.",
        "Congratulations, {name}, on level {level}. In the wild, this is cause for great celebration.",
        "Congratulations to {name} on level {level}. Your mother would be so proud, were she watching.",
        "Well done on level {level}, {name}. A whole new talent point. Choose wisely.",
        "And so the seasons turn. Congratulations, {name}, on level {level}. Onwards to new lands.",
        "Extraordinary! Congratulations, {name}, on level {level}. Our camera crew waited days to see this.",
        "Congratulations, {name}, on level {level}. Somewhere, a new pair of boots is now waiting for you.",
        "Well done, {name}. At level {level}, you stand a little taller, though the naked eye may not see it.",
        "Congratulations on level {level}, {name}. The golden light fades. The achievement remains.",
    },

    mydings = {
        "And so, at last, the narrator reaches level {level}. A proud day, and nobody filmed it.",
        "Level {level}. In all my years, I have never seen this creature up close. It appears to be me.",
        "A golden light surrounds me. I am level {level}. A nearby boar looks on, relieved to be left alone.",
        "I have reached level {level}. I shall mark the occasion as my kind always has, by sitting down to eat some conjured bread.",
        "Level {level}. The journey has been long, and much of it was spent running back to my own corpse.",
        "Here we see a rare sight: a narrator, level {level}, far from its natural habitat of the recording booth.",
        "Level {level}. Nature is not kind, but just occasionally it gives you one more point of stamina.",
        "I am level {level}. The squirrels remain unimpressed. I have tried telling them twice.",
    },

    welcomes = {
        "Welcome, {name}. A new arrival approaches the herd. It is sniffed, inspected, and accepted. Remarkable.",
        "We welcome {name} to the group. So far from home, and already wondering who the healer is.",
        "And here, at last, is {name}. Welcome. The herd is stronger now, or at the very least, larger.",
        "Welcome, {name}. The others watch closely, to see whether the newcomer stands in the fire.",
    },

    groupwelcomes = {
        "Welcome, everyone. Rarely do so many different species gather in one place without a fight. It will not last.",
        "Welcome to you all. The pack has formed. Now begins the ancient ritual of waiting for the mage to come back.",
        "A warm welcome to the whole group. They have never met. Within the hour, they will blame one another.",
    },

    places = {
        dungeon = {
            celebrations = {
                "Deep within {zone}, {boss} has fallen. The small pack celebrates, briefly forgetting who pulled the last pack.",
            },
            wipes = {
                "Here in {zone}, {boss} proves once more that nature does not forgive standing in red circles.",
            },
        },
        raid = {
            celebrations = {
                "An extraordinary migration. Dozens of adventurers entered {zone}, and somehow {boss} is the one lying down.",
            },
            wipes = {
                "The entire herd has perished before {boss} in {zone}. Now begins the long, silent walk back.",
            },
        },
        pvp = {
            celebrations = {
                "Across {zone}, {enemy} retreat into the undergrowth. Victory is celebrated with jumping on the spot.",
            },
            wipes = {
                "In {zone}, {enemy} prove swifter, fiercer, and marginally less distracted.",
            },
        },
        world = {
            celebrations = {
                "Out in the open wilds of {zone}, the pack triumphs, before scattering without a single goodbye.",
            },
        },
    },

    context = {
        loot = {
            "A rare {item} appears. Watch closely, as a group of adults pretends not to want it.",
        },
        dings = {
            "Congratulations, {name}. Before our very eyes, this splendid {class} has emerged at level {level}.",
        },
    },

    lateNight = {
        wipes = {
            "Long past midnight, the nocturnal gamer wipes once more. Scientists still cannot explain why it does not go to bed.",
        },
    },
})
