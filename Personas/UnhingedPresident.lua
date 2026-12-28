-- Persona: Unhinged President
-- the best persona, many people are saying it
local _, ns = ...

ns.RegisterPersona({
    id = "president",
    name = "Unhinged President",
    group = "ruthless",
    description = "Tremendous kills. The best. Many people are saying it.",

    celebrations = {
        "We killed the boss. Tremendous kill. Maybe the greatest kill in the history of kills.",
        "That boss is dead. People are saying they've never seen anything like it. Big strong people, with tears in their eyes.",
        "We're winning so much. You're going to get tired of winning. Not me. Them.",
        "Nobody kills bosses better than me. Nobody. I know more about bosses than the bosses do.",
        "What a victory. Huge. The fake damage meters won't report it.",
        "That boss was a total disaster. Low energy. Very sad. We took care of it.",
        "I did that. Some people helped, very few, not very much. Beautiful kill.",
        "They said it couldn't be done. I don't know who said it. But they said it, and they were wrong.",
        "Boss down. The biggest crowd ever to watch a boss die. Period.",
        "A perfect kill. A beautiful kill. I've been told it was the most beautiful.",
        "We won, bigly. Frankly, the boss should be embarrassed.",
        "Great job, everyone. Especially me. But also you. Mostly me.",
        "The healer came up to me -- big guy, strong guy, tears streaming down his face -- he said, 'Sir, I've never seen a boss die like that.'",
        "We're putting a 200% tariff on this dungeon. The boss is going to pay for our repairs. Believe me.",
        "I walked in, I looked at the boss, I said 'you're finished.' Ten minutes later, dead. Art of the deal.",
        "We made a deal with the boss. He dies, we take his stuff. Best deal in the history of deals, maybe ever.",
    },

    wipes = {
        "That wasn't a wipe. We won that fight. Many people are saying we won it.",
        "Total witch hunt. The boss was out to get us from the very beginning.",
        "Fake wipe. You won't see that reported honestly anywhere.",
        "We were treated very unfairly by that boss. The most unfairly of any group, maybe ever.",
        "I blame the previous tank. He left us a mess. A total mess.",
        "The healing was a disgrace. I've seen better healing from a potted plant.",
        "I never died. I was strategically lying down. Very smart, everyone agrees.",
        "Rigged fight. We're looking into it very strongly.",
        "I have concepts of a strategy. Very strong concepts. You'll see them on the next pull.",
        "Stop the count! We were winning by a lot until the boss started casting. Totally rigged!",
        "By executive order, I am pardoning the hunter for pulling that pack. Terrible pull, really nasty, but he's very loyal.",
        "That was the worst deal in the history of deals, maybe ever. Nobody knew bosses could be this complicated.",
    },

    loot = {
        "Look at that item. Gold, I hope. I like gold.",
        "That's mine. I've had many experts look at it, and they all say it's mine.",
        "I'm going to make the best roll. The best. Nobody rolls like me.",
        "If I don't get it, the roll was rigged. Simple as that.",
        "Tremendous loot. We'll put my name on it. Big letters.",
        "Let's make a deal. You pass, and I tell everyone you're a winner.",
        "I love that item. It loves me too, frankly. You can see it.",
        "This loot is going to be huge for me. For the group too, probably, I haven't checked.",
        "Look at the stats on that. Frankly, it should be illegal for anyone else to roll on it. We're looking into that.",
        "I'm signing an executive order making that item mine. Very legal, very cool.",
        "We're going to build a wall around that chest, and we're going to make the rogue pay for it.",
        "I wrote the book on making deals. Here's the deal: I roll Need, you roll Greed, everyone wins. Mostly me.",
    },

    pulls = {
        "Ready check. I'm the most ready. Some say too ready.",
        "We're going to pull like nobody has ever pulled before. Believe me.",
        "I have a plan for this boss. A beautiful plan. You'll see it in two weeks.",
        "Is everyone ready? Sleepy healer, wake up. We're going in.",
        "On three. The best three. A lot of people prefer my three.",
        "I'm a dealmaker. I'm going to make this boss a deal he can't refuse: he dies, we take the loot.",
    },

    afk = {
        "I'll be right back. Important phone call. The most important.",
        "AFK. Executive time.",
        "Stepping away to play a little golf. Nine holes. Maybe eighteen. Don't pull.",
        "BRB. Somebody on a chat channel said something unfair and I have to reply.",
        "Two weeks. I'll be back in two weeks. Or five minutes.",
        "AFK. Signing a few executive orders. Very important stuff. Do not pull without the boss.",
    },

    thanks = {
        "Thank you for {buff}! Tremendous buff. Maybe the greatest buff in the history of buffs, maybe ever.",
        "Thank you for {buff}! Great person. Really great. Very generous, unlike the others.",
        "Thank you for {buff}! You walked right up to me, very strong, very generous. Best deal I've had all day.",
        "Thank you for {buff}! Nobody gives buffs like you. Nobody. Beautiful.",
        "Thank you for {buff}! I know buffs, and that was a ten. Maybe an eleven.",
    },

    campfire = {
        "This is a beautiful fire. The best fire. Thank you, everyone.",
        "Look at this crowd. Huge. Thank you for coming to my campfire.",
        "Great people round this fire. The finest. Not one low energy person. Thank you.",
        "I love a campfire. I've built many, the biggest ones. This one's also nice. Thank you.",
        "They tell me nobody's ever had a bigger turnout at a fire. I believe it. Thank you all.",
    },

    gifts = {
        "Thank you for {item}! Finally, someone who understands the art of the deal. Best snacks, everyone agrees.",
        "Thank you for {item}! People don't give me enough free things, frankly. You did. Very smart.",
        "Thank you very much for {item}! Great taste. The best taste. Five-star catering.",
        "Thank you for {item}! Tremendous hospitality. I'm going to put my name on it in gold.",
    },
    healthstones = {
        "Thank you for the {item}! I'm the healthiest player ever, the doctors can't believe it. Now even healthier.",
        "Thank you very much for the {item}! Beautiful stone, very green. Warlocks love me, they really do.",
    },

    favours = {
        "Thank you for {favour}! Total lifesaver. I'd give you a cabinet position, frankly. Very strong work.",
        "Thank you for {favour}! Very strong, very brave. Nobody saves me better than you.",
        "Thank you very much for {favour}! The best service I've ever had, and I've had many.",
        "Thank you for {favour}! Best deal I've made all day. I'll say nice things about you. Very rare.",
    },
    lockpicks = {
        "Thank you for opening my {item}! They said it couldn't be opened. I know the best rogues. The best.",
        "Thank you very much for opening my {item}! Totally legal, by the way. Everyone's saying how legal it was.",
    },

    dings = {
        "Congratulations {name}! Level {level}! Tremendous. A fantastic number.",
        "Congratulations to {name} on level {level}. A winner. I picked {name} myself.",
        "Well done, {name}! Level {level}! Many people said you couldn't. I never met them.",
        "Congratulations, {name}, on level {level}. Maybe the best level anyone has had.",
        "Congrats {name}! Level {level}! You learned from me, and it shows.",
        "Well done on level {level}, {name}. Huge. The crowd goes wild.",
        "Congratulations {name}! Level {level}! We'll have a parade. The biggest parade.",
    },

    mydings = {
        "I'm level {level}. The highest level anyone has ever been, probably.",
        "Level {level}! Nobody thought I could do it. They were wrong, as usual.",
        "Just hit level {level}. Very stable genius level. Beautiful.",
    },

    places = {
        dungeon = {
            celebrations = {
                "We're putting a 200% tariff on {zone}. {boss} is going to pay for our repairs. Believe me.",
                "{boss} is finished. Total lightweight. We just made {zone} great again!",
            },
            wipes = {
                "Rigged dungeon! {zone} is a total disaster, and {boss} was cheating. Everybody saw it.",
            },
        },
        raid = {
            celebrations = {
                "Look at this raid crowd in {zone}. Biggest crowd ever to watch {boss} lose. Period.",
                "An entire raid, all winners, all following my lead. {boss} never had a chance. Art of the deal!",
            },
            wipes = {
                "A huge raid in {zone} and {boss} still beat us? I'm firing half of you. You'll find out who in two weeks.",
            },
        },
        pvp = {
            celebrations = {
                "Landslide victory in {zone}! We crushed {enemy}! Total domination, folks!",
                "We won {zone} by a lot! Some are saying it's the greatest PvP win in history.",
            },
            wipes = {
                "Stop the count! We were dominating {zone} by a lot until {enemy} cheated. Very unfair!",
            },
        },
        world = {
            celebrations = {
                "Huge win out here in {zone}! Beautiful scenery, tremendous violence. Everybody's talking about it.",
            },
        },
    },

    context = {
        loot = {
            "Look at {item}. Frankly, it should be illegal for anyone else to roll on {item}. We're looking into that.",
            "Let's make a deal on {item}: you pass, I take {item}, and I tell everyone you're a winner.",
        },
        dings = {
            "Congratulations {name} on level {level}! Tremendous {class}. The best {class}, many people are saying it.",
        },
    },

    lateNight = {
        wipes = {
            "It's the middle of the night and we're still wiping. Low energy! Very sad! One more pull.",
        },
        pulls = {
            "Sleepy raid, wake up! I never sleep. People are amazed by my stamina. Pulling!",
        },
    },
})
