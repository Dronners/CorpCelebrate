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
        "One of the herd will win the loot. The others will show their respect with a single, joyless cry: 'grats'.",
        "Here we witness the greed roll, one of nature's quietest disappointments.",
        "This item will be worn with pride for nine days, then shed, like a snakeskin, at the nearest vendor.",
        "The paladin circles the loot. Plate, cloth, a shield, a fishing rod. It has a use for all of them. It always has.",
        "The winner displays its new plumage at once, and stands very still, hoping someone will notice.",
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
        "And here, something rarely seen in the wild. A stranger gives {buff}, and asks for nothing. Extraordinary. Thank you.",
        "The stranger approaches, gives {buff}, and slips back into the long grass. Remarkable. Thank you.",
        "In all my years, I have seldom witnessed such generosity. {buff}, freely given. Thank you.",
        "{buff}. A small gesture. But to a creature as fragile as I am, it may mean survival. Thank you.",
        "It was thought that kindness had died out in these parts. Then you gave me {buff}. Thank you.",
    },

    campfire = {
        "At dusk, they gather around the warmth. Strangers, all of them. And not one will make eye contact.",
        "The fire is lit, and one by one they emerge from the undergrowth. Some have brought snacks.",
        "Here, natural rivals sit side by side in peace. It will last until somebody mentions loot.",
        "A newcomer approaches the group. Will it be accepted? It shuffles closer. Remarkable. Thank you.",
        "For one precious minute, the adventurer is perfectly still. I may never witness this again.",
        "The fire crackles. The mage stares into it. He could have made one himself, of course. But that is not the point.",
        "Observe the warrior at rest. Without an enemy to hit, he is not entirely sure what to do with his hands.",
        "The rogue has been here for some time. Nobody has noticed. That is how the rogue prefers it.",
        "The hunter has brought her bear. The others make room. They always make room.",
        "One of them has begun to dance. There is no music. Scientists have yet to explain this behaviour.",
        "A gnome settles close to the flames. From a distance, it is easily mistaken for luggage.",
        "Warmed and fed, the herd grows restless. Soon they will mount up and leave, without a single goodbye.",
        "And so the fire burns low. They came as strangers. They leave as strangers, but slightly stronger ones. Thank you.",
    },

    gifts = {
        "Thank you for the {item}. In all my years, I have rarely seen such kindness between strangers.",
        "Remarkable. A stranger offers {item}, expecting nothing. Thank you. The herd takes note.",
        "Many thanks for the {item}. In the wild, such generosity is unheard of. Here, it is simply a Tuesday.",
        "Thank you for the {item}. I shall remember this at the watering hole.",
    },

    favours = {
        "Thank you for {favour}. In all my years, I have rarely seen such kindness between creatures.",
        "Remarkable. A stranger offers {favour}, expecting nothing. Thank you. The herd takes note.",
        "Many thanks for {favour}. In the wild, such generosity is unheard of. Here, it is simply a Tuesday.",
        "Thank you for {favour}. I shall remember this at the watering hole.",
    },

    dings = {
        "A flash of golden light. And there stands {name}, now level {level}. Remarkable. The others pretend not to be jealous.",
        "After weeks of patient foraging, {name} has reached level {level}. Few creatures work so hard for one more point of stamina.",
        "And here, {name} sheds its old level and emerges at level {level}. The new one is still soft. It must be careful.",
        "Observe {name}, fresh to level {level}. It will now travel many miles to a trainer, only to find it has no money.",
        "{name} has reached level {level}. The herd gathers round. One by one, they make the traditional call: 'grats'.",
        "Here, in the undergrowth, {name} has been killing the same boar for some time. At last, level {level}. The boar's family will not celebrate.",
        "Watch closely. {name} pauses mid-battle, bathed in golden light. Level {level}. It is a display intended to attract a mate. It will not work.",
        "{name} has reached level {level}. In the wild, this is a dangerous moment. The creature believes it is now much stronger than it is.",
        "The young {name} is level {level}. Its mother would be proud, had it written home even once since leaving the starting zone.",
        "Level {level}. {name} immediately opens the talent tree and stares into it. Scientists believe it may remain there for several hours.",
        "And so the seasons turn. {name}, now level {level}, leaves behind the grey quests of youth and does not look back.",
        "Extraordinary footage. {name} reaching level {level}. Our camera crew waited eleven days in a bush for this.",
        "{name}, level {level}, performs the ancient ritual: it checks whether the new boots can be worn. They cannot. Not yet.",
        "At level {level}, {name} is now a little larger in spirit, though to the naked eye exactly the same size.",
        "The golden burst fades. {name} is level {level}, fully healed, and, against all advice, running straight back in.",
    },

    mydings = {
        "And so, at last, the narrator reaches level {level}. It was not supposed to interfere. It could not resist.",
        "Level {level}. In all my years, I have never seen this creature up close. It appears to be me.",
        "A golden light surrounds me. I am level {level}. A nearby boar looks on, relieved to be left alone.",
        "I have reached level {level}. I shall mark the occasion as my kind always has, by sitting down to eat some conjured bread.",
        "Level {level}. The journey has been long, and much of it was spent running back to my own corpse.",
        "Here we see a rare sight: a narrator, level {level}, far from its natural habitat of the recording booth.",
        "Level {level}. Nature is not kind, but just occasionally it gives you one more point of stamina.",
        "I am level {level}. The squirrels remain unimpressed. I have tried telling them twice.",
    },
})
