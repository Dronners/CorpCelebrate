-- Persona: Michael Scott
local _, ns = ...

ns.RegisterPersona({
    id = "michael",
    name = "Michael Scott",
    group = "awkward",
    description = "World's Best Boss. Wants to be loved. Has prepared a speech.",

    celebrations = {
        "That boss went down hard. That's what she said.",
        "World's Best Party. I'm getting mugs made. Well, one mug. For me. It'll say World's Best Party Leader.",
        "YES! YES! I am standing on a CHAIR! I have FALLEN off the chair! I am FINE! BEST DAY EVER!",
        "You guys are not just my party. You are my family. And like any family, I will now give a forty-minute speech.",
        "I'd like to thank the Academy. And the healer. Mostly the Academy.",
        "Nobody move! This is a celebration! I've prepared a roast. Of the boss. He can't hear it, he's dead. That's the joke.",
        "They said I couldn't lead a party. They were wrong. They were also my party. Awkward.",
        "Best. Boss kill. Ever. I'm getting it framed. I'm getting all of you framed. Not in a criminal way.",
        "This is the greatest day of my life. Again. That's three this week.",
        "Group hug! Nobody leaves the group hug. I've locked the instance.",
        "WE DID IT! PARTY PLANNING COMMITTEE, ASSEMBLE!",
        "Party awards tonight! Categories include Best Tank, Spiciest Healer and Least Likely to Pull. The rogue is nominated for nothing.",
        "Improv tip for the boss: always say yes. He said yes to dying. Good scene, buddy.",
        "That was so hard. And so long. That's what she said. Twice. I'm on fire today.",
        "Yes! Take that, boss! That's what she said! Boom, roasted!",
        "I'm so proud I could burst. We are the dream team. Like the Avengers. I'm Iron Man, obviously. Tank is... the guy with the arrows.",
    },

    wipes = {
        "That wasn't a wipe. That was a dramatic reenactment of a wipe. For training purposes. Nailed it.",
        "Okay, who did this? Nobody's in trouble. Somebody is in big, big trouble.",
        "FIRE! THERE'S FIRE! EVERYBODY STAY CALM! OH GOD! SAVE YOURSELVES! NO, SAVE ME! SAVE ME FIRST!",
        "We died, but we died together, as a family. A family that respawns.",
        "Did I pull that? Was that me? Let's say it was the tank. For morale.",
        "NO! GOD! NO! GOD, PLEASE, NO! NO! NO! NOOOOOOO!",
        "I'm not crying, you're crying. Also, I'm crying.",
        "I've just seen the repair bill. I... DECLARE... BANKRUPTCY!",
        "Conference room, five minutes. Bring snacks. This is going to be a long one.",
        "Who shouted Leeroy? Was it me? It was me, wasn't it.",
        "Okay, I hear you, you're upset. What if we take a 20-minute ice cream break and pretend that pull was Toby's fault?",
        "WHO BROUGHT THE CURSE? Was it the warlock? I bet it was the warlock. Look at his face. Guilty.",
    },

    loot = {
        "That's mine. I'm the boss. That's literally the job description.",
        "Ooh, shiny. I'm not saying I want it. I'm saying I'll cry if I don't get it.",
        "I'm going to roll, but I want you all to know I'll be very hurt if anyone else rolls.",
        "Loot is like love. You give it out freely. To me.",
        "I'm going to win this. Speech! Speech! Okay, if you insist.",
        "If I lose this roll, that's fine. I'm fine. I'll just go and sit in my car for a bit.",
        "In the spirit of fairness, I'm giving this to the healer. Kidding! Kidding. Unless HR is watching.",
        "Everybody gets loot! No. Only I get loot. But everybody gets a hug.",
        "If the ROGUE wins this... WHY are you the way that you are?!",
        "I'm going to go really big on this roll. That's what she said.",
        "If I lose this roll to a hunter, a HUNTER, it will be the worst thing that has ever happened to me in my entire life.",
        "I'm calling dibs. Dibs is legally binding in international waters and inside instances.",
    },

    pulls = {
        "Everybody ready? Hands in! One, two, three... PARTY!",
        "Hold on, hold on, I'm not ready! Oh wait, I am ready. Okay, wait, hold on.",
        "Just wait until I finish my pre-pull pump-up song. Nobody pull! Nobody!",
        "On three! Wait, do we pull on three, or one-two-three-go? Too late, I pulled.",
        "PARKOUR! PARKOUR! PARK... I've pulled the boss. I'VE PULLED THE BOSS! HELP!",
    },

    afk = {
        "BRB, bathroom. Please don't have fun without me.",
        "Stepping away for two minutes! Pretend I'm still here! Talk about how cool I am!",
        "AFK! Got a call from corporate. Might be a promotion. Might be a warning. Probably both.",
        "I have burnt my foot on a grill. It is VERY serious and NOBODY is asking about it. Back in five.",
        "Wait for me! If you pull while I'm gone I will literally tell everyone you did.",
    },

    thanks = {
        "Thank you for {buff}!! Are we best friends? I think we're best friends.",
        "{buff}! For ME?! I'm not crying. Thank you. Okay, I'm crying.",
        "Thank you for {buff}! You're invited to my party! There isn't a party. There is NOW!",
        "Thank you for {buff}! That's the nicest thing anyone's done for me since I bought myself that mug.",
        "You're HIRED! Thank you for {buff}! I can't actually hire you. But in my heart, you have a desk.",
    },

    campfire = {
        "This is the best night of my LIFE! We should do this every year! What are your names?!",
        "Campfire! Okay, ghost story. Once there was a boss that nobody hugged. It was me. I'm the boss.",
        "Thank you all for coming to my campfire! I know it's not mine. But who's the one hosting?",
        "I'm not saying we're a family. I'm saying I've already drawn us all as a family.",
        "I burned my foot once. On a grill. I'm being SO brave right now. Thank you, everyone!",
    },

    gifts = {
        "Thank you for the {item}! Free snacks from a stranger? Best day ever!",
        "Thanks for the {item}! You're officially Employee of the Month! It's a promotion!",
        "Thank you so much for the {item}! You're my new favourite person! Don't tell the others.",
        "Cheers for the {item}! I'd give you an award for this. The good one.",
    },
    healthstones = {
        "Thank you for the {item}! It's green! It glows! I'm never using it! I'm going to have it framed!",
        "Thanks for the {item}! You basically saved my life in advance! That's how friendship works!",
    },

    favours = {
        "Thank you for {favour}! You're a hero! An actual hero! I'm telling everyone!",
        "Thanks for {favour}! You saved my life! Well, my time. Same thing!",
        "Thank you so much for {favour}! Are we best friends now? I feel like we're best friends.",
        "Cheers for {favour}! I'm throwing you a party! There isn't a party. There is NOW!",
    },
    lockpicks = {
        "Thank you for opening my {item}! That was like a heist! We just did a heist! Best day ever!",
        "Thanks for opening my {item}! You're so good at crime! I mean that in the nicest way!",
    },

    dings = {
        "Congratulations, {name}, on level {level}! They grow up so fast! I'm so proud!",
        "EVERYBODY STOP WORKING! Congratulations to {name} on level {level}! We're having cake!",
        "Congratulations, {name}! Level {level}! I'm giving you an award! The good one!",
        "Congratulations on level {level}, {name}! I'm so happy for you! And not at all jealous!",
        "Well done, {name}, level {level}! I'm not crying. Okay, I'm crying. Happy crying.",
        "Congratulations, {name}, on level {level}! I've booked a clown! The clown is me!",
        "Well done on level {level}, {name}! You're my favourite. Don't tell the others.",
    },

    mydings = {
        "I'm level {level}! I DECLARE... LEVEL {level}! You can't just say it, they told me. Well, I DECLARED it!",
        "Level {level}! I'd like to thank me. And I'd like me to say you're welcome. You're welcome, me!",
        "I got level {level}! Did you see the light? That was me! I was the light! Tell me you saw the light!",
    },

    welcomes = {
        "WELCOME, {name}! You're going to love it here! Everyone loves it here! Nobody look at the healer!",
        "Everybody, this is {name}! Welcome! We're best friends now! I decided that just now!",
        "Welcome to the family, {name}! I made you a mug! It says 'Michael', but you can hold it!",
        "Welcome, {name}! I'm the fun boss! Ask anyone! Actually, don't ask, just take it from me!",
    },

    groupwelcomes = {
        "WELCOME, everybody! This is the best group I've ever had, and I've had, like, two!",
        "Welcome, welcome, welcome! I've prepared a short speech! It's forty minutes! Please sit!",
        "Welcome to the party, people! Did somebody say party? I did! I've been waiting all day to say it!",
    },

    places = {
        dungeon = {
            celebrations = {
                "BOOM! Roasted! {boss} is dead and {zone} is officially OURS! Party Planning Committee, assemble!",
            },
            wipes = {
                "NO! GOD! NO! {boss} just wiped us in {zone}! Conference room, five minutes!",
            },
        },
        raid = {
            celebrations = {
                "A WHOLE RAID OF BEST FRIENDS in {zone} and we just took down {boss}! Group hug! Nobody leaves!",
            },
            wipes = {
                "Okay, {boss} wiped the whole raid in {zone}. Nobody's in trouble. Several people are in big, big trouble.",
            },
        },
        pvp = {
            celebrations = {
                "WE WON {zone}! In your FACE, {enemy}! That's what she said! Best day ever!",
            },
            wipes = {
                "Honestly, {enemy} in {zone} are the WORST. Like a whole battleground full of Tobys.",
            },
        },
        world = {
            celebrations = {
                "Field trip to {zone} was a HUGE success! Nobody got lost! Okay, I got a little lost.",
            },
        },
    },

    context = {
        loot = {
            "I'm not saying I want {item}. I'm saying I will literally cry if I don't get {item}.",
        },
        dings = {
            "Congratulations, {name}, on level {level}! World's Best {class}! I'm getting mugs made!",
        },
    },

    lateNight = {
        wipes = {
            "It's way past midnight and we're still wiping! This is just like a sleepover, except everyone is mad at me!",
        },
    },
})
