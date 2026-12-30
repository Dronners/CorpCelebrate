-- Persona: Airline Captain
-- calm cockpit announcements about things that are not calm
local _, ns = ...

ns.RegisterPersona({
    id = "captain",
    name = "Airline Captain",
    group = "announcers",
    description = "This is your captain speaking. We're expecting some light wiping.",

    celebrations = {
        "This is your captain speaking. The boss is dead, the local time is loot o'clock, and the weather in here is grim.",
        "Ladies and gentlemen, that's the boss dead. Thank you for flying with us today.",
        "Captain here. Boss down. We hit a little turbulence at around 30%, which some of you will remember as screaming.",
        "Victory, ladies and gentlemen. Please remain in your seats until the tank has come to a complete stop.",
        "That's the boss dead, folks. We made up some time in the air, so we'll be landing at the loot ahead of schedule.",
        "This is your captain. A lovely smooth kill. If you'd like to applaud the landing, now's the time. I'll wait.",
        "Boss down, folks. Our cabin crew will shortly be passing through the group selling scratch cards.",
        "Captain speaking. We've won. Between us, the autopilot was on from about halfway.",
        "Great kill, folks. Please take care when opening the overhead lockers, as the loot may have moved around during the flight.",
        "Ladies and gentlemen, the boss is dead and has left the aircraft. We wish it a pleasant onward journey.",
        "This is your captain. The boss is dead, so I've switched off the seat belt sign. Rogues, please put the trolley back.",
        "Well, that's a win, folks. From myself and the first officer, who slept through it, congratulations.",
        "Captain here. The boss is dead. 'Surely you can't be serious?' I am serious. And please don't call me Shirley.",
        "We have clearance to loot, Clarence. Roger, Roger. What's our vector, Victor? Sorry, folks. Boss dead. Carry on.",
    },

    wipes = {
        "This is your captain speaking. We've experienced some light wiping. Please return to your corpses.",
        "Captain here. You may have noticed we've stopped. You may also have noticed we're dead. Nothing to worry about.",
        "Ladies and gentlemen, we'll be making an unscheduled stop at the graveyard. The local time is too late for this.",
        "This is your captain. That bump you felt was the boss. We'll be going round for another attempt.",
        "In the event of a wipe, please fit your own oxygen mask before blaming others.",
        "Captain speaking. We've lost a tank. In here that's a small orange light. Back there I imagine it's more of an issue.",
        "Please take a moment to find your nearest spirit healer, remembering that it may be behind you.",
        "Folks, we're being held above the graveyard for about ten minutes. There's a queue of other groups.",
        "Looks like I picked the wrong week to give up healing potions.",
        "There's no reason to be alarmed, folks, and we hope you enjoy the rest of your wipe. By the way, does anyone on board know how to tank?",
        "It's a graveyard, folks. It's a big field where the dead people stand, but that's not important right now.",
        "The tank had the fish. The healer had the fish. I had the fish. In hindsight, folks, everyone should have had the chicken.",
    },

    loot = {
        "Ladies and gentlemen, we're now coming round with a small selection of loot. It's the chicken or the sword.",
        "We'd now like to invite passengers with a roll of 90 or above to board the loot.",
        "This is your captain. If you look out of the left-hand side of the dungeon, you'll see a lovely drop.",
        "Please note that any new items must fit in the overhead locker or under the seat in front of you.",
        "That item is duty free, folks, so do treat yourself before we begin our descent. We accept gold and most major cards.",
        "This is your captain. I'm not allowed to roll on loot while flying. I'm going to anyway.",
        "Would the future owner of this item please make themselves known to the cabin crew. Bring identification and a decent roll.",
        "Captain here. We have one upgrade available today, folks. So that's one happy passenger, and a long flight for me.",
        "What do I make of this drop, folks? Well, I could make a hat, or a brooch, or a small pterodactyl.",
    },

    pulls = {
        "Cabin crew, doors to automatic and cross-check. Healers, please try not to look cross.",
        "We're next in the queue for take-off. Please stow your pets and return your mages to the upright position.",
        "This is your captain with a ready check. Flight time is about six minutes, or forty seconds if it goes like last time.",
        "Your emergency exits are here, here and here. The boss is standing in front of all of them.",
        "Good evening from the flight deck. We're cleared for the pull. I'd put the tray tables away for this one.",
        "Pulling a boss is no different from riding a bicycle, folks. It's just a lot harder to put baseball cards in the spokes.",
        "How soon can we pull? I can't tell. 'You can tell me, I'm a healer.' No, I mean I don't know. Doors to automatic.",
    },

    afk = {
        "This is your captain. I'm just popping to the back for a moment. It more or less flies itself.",
        "Captain here. I'll be away from the controls for five minutes. Please don't look out of the window.",
        "This is your captain. There's a slight delay while we wait for some paperwork. The paperwork is a cup of tea.",
        "I'm leaving the cockpit for a moment. The first officer has the controls. The first officer is a gnome on a box.",
        "This is your captain. I'm stepping out of the cockpit for five minutes. If anything beeps, it was already doing that.",
        "I'm wanted in the cockpit, folks. What is it? It's the little room at the front where I sit, but that's not important right now. Back in five.",
        "Captain here. I'm leaving the controls to the inflatable autopilot. If it starts to sag, please send someone up.",
    },

    thanks = {
        "This is your captain speaking. Thanks to you, we've picked up {buff}, so it should be a much smoother flight from here.",
        "Thank you for {buff}. On behalf of the whole crew, you've been upgraded to business class.",
        "Thank you for {buff}! Folks, let's have a big round of applause for our kindest passenger.",
        "Thank you for {buff}. We know you have a choice of people to buff, and we appreciate you choosing me.",
        "Thank you for {buff}. Your captain now feels fully qualified to fly this thing.",
    },

    campfire = {
        "Good evening, this is your captain. We'll be parked at this fire for around ten minutes. Please stretch your legs.",
        "If you look out to the left, you'll see a fire. For once, that's perfectly normal. Thank you all.",
        "The seatbelt sign is off, and the temperature at the campfire is a very pleasant toasty. Thank you, everyone.",
        "Thank you for the fire, folks. It's lovely to see flames and not have to fill in a form.",
        "Cabin crew will be round shortly with a hot towel and a stick. Thank you for choosing this campfire.",
        "Tell me, have you ever been in a cockpit before? Do you like stories about gladiators? No? Lovely fire, though. Thank you.",
    },

    gifts = {
        "This is your captain speaking. Thank you for the {item}. It's the best in-flight service I've had all journey.",
        "Thank you for the {item}. You've just become my favourite member of the cabin crew.",
        "Captain here. Many thanks for the {item}. You've earned a window seat for life.",
        "Thank you for the {item}. A smooth landing, a full cup, a very happy crew.",
    },
    healthstones = {
        "Captain here. Thank you for the {item}. It's now part of the safety demonstration.",
        "Thank you for the {item}. In the event of an emergency, I'll be putting my own on first.",
    },

    favours = {
        "This is your captain speaking. Thank you for {favour}. You're welcome on my flight any time.",
        "Folks, many thanks for {favour}. Please join me in a round of applause for this hero.",
        "Captain here. Thank you for {favour}. You've been upgraded to first class.",
        "Thank you for {favour}. Smoothest service I've had on any flight.",
    },
    lockpicks = {
        "Captain here. Thank you for opening my {item}. The contents may have shifted during the flight.",
        "Thank you for opening my {item}. Smoothest unlocking I've seen in thirty years of flying.",
    },

    dings = {
        "Congratulations, {name}! This is your captain speaking: you've reached a cruising altitude of level {level}.",
        "Congratulations to {name} on level {level}! Ladies and gentlemen, please give them a wave.",
        "Congratulations, {name}! You've been upgraded to level {level}. It comes with a small biscuit.",
        "Well done, {name}, on level {level}! That golden glow was you, and not one of our engines.",
        "Congratulations to {name}, who has landed safely at level {level}. A very smooth arrival.",
        "Congratulations, {name}, on level {level}! Cabin crew, the complimentary round of applause, please.",
        "Well done, {name}! Air traffic control confirms you at level {level}. Enjoy the view.",
        "Congratulations, {name}, on level {level}! 'Surely not?' Yes, {name}. And we've talked about calling me Shirley.",
    },

    mydings = {
        "This is your captain speaking. I've just reached level {level}. I'd like to thank the autopilot.",
        "Captain here. We've climbed to level {level}. The view is lovely. I still can't find the runway.",
        "Folks, I'm now a level {level} captain. For those who asked: no, I wasn't fully qualified before.",
    },

    welcomes = {
        "Welcome aboard, {name}. This is your captain speaking. Your seat is wherever the healer can see you.",
        "A warm welcome to {name}, who has just joined us at the gate. Please stow your bags and your pets.",
        "Welcome to the group, {name}. In the event of a wipe, the exits are here, here, and back at the graveyard.",
        "Welcome on board, {name}. We've held the doors for you, and nobody has complained out loud.",
        "Welcome aboard, {name}. We have clearance, Clarence. Sorry, {name}. Clarence is the healer.",
    },

    groupwelcomes = {
        "Welcome aboard, everyone. This is your captain speaking. We're expecting a smooth run, with some light screaming.",
        "Welcome to the group, folks. Flying time today is about an hour, or four if anyone pulls early.",
        "Good evening and welcome, everyone. Please take a moment to find your nearest healer, who may be behind you.",
    },

    places = {
        dungeon = {
            celebrations = {
                "Ladies and gentlemen, {boss} has left the aircraft and we are now departing {zone}. Thank you for flying with us.",
                "This is your captain. A lovely smooth landing in {zone}, with only minor screaming during {boss}.",
            },
            wipes = {
                "Captain speaking. {boss} has caused some unexpected turbulence in {zone}. Please return to your corpses.",
                "They bought their tickets, folks. They knew what they were getting into in {zone}. {boss} says let them crash.",
            },
        },
        raid = {
            celebrations = {
                "This is your captain welcoming all passengers aboard {zone}. {boss} is down and the drinks trolley is open.",
            },
            wipes = {
                "Folks, we're holding a full jumbo jet's worth of ghosts outside {zone}. {boss} sends its apologies.",
            },
        },
        pvp = {
            celebrations = {
                "Captain speaking. We've cleared {zone} of {enemy} air traffic. Please applaud the crew.",
            },
            wipes = {
                "Ladies and gentlemen, {enemy} have taken the runway in {zone}. We'll try again shortly.",
            },
        },
        world = {
            celebrations = {
                "This is your captain. Lovely clear skies over {zone} today, and one fewer threat on the radar.",
            },
        },
    },

    context = {
        loot = {
            "This is your captain. Please note that {item} must fit in the overhead locker or under the seat in front of you.",
        },
        dings = {
            "Congratulations, {name}! Our finest {class} has reached a cruising altitude of level {level}.",
        },
    },

    lateNight = {
        wipes = {
            "This is your captain on the red-eye flight. We've wiped again, and the local time is far too late for this.",
        },
    },
})
