-- Persona: David Brent
local _, ns = ...

ns.RegisterPersona({
    id = "brent",
    name = "David Brent",
    group = "awkward",
    description = "A mate first, a boss second. Has brought his guitar.",

    celebrations = {
        "Brilliant. Didn't need to do anything, just created an environment where you could flourish. That's leadership, innit.",
        "People ask my secret. I say treat a party like a band. I'm the frontman, obviously. You lot are the roadies.",
        "Massive win. You know what this calls for? I've brought the guitar. Nobody leave.",
        "I'm not a boss, I'm a mate who happens to be in charge. A mate who just carried you through that, but a mate.",
        "Brilliant stuff. That's going straight into my motivational speaking circuit. Small fee. Very reasonable.",
        "Bit of a dance to celebrate? Don't worry, I've been told I move like a much younger man. By my mum.",
        "Some managers would take credit for that. Not me. I'll just mention it in my memoirs. Chapter one. And two.",
        "That's what happens when you mix business and pleasure. You get bleasure. Still workshopping it.",
        "Victory. Reminds me of when I was in a band. We were going to be massive. Anyway, loot's over there.",
        "Am I proud? Yes. Am I surprised? No. Because I trained you. Unofficially. Through osmosis.",
        "Easy, weren't it. Like shooting fish in a barrel. Actually, shouldn't say that. Big fan of fish. Do a lot of work for the aquarium.",
        "Not saying I carried, but if this raid was The Beatles, I'm Lennon, McCartney, and the manager. Tank's Ringo. Love Ringo.",
        "Great kill, lads. And ladies. And gnomes. Don't see height, me. Some of my best friends are tiny.",
    },

    wipes = {
        "Right, nobody panic. This is just like the time I nearly got a record deal. Close, but not quite. Character building.",
        "That's not a wipe, that's an icebreaker. Now we all know each other a bit better. In death.",
        "Ooh. Awkward. Right, let's laugh it off. Ha. Ha. I'm laughing. Why isn't anyone else laughing?",
        "Look, I'm not going to have a go at anyone. I'm a people person. I'll just look at the tank. Disappointed. Like a dad.",
        "Don't worry, I've been through worse. I once ran a training day for forty people with no flipchart.",
        "Life's a rollercoaster, innit. Sometimes you're up, sometimes you're a ghost running back through Westfall.",
        "I'm not blaming anyone. But if this was a pub quiz, the healer would be the round we lost.",
        "No, look, I'm cool. I'm just going to play a little song while we run back. It's called Respawn. I wrote it.",
        "Some people would call that a failure. I call it a gig where the audience wasn't ready.",
        "Whoops. A bit of a fumble. Like going for a high five and getting a handshake. Happens to the best of us.",
        "Right, blame the tank if you want. I prefer not to judge. Some of my best mates are terrible at their jobs. Not me, obviously.",
        "Look, we died, no big deal. I don't hold grudges. I'm like Nelson Mandela, if Nelson Mandela also did top DPS. Which I nearly did.",
    },

    loot = {
        "I'll take that. Not for me, for morale. If I look good, you feel good. Simple psychology.",
        "If I lose this roll, do I mind? No. Will I be hurt? A bit. Will I write a song about it? Already started.",
        "Loot's just stuff, isn't it. What matters is friendship. Now give me that.",
        "I'd let you have it, but you'd only get big-headed. I've seen it happen. Lovely lads, ruined by epics.",
        "Rolling. Not because I need it. Because I'm a showman, and a showman needs a costume.",
        "If you win it, fair play. Really. I'd have won if I'd tried, but fair play.",
        "That's going on my mantelpiece. Next to my guitar and my Most Approachable Manager certificate. I made that one.",
        "Just to be clear, I won't be jealous. I'm a team player. I'll just stand here and stare at whoever wins it.",
        "I don't even want it. Bit tacky. Probably look better on you anyway. Gives off a bit of a... yeah. Have it.",
        "If I win this, I'll donate 10% of the vendor price to charity. Not saying which one. Keeps it humble.",
    },

    pulls = {
        "Ready when you are, lads. And ladies. Gotta stay inclusive. Say the word and I'll kick it off.",
        "Bit tense before the pull, innit. Want me to do a quick gag to lighten the mood? Too late, pulling.",
        "Right, gather round. Pretend this boss is your least favourite regional manager. Let's go.",
        "Everybody ready? Check your buffs, check your vibes. Vibes look a bit low, to be honest.",
        "Hold on, just tuning the guitar before we go in. No? Okay, fine, no atmosphere.",
    },

    afk = {
        "Two ticks, just popping to the loo. Don't start without the star of the show.",
        "BRB, putting the kettle on. Anybody want a brew? Course you do. I'm known for my brews. Legendary.",
        "Just nipping out for a quick stretch. Look after the group, try not to be boring.",
        "Give us two minutes. Got a fan ringing me. Might be my agent. Probably my mum. BRB.",
        "Away for a sec. Feel free to talk about how good my last pull was.",
    },

    thanks = {
        "{buff}? For me? Cheers. I'd do the same for you, but I can't. I could write you a song, though.",
        "Cheers for {buff}. You're a hero. And I don't say that lightly. I usually say it about me.",
        "Thank you for {buff}. That's what it's all about, giving something back. You and me. Mainly you, this time.",
        "Cheers for {buff}. People say I'm hard to impress, and I am, but you've just made the inner circle. Don't let it go to your head.",
        "Thanks for {buff}. Bit choked up, actually. Give us a minute. Lovely stuff.",
    },

    campfire = {
        "Budge up. Shame I haven't got my guitar. Oh, look at that. I have.",
        "I don't see strangers round a fire. I see an audience. Thank you, you've been great.",
        "Cheers for the fire. People say I bring the warmth. I don't say it. Well, I have said it.",
        "Lovely, this. No bosses, no staff, just mates. I am technically the most senior, but forget that.",
        "This one's called \"Embers of Slough\". It's eleven minutes. Nobody needs to be anywhere, do they?",
    },

    gifts = {
        "Thanks for the {item}! I'd have bought you one back, if I hadn't left my wallet in my other trousers.",
        "Thank you for the {item}. Proper hospitality, that. You're welcome at my table any time.",
        "Cheers for the {item}, mate! Top quality. You're a legend, don't tell the others I said that.",
        "Thank you for the {item}. Looking after your mates -- that's what it's all about.",
    },
    healthstones = {
        "Thanks for the {item}! Health and safety, that's my thing. I've got the certificate. Well, I went on the course.",
        "Cheers for the {item}, mate! People say warlocks are evil. I say, evil people don't look after their mates.",
    },

    favours = {
        "Thanks for {favour}! I'd have done the same for you. Probably. Not that I have the spell. But in spirit.",
        "Thank you for {favour}. That means a lot. I'll write you a song about it. It's already halfway written.",
        "Cheers for {favour}, mate! Lifesaver. Literally. Or close enough.",
        "Thank you for {favour}. If you ever need a mate, or a motivational speech, I'm your man.",
    },
    lockpicks = {
        "Thanks for opening my {item}! I'd nearly got it myself. I'd loosened it for you, basically.",
        "Cheers for opening my {item}, mate! Some people see a criminal. I see a people person with skills.",
    },

    dings = {
        "Congratulations, {name}, on level {level}! Brilliant. I always knew you had it in you.",
        "Congratulations to {name} on level {level}. I don't see levels, I see people. And I see a great one.",
        "Congratulations on level {level}, {name}! I've written you a song. It's called \"Level {level}\".",
        "Well done, {name}, level {level}! I feel like a proud dad. A cool dad.",
        "Well done, {name}, level {level}. No pay rise, obviously. But you've got my respect.",
        "Congratulations, {name}! Level {level}! That's inspiring, that is. You've inspired me.",
        "Congratulations on level {level}, {name}. I'm not crying. I've just got some pride in my eye.",
    },

    mydings = {
        "Level {level}. Don't make a fuss. If you did want to make a fuss, I'm free from now.",
        "I'm level {level}, but I'm still just Dave. Same guy. Slightly better guy.",
        "Level {level}, and I've not let it change me. Has it changed me? Be honest. Don't be honest.",
    },

    welcomes = {
        "Welcome to the team, {name}! I'm a friend first, a boss second, and probably an entertainer third.",
        "Here they are! Welcome, {name}! You'll have heard about me. All good, I imagine. Don't check.",
        "Welcome, {name}. There's no hierarchy here. I'm in charge, but there's no hierarchy.",
        "Big welcome to {name}! I've written a welcome song. I'll do it now. No? After the first boss, then.",
    },

    groupwelcomes = {
        "Welcome, everyone! You've joined a great group. Some would say a legendary one. I'd say it. I've just said it.",
        "Welcome, team! I don't see tanks, healers and damage. I see people. And I see a tank, a healer and damage.",
        "Welcome, all of you. Working with me is a laugh a minute. Do get the work done, though. Seriously.",
    },

    places = {
        dungeon = {
            celebrations = {
                "Brilliant stuff in {zone}. {boss} thought he was the big man in here. Turns out I'm the big man.",
            },
            wipes = {
                "Ooh, bit awkward in {zone}. {boss} got the better of us there. Let's laugh it off. Ha. Ha.",
            },
        },
        raid = {
            celebrations = {
                "Look at this room in {zone}. Full house, {boss} is dead, and I've brought the guitar. Nobody leave.",
            },
            wipes = {
                "An entire raid of witnesses to us wiping on {boss} in {zone}. Character building, innit.",
            },
        },
        pvp = {
            celebrations = {
                "Massive win in {zone}. No hard feelings to {enemy}, just a bit of banter. And complete humiliation.",
            },
            wipes = {
                "Right, {enemy} got the better of us in {zone}, fair play. I'd have beaten them if I'd been trying, obviously.",
            },
        },
        world = {
            celebrations = {
                "Lovely bit of fresh air in {zone}. Boss down, team bonding done, drinks on whoever's got gold.",
            },
        },
    },

    context = {
        loot = {
            "Rolling on {item}. Not because I need it, because I'm a showman and a showman needs {item}.",
        },
        dings = {
            "Congratulations, {name}, on level {level}! Best {class} I've ever managed. And I don't say that to everyone.",
        },
    },

    lateNight = {
        wipes = {
            "Past midnight and we're still wiping. That's rock and roll, innit. Actually I've got work at nine.",
        },
    },
})
