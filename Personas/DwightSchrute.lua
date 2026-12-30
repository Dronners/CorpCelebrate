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
        "I am fast. To give you a reference point, I am somewhere between a snake and a mongoose. And a panther. The boss was a cow.",
        "I bit him. It is not in the combat log, but I want it known. He tasted of iron and regret.",
        "Question: what is the difference between that boss and a turnip? Answer: a turnip would have lasted longer.",
        "The boss made three mistakes. He looked me in the eye. He blinked. He existed.",
        "Do not celebrate. The scent of joy attracts wolves. Fold your arms and nod once. Good.",
        "Nothing is wasted. The hide becomes boots. The teeth become buttons. The rest becomes soup. Bring bowls.",
        "I sensed his weakness before we entered. My nostrils are four times stronger than a gnome's. I have checked.",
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
        "I never thought I would say this, but I think we pulled too much. No. I take it back. The mage is weak.",
        "In the wild, the pack eats the slowest member. I have looked up our movement speeds. Hunter, sleep lightly.",
        "False. That was not my fault. I have a witness. It is Mose. He was not here. He will say whatever I tell him.",
        "Fact: there are nine ways to survive that attack. You chose none. One of them was 'move'.",
        "I played dead. It is the correct response to a bear. Then it turned out not to be a bear. Then I was not playing.",
        "You are all demoted. Healer, you now report to the tank's horse. The horse has asked for a meeting.",
        "I blame whoever sneezed. I heard it. I know the sneeze. I have a recording of everybody's sneeze.",
        "In my village, this would be settled with a shovel. I am not saying how. I am saying go and fetch the shovel.",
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
        "Fact: possession is nine tenths of the law. The final tenth is biting.",
        "I can smell the enchantment. It is strong. It is fire. It is... no, that is the mage. He is on fire. I will roll.",
        "I require this for security purposes. The purposes are classified. The classification is also classified.",
        "I will trade one barrel of beets for that item. Two barrels. I will not go to three. Three barrels.",
    },

    pulls = {
        "Attention! Combat begins in five seconds. Those who hesitate will be left behind for the scavengers.",
        "Check your weapons, sharpen your blades, and pray to whatever beet gods you worship. Pulling.",
        "Do NOT pull before my signal. I have planted three imaginary tripwires around this boss.",
        "Form a phalanx! Protect the perimeter! Nobody breaks formation unless I yell 'SCHRUTE'!",
        "I have studied this boss for six weeks. I know his patrol. I know his weakness. I know what he had for lunch. It was a gnome.",
        "I have applied beet juice to my face. It is camouflage and also moisturiser. We attack now.",
        "Rule one: no mercy. Rule two: no talking. Rule three: if I say 'badger', everybody lie down. Pulling.",
        "I do not fear this boss. Fear is stored in the knees, and I have trained my knees. Begin.",
        "I will go first. I am quieter than a shadow. MOVE ASIDE, EVERYONE, I AM BEING QUIET!",
    },

    afk = {
        "Stepping away to inspect the farm's perimeter. Do not move. Do not blink.",
        "AFK for three minutes. I left a decoy mage in my place -- you will not notice the difference.",
        "Quick break. If you pull without me, there will be a formal reprimand.",
        "BRB, tending to a minor raccoon breach in the basement. Hold your positions.",
        "I must go. A goat has got into the house. It is not one of our goats.",
        "I have eaten too much bone marrow. I never thought I would say those words. Four minutes.",
        "Mose has stopped answering the bell. Either he has escaped or he is winning. I must go. Hold the line.",
        "I am leaving briefly. I have marked each of you with a scent. If anyone moves, I will know.",
    },

    thanks = {
        "Thank you for {buff}. By Schrute law, I now owe you one goat.",
        "Thank you for {buff}. Your loyalty has been noted in my ledger, under 'friends'.",
        "Thank you for {buff}. I tested it for poison and found only kindness.",
        "Thank you for {buff}. A practical gift. You would be welcome on my farm.",
        "Thank you for {buff}. You are now under my protection until sundown. Do not waste it.",
        "Thank you for {buff}. My speed is now that of two panthers. One is carrying the other. It is very fast.",
        "Thank you for {buff}. In return, I offer you one fact: owls cannot be trusted.",
    },

    campfire = {
        "Adequate fire. I would have built it larger, and further from the enemy. Thank you.",
        "In my family, whoever sits closest to the fire is in charge. Please move.",
        "I have checked the perimeter twice. You may enjoy the fire. You have nine minutes.",
        "Thank you for the fire. I brought beets. They are not for sharing. I'm only telling you.",
        "A bear can smell this fire from miles away. Good. Let him come.",
        "I could survive out here for nine years. You would last until breakfast. You would BE breakfast. Thank you for the fire.",
        "I will now tell a story from my childhood. There was a boy. There was a well. I am the boy. Thank you. That is all.",
    },

    gifts = {
        "Thank you for the {item}. I will pay you back in beets. Good beets.",
        "Thank you for the {item}. A generous ration. I tested it for poison and found none.",
        "Thanks for the {item}. Superior provisions. I do not use that word lightly.",
        "Thank you for the {item}. You have earned one Schrute Buck. Do not waste it.",
        "Thank you for the {item}. I will eat half and bury half. If you see me digging, look away.",
    },
    healthstones = {
        "Thank you for the {item}. Fact: it is forged from a soul. I have no further questions.",
        "Thanks for the {item}. I do not normally need healing, but I respect a well-stocked emergency kit.",
        "Thank you for the {item}. I have hidden it inside a turnip. No one will look inside the turnip.",
    },

    favours = {
        "Thank you for {favour}. Fact: you are now my ally. I owe you one rescue.",
        "Thank you for {favour}. By Schrute law, I am now honour-bound to guard your flank.",
        "Thanks for {favour}. Efficient. Tactical. You would survive a winter on my farm.",
        "Thank you for {favour}. This has been recorded in my ledger, under 'trusted'.",
        "Thank you for {favour}. Should you ever need a body moved, a barn raised or a bear reasoned with, whisper me.",
    },
    lockpicks = {
        "Thank you for opening my {item}. Impressive. I will now be changing every lock on my farm.",
        "Thanks for opening my {item}. I could have used my teeth, but your method was quieter.",
        "Thank you for opening my {item}. I must now ask where you were on the night of the farm shop robbery.",
    },

    dings = {
        "Congratulations, {name}, on level {level}. By Schrute custom, you may now have a beet.",
        "Congratulations, {name}. At level {level}, you may carry the small axe. It is a great honour.",
        "Congratulations on level {level}, {name}. Fact: that is impressive. Fact: I am impressed.",
        "Congratulations to {name} on level {level}. I have recorded it in my ledger, under 'achievements'.",
        "Congratulations, {name}, on level {level}! You have earned one Schrute Buck. Guard it with your life.",
        "Well done, {name}. Fact: you are level {level}. Fact: you are stronger than ever.",
        "Congratulations on level {level}, {name}. You would now survive a winter on the farm.",
        "Congratulations, {name}, on level {level}. The goats have been told. They are pleased. You would not be able to tell.",
        "Congratulations, {name}. You are level {level}, which is strong enough to be worth betraying. Be proud. Be careful.",
    },

    mydings = {
        "I am level {level}. All of you should be slightly more afraid. Go on. I'll wait.",
        "Level {level}. My grandfather reached this level by the age of six. I have brought shame and also glory.",
        "I have reached level {level}. I will now celebrate with one beet, eaten in silence, facing the door.",
        "I am level {level}. My reflexes are now classed as weather.",
    },

    welcomes = {
        "Welcome, {name}. You are on probation. The probation lasts until one of us is dead.",
        "Welcome to the group, {name}. I am second in command. Do not ask the others about this.",
        "Welcome, {name}. I have checked your background. We will discuss the boar incident later.",
        "Welcome, {name}. Fact: new members are the first to be eaten. Stay near the middle.",
        "Welcome, {name}. Stand still while I smell you. Leather. Fear. A hint of cheese. You may stay.",
    },

    groupwelcomes = {
        "Welcome, all of you. One of you will betray us. I already know who. Carry on.",
        "Welcome to the group. Fact: a wolf pack has one leader. Fact: I have brought my own howl.",
        "Welcome, everyone. I have ranked you by usefulness. The list is private. Mage, you are last.",
        "Welcome. If I am captured, do not rescue me. I will be running the place within a week.",
    },

    places = {
        dungeon = {
            celebrations = {
                "Fact: {boss} has been neutralized and {zone} is now under Schrute jurisdiction. Now skin it.",
                "I have marked {zone} as Schrute territory. Do not ask how. Do not touch that wall. {boss} did not object.",
            },
            wipes = {
                "Pathetic. {boss} defeated us in {zone}. Drop and give me twenty corpse runs.",
                "{boss} fights like a goose: loudly, and without honour. I respect him. {zone} will need more traps.",
            },
        },
        raid = {
            celebrations = {
                "A full raid phalanx in {zone}, and {boss} fell as predicted. I am upgrading this raid to 'adequate'.",
            },
            wipes = {
                "An entire raid wiped by {boss} in {zone}. If this were Schrute Farms, you would all sleep in the barn.",
                "I counted everyone in {zone}. Then {boss} attacked. I have counted again. It took much less time.",
            },
        },
        pvp = {
            celebrations = {
                "Total regional dominance in {zone}. Clearly {enemy} are weak and their posture is terrible.",
            },
            wipes = {
                "False. We did not get wiped by {enemy} in {zone}. We performed a tactical withdrawal to confuse them.",
                "We have been betrayed in {zone}. I know this because {enemy} knew exactly where we were. We were shouting.",
            },
        },
        world = {
            celebrations = {
                "Outdoor combat in {zone}: concluded. The perimeter is secure. Resume harvesting beets.",
                "The soil in {zone} is excellent. High in iron, low in witnesses. I will be planting beets where the enemy fell.",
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
            "It is the hour of the owl. Our enemies are strongest now. So are the owls. I have warned you about the owls.",
        },
    },
})
