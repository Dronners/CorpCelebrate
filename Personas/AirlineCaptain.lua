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
    },

    loot = {
        "Ladies and gentlemen, we're now coming round with a small selection of loot. It's the chicken or the sword.",
        "We'd now like to invite passengers with a roll of 90 or above to board the loot.",
        "This is your captain. If you look out of the left-hand side of the dungeon, you'll see a lovely drop.",
        "Please note that your new item must fit in the overhead locker or under the seat in front of you.",
        "That item is duty free, folks, so do treat yourself before we begin our descent. We accept gold and most major cards.",
        "This is your captain. I'm not allowed to roll on loot while flying. I've rolled.",
        "Would the owner of this item please make themselves known to the cabin crew. Bring identification and a decent roll.",
        "Captain here. We have one upgrade available today, folks. So that's one happy passenger, and a long flight for me.",
    },

    pulls = {
        "Cabin crew, doors to automatic and cross-check. Healers, please try not to look cross.",
        "We're next in the queue for take-off. Please stow your pets and return your mages to the upright position.",
        "This is your captain with a ready check. Flight time is about six minutes, or forty seconds if it goes like last time.",
        "Your emergency exits are here, here and here. The boss is standing in front of all of them.",
        "Good evening from the flight deck. We're cleared for the pull. I'd put the tray tables away for this one.",
    },

    afk = {
        "This is your captain. I'm just popping to the back for a moment. It more or less flies itself.",
        "Captain here. I'll be away from the controls for five minutes. Please don't look out of the window.",
        "This is your captain. There's a slight delay while we wait for some paperwork. The paperwork is a cup of tea.",
        "I'm leaving the cockpit for a moment. The first officer has the controls. The first officer is a gnome on a box.",
        "This is your captain. I'm stepping out of the cockpit for five minutes. If anything beeps, it was already doing that.",
    },

    thanks = {
        "This is your captain speaking. Thanks to you, we've picked up {buff}, so it should be a much smoother flight from here.",
        "Thank you for {buff}. On behalf of the whole crew, you've been upgraded to business class.",
        "Folks, a very kind passenger has just given me {buff}. Let's have a round of applause. Thank you.",
        "Thank you for {buff}. We know you have a choice of people to buff, and we appreciate you choosing me.",
        "We've just taken on {buff}, which is one more thing working than when we took off. Thank you.",
    },

    campfire = {
        "Good evening, this is your captain. We'll be parked at this fire for around ten minutes. Please stretch your legs.",
        "If you look out to the left, you'll see a fire. For once, that's perfectly normal. Thank you all.",
        "The seatbelt sign is off, and the temperature at the campfire is a very pleasant toasty. Thank you, everyone.",
        "Thank you for the fire, folks. It's lovely to see flames and not have to fill in a form.",
        "Cabin crew will be round shortly with a hot towel and a stick. Thank you for choosing this campfire.",
    },

    gifts = {
        "This is your captain speaking. Thank you for the {item}. It's the best in-flight service I've had all journey.",
        "Folks, I'd like to thank you for the {item}. We'll be serving it to nobody else.",
        "Captain here. Many thanks for the {item}. I'm told there'll be no turbulence on my next shift.",
        "Thank you for the {item}. A smooth landing, a full cup, a very happy crew.",
    },

    favours = {
        "This is your captain speaking. Thank you for {favour}. I'd like to say I was never in danger.",
        "Folks, many thanks for {favour}. The cabin crew would like to remind you that this was not a scheduled stop.",
        "Captain here. Thank you for {favour}. Please keep your seatbelt fastened for the rest of the journey.",
        "Thank you for {favour}. A flawless landing, and a slightly less flawless take-off.",
    },

    dings = {
        "This is your captain speaking. {name} has now reached a cruising altitude of level {level}. Congratulations.",
        "Ladies and gentlemen, if you look out to the right, you'll see {name} climbing to level {level}. Please do wave.",
        "Captain here. {name} has been upgraded to level {level}. It's the same seat, but there's a small biscuit.",
        "Folks, that golden light was not an engine. It was {name} reaching level {level}. The engine is a separate announcement.",
        "Congratulations to {name}, who has landed safely at level {level}. Please stay seated until the glowing has stopped.",
        "Cabin crew, {name} is now level {level}. Please prepare the complimentary round of applause. It's one clap each.",
        "Folks, air traffic control confirms {name} at level {level}. They'd also like {name} to stop flying so close to the boars.",
    },

    mydings = {
        "This is your captain speaking. I've just reached level {level}. I'd like to thank the autopilot.",
        "Captain here. We've climbed to level {level}. The view is lovely. I still can't find the runway.",
        "Folks, I'm now a level {level} captain. For those who asked: no, I wasn't fully qualified before.",
    },
})
