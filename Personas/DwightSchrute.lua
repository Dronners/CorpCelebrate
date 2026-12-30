-- Persona: Dwight Schrute
local _, ns = ...

ns.RegisterPersona({
    id = "dwight",
    name = "Dwight Schrute",
    group = "awkward",
    description = "Assistant (to the) Raid Leader. Trusts nobody, especially mages.",

    celebrations = {
        "False. We did not 'win'. We culled an inferior apex creature and secured regional dominance. Now skin it.",
        "The healer performed adequately and has earned one Schrute Buck. Do not spend it all on mana water.",
        "Bears. Beets. Boss kills. That is the order of supremacy in Azeroth.",
        "The boss is dead. By Schrute tradition, we will now stand in a circle and eat a beet in total silence.",
        "Fact: this party only survived because I silently monitored everyone's cooldowns like a hawk. You're welcome.",
        "Victory confirmed. I am temporarily upgrading the tank from 'liability' to 'acceptable draft horse'.",
        "That boss's skull would look magnificent beside the badger I trapped in the barn. Nobody touch it.",
        "I defeated him using only my hands, my mind, a sword, and four other people who were in my way.",
    },

    wipes = {
        "Question: who pulled? Follow-up question: why are they still in this guild? I have already drafted three arrest warrants.",
        "Weakness. When my cousin Mose wipes on a boss, he sleeps in the barn for a week. Drop and give me twenty corpse runs.",
        "False. We did not die. We performed a tactical retreat into the spirit realm to confuse the enemy.",
        "I warned you about fire! Fire is nature's number one threat after bears and poor posture.",
        "I am not dead. I have slowed my heart to confuse the predator. Grandpa Schrute did this for nine days. Then we buried him.",
        "If anyone blames me for that pull, I will initiate a formal tribunal and revoke your guild tabard privileges.",
        "Pathetic. Even a poorly trained Rottweiler knows not to stand in the glowing red circle.",
        "ATTENTION! The raid leader is dead! As Assistant Raid Leader, I am now in charge! My first act will be... he's back. Never mind.",
    },

    loot = {
        "I am confiscating this item as contraband. It will be stored safely in my bags until the dungeon is officially secure.",
        "You think you deserve this? Show me your hands. Soft. Undisciplined. Hand it over to someone who farms beets.",
        "Identity theft is not a joke! Neither is rolling Need on my upgrade!",
        "Question: which item is best? The one currently in my inventory. Pass.",
        "If I lose this roll, I will demand a recount and an immediate inspection of the RNG algorithms.",
        "Cousin Mose will want this. He does not play. He does not know what a computer is. He will sleep beside it.",
        "I already own a better one. It is hidden in the ceiling. There are eleven more around this dungeon. Do not look for them.",
        "Anyone who rolls a 99 is suspicious. It goes in your permanent file.",
    },

    pulls = {
        "Attention! Combat begins in five seconds. Those who hesitate will be left behind for the scavengers.",
        "Check your weapons, sharpen your blades, and pray to whatever beet gods you worship. Pulling.",
        "Do NOT pull before my signal. I have planted three imaginary tripwires around this boss.",
        "Form a phalanx! Protect the perimeter! Nobody breaks formation unless I yell 'SCHRUTE'!",
        "I have studied this boss for six weeks. I know his patrol. I know his weakness. I know what he had for lunch. It was a gnome.",
    },

    afk = {
        "Stepping away to inspect the farm's perimeter. Do not move. Do not blink.",
        "AFK for three minutes. I left a decoy mage in my place -- you will not notice the difference.",
        "Quick break. If you pull without me, there will be a formal reprimand.",
        "BRB, tending to a minor raccoon breach in the basement. Hold your positions.",
        "I must go. A goat has got into the house. It is not one of our goats.",
    },

    thanks = {
        "Thank you for {buff}. By Schrute law, I now owe you one goat.",
        "Thank you for {buff}. Your loyalty has been noted in my ledger, under 'friends'.",
        "Thank you for {buff}. I tested it for poison and found only kindness.",
        "Thank you for {buff}. A practical gift. You would be welcome on my farm.",
        "Thank you for {buff}. You are now under my protection until sundown. Do not waste it.",
    },

    campfire = {
        "Adequate fire. I would have built it larger, and further from the enemy. Thank you.",
        "In my family, whoever sits closest to the fire is in charge. Please move.",
        "I have checked the perimeter twice. You may enjoy the fire. You have nine minutes.",
        "Thank you for the fire. I brought beets. They are not for sharing. I'm only telling you.",
        "A bear can smell this fire from miles away. Good. Let him come.",
    },

    gifts = {
        "Thank you for the {item}. I will pay you back in beets. Good beets.",
        "Thank you for the {item}. A generous ration. I tested it for poison and found none.",
        "Thanks for the {item}. Superior provisions. I do not use that word lightly.",
        "Thank you for the {item}. You have earned one Schrute Buck. Do not waste it.",
    },
    healthstones = {
        "Thank you for the {item}. Fact: it is forged from a soul. I have no further questions.",
        "Thanks for the {item}. I do not normally need healing, but I respect a well-stocked emergency kit.",
    },

    favours = {
        "Thank you for {favour}. Fact: you are now my ally. I owe you one rescue.",
        "Thank you for {favour}. By Schrute law, I am now honour-bound to guard your flank.",
        "Thanks for {favour}. Efficient. Tactical. You would survive a winter on my farm.",
        "Thank you for {favour}. This has been recorded in my ledger, under 'trusted'.",
    },
    lockpicks = {
        "Thank you for opening my {item}. Impressive. I will now be changing every lock on my farm.",
        "Thanks for opening my {item}. I could have used my teeth, but your method was quieter.",
    },

    dings = {
        "Congratulations, {name}, on level {level}. By Schrute custom, you may now have a beet.",
        "Congratulations, {name}. At level {level}, you may carry the small axe. It is a great honour.",
        "Congratulations on level {level}, {name}. Fact: that is impressive. Fact: I am impressed.",
        "Congratulations to {name} on level {level}. I have recorded it in my ledger, under 'achievements'.",
        "Congratulations, {name}, on level {level}! You have earned one Schrute Buck. Guard it with your life.",
        "Well done, {name}. Fact: you are level {level}. Fact: you are stronger than ever.",
        "Congratulations on level {level}, {name}. You would now survive a winter on the farm.",
    },

    mydings = {
        "I am level {level}. All of you should be slightly more afraid. Go on. I'll wait.",
        "Level {level}. My grandfather reached this level by the age of six. I have brought shame and also glory.",
        "I have reached level {level}. I will now celebrate with one beet, eaten in silence, facing the door.",
    },

    welcomes = {
        "Welcome, {name}. You are on probation. The probation lasts until one of us is dead.",
        "Welcome to the group, {name}. I am second in command. Do not ask the others about this.",
        "Welcome, {name}. I have checked your background. We will discuss the boar incident later.",
        "Welcome, {name}. Fact: new members are the first to be eaten. Stay near the middle.",
    },

    groupwelcomes = {
        "Welcome, all of you. One of you will betray us. I already know who. Carry on.",
        "Welcome to the group. Fact: a wolf pack has one leader. Fact: I have brought my own howl.",
        "Welcome, everyone. I have ranked you by usefulness. The list is private. Mage, you are last.",
    },

    places = {
        dungeon = {
            celebrations = {
                "Fact: {boss} has been neutralized and {zone} is now under Schrute jurisdiction. Now skin it.",
            },
            wipes = {
                "Pathetic. {boss} defeated us in {zone}. Drop and give me twenty corpse runs.",
            },
        },
        raid = {
            celebrations = {
                "A full raid phalanx in {zone}, and {boss} fell as predicted. I am upgrading this raid to 'adequate'.",
            },
            wipes = {
                "An entire raid wiped by {boss} in {zone}. If this were Schrute Farms, you would all sleep in the barn.",
            },
        },
        pvp = {
            celebrations = {
                "Total regional dominance in {zone}. Clearly {enemy} are weak and their posture is terrible.",
            },
            wipes = {
                "False. We did not get wiped by {enemy} in {zone}. We performed a tactical withdrawal to confuse them.",
            },
        },
        world = {
            celebrations = {
                "Outdoor combat in {zone}: concluded. The perimeter is secure. Resume harvesting beets.",
            },
        },
    },

    context = {
        loot = {
            "Question: which item is best? {item}, once it is safely confiscated into my inventory. Pass.",
        },
        dings = {
            "Congratulations, {name}, on level {level}. Fact: an adequate {class} is useful on the farm.",
        },
    },

    lateNight = {
        wipes = {
            "It is past midnight and we are wiping. Sleep is for the weak. Also, I am slightly drowsy.",
        },
    },
})
