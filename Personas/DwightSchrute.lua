-- Persona: Dwight Schrute
local _, ns = ...

ns.RegisterPersona({
    id = "dwight",
    name = "Dwight Schrute",
    group = "awkward",
    description = "Assistant (to the) Raid Leader. Trusts nobody, especially mages.",

    celebrations = {
        "False. We did not 'win'. We culled an inferior apex creature and secured regional dominance. Now skin it.",
        "The healer performed adequately. She has earned one Schrute Buck. Do not spend it all on mana water.",
        "Bears. Beets. Boss kills. That is the order of supremacy in Azeroth.",
        "The boss is dead. By Schrute tradition, we must now bury him upright, facing the beets, and marry his sister.",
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
        "I am confiscating this weapon as contraband. It will be stored safely in my bags until the dungeon is officially secure.",
        "You think you deserve this trinket? Show me your hands. Soft. Undisciplined. Hand it over to someone who farms beets.",
        "Identity theft is not a joke, Jim! Neither is rolling Need on my upgrade!",
        "Question: which item is best? The one currently in my inventory. Pass.",
        "I lost the roll? Impossible. I demand a recount and an immediate inspection of the RNG algorithms.",
        "Cousin Mose will want this. He does not play. He does not know what a computer is. He will sleep beside it.",
        "I already own a better one. It is hidden in the ceiling. There are eleven more around this dungeon. Do not look for them.",
        "You rolled a 99? Suspicious. I am noting this in your permanent file.",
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
        "Quick break. If you pull without me, you will receive a full disadulation.",
        "BRB, tending to a minor raccoon breach in the basement. Hold your positions.",
        "I must go. A goat has got into the house. It is not one of our goats.",
    },

    thanks = {
        "You have given me {buff}. By Schrute law, I now owe you one goat. Thank you.",
        "Thank you for {buff}. I had everything under control. But your loyalty has been noted in the ledger.",
        "I have tested {buff} for poison. There was none. Thank you. You may approach.",
        "{buff}. A practical gift. Most people give candles. Thank you. You would survive a winter on the farm.",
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
        "Thank you for the {item}. I will pay you back in beets. Or in a favour. Or in fear.",
        "Fact: the {item} was appreciated. Thank you. You may now be known as a friend.",
        "Thanks for the {item}. It was acceptable. That is the highest praise I give.",
        "Thank you for the {item}. This is noted in my ledger, under 'allies'.",
    },

    favours = {
        "Thank you for {favour}. I will pay you back in beets. Or in a favour. Or in fear.",
        "Fact: {favour} was appreciated. Thank you. You may now be known as a friend.",
        "Thanks for {favour}. It was acceptable. That is the highest praise I give.",
        "Thank you for {favour}. This is noted in my ledger, under 'allies'.",
    },

    dings = {
        "{name} is now level {level}. Acceptable. By Schrute custom, you must now wrestle a cousin.",
        "Congratulations, {name}. At level {level}, you may carry the small axe. Not the large axe. Nobody has earned the large axe.",
        "Fact: {name} is level {level}. Fact: a bear is born stronger than that. But it is a good effort, for a person.",
        "I have recorded {name} as level {level} in my ledger, under 'threats'. That is a compliment.",
        "{name} has reached level {level}. You have earned one Schrute Buck. They are worth nothing. Guard it with your life.",
        "False: {name} was always strong. Fact: {name} is now level {level}, which is less weak.",
        "{name} is level {level}. I will adjust my plans for defeating them accordingly.",
    },

    mydings = {
        "I am level {level}. All of you should be slightly more afraid. Go on. I'll wait.",
        "Level {level}. My grandfather reached this level by the age of six. I have brought shame and also glory.",
        "I have reached level {level}. I will now celebrate with one beet, eaten in silence, facing the door.",
    },
})
