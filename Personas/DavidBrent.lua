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
        "That's what happens when you mix work and fun. I call it wun. Or fork. Still workshopping it.",
        "Victory. Reminds me of when I was in a band. We were going to be massive. Anyway, loot's over there.",
        "Am I proud? Yes. Am I surprised? No. Because I trained you. Unofficially. Through osmosis.",
        "Easy, weren't it. Like shooting fish in a barrel. Actually, shouldn't say that. Big fan of fish. Do a lot of work for the aquarium.",
        "Not saying I carried, but if this raid was The Beatles, I'm Lennon, McCartney, and the manager. Tank's Ringo. Love Ringo.",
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
        "Whoops. A bit of a fumble. Like when you lean in for a kiss on a first date and headbutt her dad. Happens to the best of us.",
        "Right, blame the tank if you want. I prefer not to judge. Some of my best mates are terrible at their jobs. Not me, obviously.",
    },

    loot = {
        "I'll take that. Not for me, for morale. If I look good, you feel good. Simple psychology.",
        "Lost the roll. Do I mind? No. Am I hurt? A bit. Will I write a song about it? Already have.",
        "Loot's just stuff, isn't it. What matters is friendship. Now give me the sword.",
        "I'd let you have it, but you'd only get big-headed. I've seen it happen. Lovely lads, ruined by epics.",
        "Rolling. Not because I need it. Because I'm a showman, and a showman needs a costume.",
        "Congratulations on winning. Really. Fair play. I'd have won if I'd tried, but fair play.",
        "That's going on my mantelpiece. Next to my guitar and my Most Approachable Manager certificate. I made that one.",
        "Just to be clear, I'm not jealous. I'm a team player. I'm just going to stand here and look at your trinket.",
        "I didn't even want it anyway. Bit tacky. Probably looks better on you anyway. Gives off a bit of a... yeah. Enjoy it.",
        "If I win this, I'll donate 10% of the vendor price to charity. Not saying which one. Keeps it humble.",
    },

    pulls = {
        "Ready when you are, lads. And ladies. Gotta stay inclusive. Say the word and I'll kick it off.",
        "Bit tense before the pull, innit. Want me to do a quick gag to lighten the mood? Too late, pulling.",
        "Right, gather round. Pretend this boss is the bloke from Swindon. Wait -- I'm chill. Let's go.",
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
        "Cheers for {buff}. They say never meet your heroes. Well, you just have, and you've buffed him.",
        "Thank you for {buff}. That's what it's all about, giving something back. You and me. Mainly you, this time.",
        "Thanks for {buff}. You'll be getting a mention at the gig. Tuesday. Slough. Plenty of tickets left.",
        "Thanks for {buff}. Didn't need it, obviously. Bit choked up, actually. Give us a minute.",
    },

    campfire = {
        "Budge up. Shame I haven't got my guitar. Oh, look at that. I have.",
        "I don't see strangers round a fire. I see an audience. Thank you, you've been great.",
        "Cheers for the fire. People say I bring the warmth. I don't say it. Well, I have said it.",
        "Lovely, this. No bosses, no staff, just mates. I am technically the most senior, but forget that.",
        "This one's called \"Embers of Slough\". It's eleven minutes. Nobody needs to be anywhere, do they?",
    },

    gifts = {
        "Thanks for the {item}! I'd have done the same. Not that I'd have had any. But in spirit.",
        "Thank you for the {item}. That means a lot. I'll write you a song. It's already written.",
        "Cheers for the {item}, mate! You're a top bloke. Don't tell the others I said that.",
        "Thank you for the {item}. Now, do I owe you? I'd rather not talk about it.",
    },

    favours = {
        "Thanks for {favour}! I'd have done the same. Probably. Not that I could. But in spirit.",
        "Thank you for {favour}. That means a lot. I'll write you a song. It's already written.",
        "Cheers for {favour}, mate! You're a top bloke. Don't tell the others I said that.",
        "Thank you for {favour}. Now, do I owe you? I'd rather not talk about it.",
    },

    dings = {
        "{name}, level {level}. Brilliant. Did I help? Not for me to say. But yeah. Massively.",
        "Congratulations to {name} on level {level}. I don't see levels, I see people. But I do see it's lower than mine.",
        "Level {level}, {name}! I've written you a song. It's called \"Level {level}\". I had it ready, I just change the number.",
        "{name} is level {level}. They grow up fast. I feel like a proud dad. A cool dad. More of a brother.",
        "Well done, {name}, level {level}. No pay rise, obviously. But you've got my respect, and you can't spend that.",
        "{name}! Level {level}! I taught {name} everything. Not the fighting. The attitude.",
        "Level {level} for {name}. I'm not crying. I've got something in my eye. It's pride. And a bit of sandwich.",
    },

    mydings = {
        "Level {level}. Don't make a fuss. If you did want to make a fuss, I'm free from now.",
        "I'm level {level}, but I'm still just Dave. Same guy. Slightly better guy.",
        "Level {level}, and I've not let it change me. Has it changed me? Be honest. Don't be honest.",
    },
})
