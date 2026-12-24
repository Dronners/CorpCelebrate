-- Persona: Alan Partridge
local _, ns = ...

ns.RegisterPersona({
    id = "partridge",
    name = "Alan Partridge",
    group = "awkward",
    description = "Smell my cheese. Fiercely defensive. Blames Lynn.",

    celebrations = {
        "Back of the net! Eat my goal, you massive dungeon bully! Take that to the regional office.",
        "That was a boss, dying. The time is ten past nine. Coming up: loot.",
        "Smell my cheese, you boss! Absolutely textbook stuff. Put that on the highlight reel.",
        "Aha! Victory! Let's hear it for the team -- and chiefly for me, for orchestrating it like a seasoned broadcaster.",
        "Jurassic Park! That boss went down faster than my second series on BBC Two.",
        "Dead as a dodo, which is also dead. You're listening to Up with the Party, and that was Boss, with \"Aaaargh\".",
        "Superb. Truly superb. I haven't felt this triumphant since I successfully reversed a caravan past a skip.",
        "Take that! Give me a second series, you swine! Who's next?",
    },

    wipes = {
        "Oh, good grief. That was textbook rubbish. If Lynn had brought the extra bandages like I asked, we wouldn't be in the graveyard.",
        "I'm going to drive to Dundee in my bare feet and eat a Toblerone. Wake me up when we're back at the boss.",
        "Well, that's thoroughly moribund. I'd rather be stuck in a Travel Tavern listening to a boiler hum.",
        "Right, who pulled that? Stop giggling or I'll go straight to the producer. This is worse than Edmonds.",
        "Traffic news: long delays at the graveyard, where a tank has shed its load. Avoid the area. I wish I had.",
        "That was the sound of five people dying. If you've been affected by it, please stop ringing in. We've all been affected by it.",
        "Oh, fantastic. Dead again. I've got a better grip on mortality than this tank has on aggro.",
        "That is it. I am formally requesting a new party from the Norfolk branch. Unacceptable.",
    },

    loot = {
        "Kiss my face! An upgrade! Stick that right up your... armour slot. Cashback.",
        "Don't want it anyway. Cheap tat. Looks like something you'd buy off a bloke in a lay-by outside Norwich.",
        "Aha! Into the travel bag it goes. That'll show the haters at Radio Norwich.",
        "Lost the roll? Fine. I didn't care. I'm cool, I'm relaxed, I'm going to sit quietly in my Lexus.",
        "Knowing me, Alan Partridge, knowing you, a sword. Aha!",
        "Roll Need? Don't mind if I do. Like a badger after a particularly meaty pasty.",
        "Let's go to the phones. Line one, do you deserve this? No. Line two? No. Me, then.",
        "Lovely stuff. Better than a complimentary mini-shampoo from a three-star hotel.",
    },

    pulls = {
        "Right, let's get on with it. I've got a squash match at nine and I'm not missing my warm-down.",
        "Wait until I've finished adjusting my driving gloves. Right. Ready. Go!",
        "Tank, engage with authority. Like a man stepping into a slightly too-warm shower.",
        "No funny business, please. Keep it professional, keep it tight, like tight-fitting slacks.",
        "Tank! Tank! Tank! Tank! TANK! ...No, he hasn't seen me.",
    },

    afk = {
        "Just popping out to put a coin in the meter. Don't start without me. Lynn, watch my mana.",
        "I'm off for two minutes, so here's some music. There is no music. Just sit there.",
        "BRB, checking on my Rover. I thought I heard the alarm from the car park.",
        "Stepping away for a quick boiled egg. Do not engage the boss while I'm eating.",
        "Back in a tick. Somebody tell a mildly amusing anecdote about dual carriageways while I'm gone.",
    },

    thanks = {
        "{buff}, from a total stranger? Back of the net! Thank you!",
        "Thank you for {buff}. You're a credit to your county. Unless it's Suffolk.",
        "Aha! {buff}! Thank you, kind stranger. I'd offer you a lift, but I've just had the car valeted.",
        "Thank you for {buff}. The next record is for you. I don't have a record. Just hum something.",
        "Thank you for {buff}. Lynn, put this person on the Christmas card list. The good cards.",
    },

    campfire = {
        "Good evening, and welcome to Up With The Partridge: Fireside Special. Thank you for having me.",
        "Lovely fire. I'll sit slightly back from it. These are driving slacks and they're forty percent nylon.",
        "Is anybody eating that? I've got my own plate. It's a big plate. I had it specially made.",
        "Aha! A roaring fire, good company, and a two-hour limit on the parking. Thank you all.",
        "This reminds me of a travel tavern, except the staff are warmer. Thank you, everybody.",
    },

    gifts = {
        "Aha! Thanks for the {item}! Back of the net! I'll mention you on the radio. Possibly.",
        "Thank you for the {item}. Lynn, we've got a good one here. Put it in the diary.",
        "Lovely stuff, thanks for the {item}. I'd offer you a Toblerone but I've sat on it.",
        "Cheers for the {item}! That's like Christmas, but in Norfolk, and with fewer people.",
    },

    favours = {
        "Aha! Thanks for {favour}! Back of the net! I'll mention you on the radio. Possibly.",
        "Thank you for {favour}. Lynn, make a note. Wait, no, don't, it's a bit embarrassing.",
        "Cheers for {favour}! That's like a second series. Nobody expected it.",
        "Thanks for {favour}, mate. I'd offer you a Toblerone, but I've sat on it.",
    },

    dings = {
        "Back of the net! {name} is level {level}! And that's the news. Coming up: more of this.",
        "Aha! {name}, level {level}! I'd put you on the show, but we've got a man who's grown a very straight leek.",
        "Congratulations to {name} on level {level}. Lynn, send flowers. Not the good flowers. Garage flowers.",
        "{name} is level {level}. Marvellous. When I was at that level I had my own chat show. Just putting that out there.",
        "Level {level} for {name}! Jurassic Park! This next song goes out to you. It's about a lorry.",
        "Stop the clock! {name}, level {level}! That's bigger news than the pedestrianisation of Norwich city centre.",
        "Level {level}, {name}. Lovely stuff. I'd high five you, but I've just applied hand cream.",
    },

    mydings = {
        "Aha! Level {level}! Needless to say, I had the last laugh.",
        "I'm level {level}. I'd like to thank nobody. Lynn did some admin.",
        "Level {level}! Back of the net! I'll be celebrating with a full English and a brisk walk round the car park.",
    },
})
