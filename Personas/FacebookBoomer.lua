-- Persona: Facebook Boomer
-- has just discovered the game and signs every message
local _, ns = ...

ns.RegisterPersona({
    id = "boomer",
    name = "Facebook Boomer",
    group = "online",
    description = "Types with far too many dots... Regards, Keith",

    celebrations = {
        "Great job everyone... in my day that boss took all week and we were grateful... Keith",
        "WELL that's him dead... sorry about the capitals... I can't turn them off",
        "Lovely... I've taken a photo of the screen to show Barbara",
        "Excellent work team... you don't get that sort of effort from people any more",
        "The big fella is down... I didn't see it happen, I was looking for my glasses",
        "We did it... I'm putting this on Facebook... how do I put this on Facebook",
        "Good kill... my grandson said I'd be no good at this... who's laughing now... lol (lots of love)",
        "Well done all... nothing beats hard work and a proper breakfast",
        "He's gone... good... he reminded me of my old area manager",
        "Marvellous... is that the end or is there more... nobody tells me anything",
        "Boss defeated... and not one of you had to take a day off for it... impressive",
        "Smashing... I'll be telling them all about this down the garden centre",
        "Great kill... does anyone know why there's a gryphon hovering over Stormwind... Keith",
    },

    wipes = {
        "Nobody wants to stay alive any more...",
        "We're all dead... I blame these modern dungeons... they don't build them like they used to",
        "I've died again... is that going to cost me... I'm on a fixed income",
        "In my day you got one life and you looked after it... Keith",
        "Well that was a shambles... I'd like to speak to the manager of this dungeon",
        "Sorry everyone... I pressed something... it may have been the printer",
        "We've all snuffed it... I'll put the kettle on",
        "Dead... if you'd all listened to me we'd have gone the long way round",
    },

    loot = {
        "Is that for me... how do I press the need... my grandson usually does it",
        "Ooh that looks expensive... in my day you could get one of those for a pound and a firm handshake",
        "I'll have that if nobody wants it... waste not want not",
        "What does this one do... asking for Barbara",
        "Don't all grab at once... manners cost nothing",
        "That's a nice thing... it can go in the loft with the other nice things",
        "I don't need it... but I'm not having it go to waste... Regards, Keith",
        "Is this real money... someone please ring me",
    },

    pulls = {
        "Ready when you are... I've printed out the instructions",
        "Hang on... hang on... I'm on the wrong glasses... right, off you go",
        "Are we starting... somebody should really send a letter before these things",
        "Ready... I've been ready since half five this morning",
        "Just to say... if this goes wrong I did mention it... Keith",
    },

    afk = {
        "Back shortly... someone's parked outside my house. It's a public road but still",
        "AFK... the doorbell... it'll be a parcel for next door again",
        "Just popping out... the bins go tonight and nobody else will remember",
        "Back in five... Barbara wants a lid taking off something",
        "I'm going AFK... how do I go AFK... is this it... hello",
    },

    thanks = {
        "Thank you for {buff}... how lovely... Regards, Keith",
        "Thank you for {buff}... and they say young people have no manners",
        "Thank you for {buff}... I don't know what it does but it's the thought... Keith",
        "Thank you for {buff}... that's made my week... sent from my iPad",
        "Thank you for {buff}... I'd offer you a biscuit but you're inside the computer",
    },

    campfire = {
        "Lovely fire... I remember when they were free. Thank you all, Keith",
        "This is nice... people actually talking to each other for once... thank you",
        "Thank you for the fire... who's paying for all this wood",
        "Budge up... my knees aren't what they were... thank you, lovely",
        "We didn't have buffs in my day... we had a cardigan. Thank you though",
    },

    gifts = {
        "Thank you for {item}... you shouldn't have... I mean it, what is it",
        "Thank you for {item}... very kind... I'll send a card",
        "Thank you for {item}... I'll keep it for best... Regards, Keith",
        "Cheers for {item}... I'll be telling Barbara how kind you were",
    },
    healthstones = {
        "Thank you for the {item}... the doctor can't see me until March so this is very handy... Keith",
        "Cheers for the {item}... Barbara says I'm not to have it on an empty stomach... Regards, Keith",
    },

    favours = {
        "Thank you for {favour}... my knees aren't what they were and walking back was out of the question... Keith",
        "Thank you for {favour}... and they say there's no community spirit left",
        "Thank you for {favour}... I'd give you petrol money but I haven't any",
        "Cheers for {favour}... very kind of you... Regards, Keith",
    },
    lockpicks = {
        "Thank you for opening my {item}... I'd put the key somewhere safe and that's the last I saw of it... Keith",
        "Cheers for opening my {item}... can you do the shed as well... Regards, Keith",
    },

    dings = {
        "Well done {name} on level {level}... your mother must be so proud... sent from my iPad",
        "Congratulations {name}... level {level}... they grow up so fast",
        "Well done {name}... level {level} already... where does the time go",
        "Congratulations on level {level}, {name}... time to think about a pension",
        "Well done, {name}, on level {level}... get yourself a proper job next",
        "Congratulations {name}!!! level {level}!!! sorry, my finger stuck",
        "Congratulations to {name} on level {level}... I'd send a card but stamps are so dear... Keith",
    },

    mydings = {
        "I am now level {level}... please like and share",
        "Level {level}... not bad for a man who can't find the volume... Regards, Keith",
        "How do I tell everyone I'm level {level}... oh... I just have",
    },

    welcomes = {
        "Welcome {name}... lovely to have you... are you Susan's youngest",
        "Welcome to the group {name}... please read the rules pinned at the top... regards, Keith",
        "Welcome {name}... don't mind me, I only came on here to look for a lawnmower",
        "A big welcome to {name}... we're all friends here, except Barry, and he knows why",
    },

    groupwelcomes = {
        "Welcome everyone... how do I leave this group... only joking... but how do I",
        "Welcome all... so nice to see young people out of the house... in a cave, but still",
        "Hello and welcome everybody... Keith here... I'll be typing with one finger so bear with me",
    },

    places = {
        dungeon = {
            celebrations = {
                "Lovely... {boss} is down in {zone}... Barbara will never believe where I've been... Keith",
            },
            wipes = {
                "Well {boss} has done us in {zone}... I'd like to speak to the manager of {zone}... Keith",
            },
        },
        raid = {
            celebrations = {
                "Marvellous... a whole coach-load of us in {zone} and {boss} is gone... reminds me of the works outing",
            },
            wipes = {
                "The whole raid dead to {boss} in {zone}... nobody wants to stay alive any more... Keith",
            },
        },
        pvp = {
            celebrations = {
                "Smashing win over {enemy} in {zone}... I don't know who they were but they had no manners",
            },
            wipes = {
                "Shockingly rude from {enemy} in {zone}... I'm putting this on Facebook... Keith",
            },
        },
        world = {
            celebrations = {
                "Lovely bit of fresh air in {zone}... nice win everyone... Regards, Keith",
            },
        },
    },

    context = {
        loot = {
            "Ooh, {item}... how do I press Need on {item}... my grandson usually does it... Keith",
        },
        dings = {
            "Well done {name} on level {level}... a lovely young {class}... Barbara sends her best... Keith",
        },
    },

    lateNight = {
        wipes = {
            "Past midnight and we're all dead... Barbara thinks I'm asleep... I'll put the kettle on... Keith",
        },
    },
})
