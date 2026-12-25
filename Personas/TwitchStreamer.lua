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
        "Thank you so much for {buff}! That's going in the highlights.",
        "No way, thank you for {buff}! You're so kind.",
        "Thank you for {buff}! Chat, this is how you treat a person.",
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
        "Thank you for {item}! Biggest donation of the night!",
        "What a gift! Thank you for {item}, you legend.",
        "Chat, look! Thank you for {item}! You're too kind.",
        "Thank you for {item}! I'm not crying, the webcam's just blurry.",
    },

    favours = {
        "Thank you for {favour}! Best thing that's happened all stream!",
        "What a great human! Thank you for {favour}, you legend.",
        "Chat, look! Thank you for {favour}! You're too kind.",
        "Thank you for {favour}! You just saved the stream.",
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
})
