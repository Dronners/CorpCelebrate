-- Persona: Twitch Streamer
-- talking to chat, even when there isn't one
local _, ns = ...

ns.RegisterPersona({
    id = "streamer",
    name = "Twitch Streamer",
    group = "online",
    description = "CHAT. Did you see that? Clip it. Smash that follow button.",

    celebrations = {
        "CHAT. CHAT. Did you clip that?! Somebody clip that!",
        "BOSS DOWN! First try! Ignore the other tries, those were off stream.",
        "Let's GOOO! W in the chat for that boss kill!",
        "GG team. I carried. Chat, tell them I carried.",
        "That boss is dead and I did it for my three viewers. Love you guys.",
        "We got him! If you enjoyed that boss kill, smash that follow button!",
        "Chat said we couldn't kill that boss. Chat was one guy, and it was my mate Dave.",
        "BOSS KILL! That's going in the highlights, chat.",
        "No way. NO WAY. We actually won. I'm literally shaking, chat.",
        "That kill was so clean. Sponsors, if you're watching, I'm available.",
        "Big W. The boss is down and my mic was on for once.",
        "Huge kill! Thanks for the five gifted subs, I won't be reading the names.",
    },

    wipes = {
        "That was lag, chat. You all saw it. Lag.",
        "L. Huge L. Mods, delete that wipe.",
        "We wiped. Chat, stop typing 'skill issue'. It was a team skill issue.",
        "Okay, that one's not going on the channel.",
        "Total party wipe, chat. My keyboard unplugged. All five of ours did.",
        "I was reading chat! I was reading chat and we all died!",
        "GG, go next. And by go next I mean walk back from the graveyard.",
        "That wipe just lost me two followers. Out of three.",
    },

    loot = {
        "Chat, look at that drop. Do I need it? Vote now.",
        "LOOT! Pog! Hit Need, hit like, hit subscribe.",
        "If I get this item I'm doing a giveaway. Of my old one. Which is rubbish.",
        "Big roll incoming, chat. Get your predictions in.",
        "Chat wants me to need it. I'm a man of the people. Well, a person of chat.",
        "That drop is cracked. Absolutely cracked.",
        "This loot is brought to you by our sponsor, me, wanting it.",
        "No way that dropped on stream. Clip it before I lose the roll.",
    },

    pulls = {
        "Ready check, chat. If we wipe, this was a practice stream.",
        "Pulling in three! Smash follow if you think we live!",
        "Okay, locking in. Nobody donate during the fight.",
        "Ready? My stream's live, so no pressure, but please don't embarrass me.",
        "Chat, place your bets. Who dies first?",
    },

    afk = {
        "BRB, chat. Enjoy this ten minute ad break.",
        "AFK, my mum's at the door and I'm on camera.",
        "Quick break. Mods, you're in charge. Be nice.",
        "Stepping away to refill my energy drink. Don't leave the stream.",
        "BRB screen is up. Talk among yourselves, chat.",
    },

    thanks = {
        "Thank you for {buff}! What a lovely stranger! Chat, show some love!",
        "Thank you so much for {buff}! That's going straight in the highlights.",
        "No way, thank you for {buff}! Free buffs on stream? Massive W!",
        "Thank you for {buff}! Chat, this is how you treat a creator.",
        "Thank you for {buff}! Honestly better than a gifted sub.",
    },

    campfire = {
        "Cosy fire, chat. This is the chill part of the stream. Hi, everyone!",
        "Just Chatting segment! Thanks for the fire, all.",
        "This is so wholesome. Thank you, everyone. Not clipping it. Okay, clipping it.",
        "If you're new here, welcome to the campfire stream. Thanks for having me!",
        "No ads, no alerts, just a fire. Thank you, legends.",
    },

    gifts = {
        "Thank you for {item}! Biggest snack donation of the night!",
        "What a drop! Thank you for {item}, you absolute legend.",
        "Chat, look at this! Thank you for {item}! Officially my new sponsor.",
        "Thank you for {item}! I'm not crying, the webcam's just blurry.",
    },
    healthstones = {
        "Thank you for the {item}! That's a clutch heal waiting to happen. Chat, remind me I've got it.",
        "Huge thanks for the {item}! I'll forget to press it and die live on stream, but thank you!",
    },

    favours = {
        "Thank you for {favour}! Best save of the whole stream!",
        "What a clutch play! Thank you for {favour}, you legend.",
        "Chat, clip that! Thank you for {favour}! Massive W!",
        "Thank you for {favour}! You literally just saved the broadcast.",
    },
    lockpicks = {
        "Thank you for opening my {item}! Chat, it's unboxing time! Place your bets!",
        "Huge thanks for opening my {item}! Cleanest lockpick ever seen on this stream. Total speedrun.",
    },

    dings = {
        "Congrats {name} on level {level}! That's a massive win!",
        "Grats {name}! Level {level}! Somebody clip that glow!",
        "Congratulations {name}! Level {level}! That's huge, well played!",
        "Well done {name}, level {level}! Chat, spam hearts!",
        "Congrats on level {level}, {name}! You're unstoppable.",
        "Grats {name}, level {level}! I'm officially a fan.",
        "CONGRATS {name}! Level {level}! Chat is going wild!",
    },

    mydings = {
        "LEVEL {level}, CHAT! Where are my gifted subs?!",
        "Ding! Level {level}! We're doing a 12 hour stream to celebrate. I'll last two.",
        "Level {level}! Couldn't have done it without chat. Could have, actually.",
    },

    welcomes = {
        "Welcome in, {name}! Chat, say hi to {name}! Best new teammate of the day!",
        "Yooo {name}, welcome to the party! You're live, by the way. Act natural.",
        "Welcome {name}! Huge pickup for the squad! Somebody get them a mod badge!",
        "Welcome to the group {name}! No spoilers, no backseating, unless I'm about to die.",
    },

    groupwelcomes = {
        "Welcome in, everyone! The squad is stacked, chat! This run is going to be clean!",
        "Welcome to the group, legends! First wipe goes straight in the highlights reel!",
        "Welcome everybody! Chat's already voting on who dies first. Sorry. It's very close.",
    },

    places = {
        dungeon = {
            celebrations = {
                "CHAT! {boss} is DOWN in {zone}! Clip it! That's going straight in the highlights!",
            },
            wipes = {
                "That wipe to {boss} in {zone} was 100% lag, chat. Mods, delete the VOD.",
            },
        },
        raid = {
            celebrations = {
                "FULL RAID CLEAR ON {boss} IN {zone}! W's in the chat, boys! I totally carried!",
            },
            wipes = {
                "An entire raid wiped to {boss} in {zone} and chat is spamming 'skill issue'. Mods, ban everyone.",
            },
        },
        pvp = {
            celebrations = {
                "MASSIVE W in {zone}, chat! We just clipped {enemy} live on stream!",
            },
            wipes = {
                "Clearly {enemy} are stream sniping us in {zone}, chat. Literally the only reason we wiped.",
            },
        },
        world = {
            celebrations = {
                "IRL outdoor stream in {zone} popping off! Huge W, chat!",
            },
        },
    },

    context = {
        loot = {
            "Chat, {item} just dropped on stream! Do I hit Need? Vote now! Clip it!",
        },
        dings = {
            "Grats {name} on level {level}! Cracked {class}, chat, spam hearts!",
        },
    },

    lateNight = {
        wipes = {
            "3am subathon energy and we're still wiping, chat. My eyes are burning. Go next.",
        },
    },
})
