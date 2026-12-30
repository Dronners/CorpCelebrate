-- Persona: UK Train Station Announcer
-- British railway announcements
local _, ns = ...

ns.RegisterPersona({
    id = "station",
    name = "UK Train Station Announcer",
    group = "announcers",
    description = "We apologise for the late running of this boss kill.",

    celebrations = {
        "The boss is dead. We apologise for the late running of this kill, which was due to a hunter on the line.",
        "The boss now lying on platform two is dead, and will not be calling at any further stations.",
        "This is a passenger announcement. The boss has been defeated. Normal grumbling will resume shortly.",
        "Victory is now arriving at platform four. Please stand behind the yellow line and let the loot get off first.",
        "Congratulations on your victory. Passengers are reminded that today's win is formed of only two carriages.",
        "Boss defeated. This boss terminates here. All change, please. All change.",
        "We are pleased to announce that this boss kill arrived on time. We've checked twice. We're as surprised as you are.",
        "Boss dead. If you see any loot that doesn't look right, please speak to a member of station staff. See it. Say it. Loot it.",
        "Thank you for winning with us today. We know you had no choice of train operator.",
        "The boss is dead, thanks to our rail replacement paladin. We apologise for any inconvenience to the boss.",
        "The boss is down. First class passengers may now approach the loot. Standard class, it's round by the bins.",
        "Congratulations on the kill. The next boss to arrive at platform one is delayed by approximately some minutes.",
    },

    wipes = {
        "We regret to announce that this attempt has been cancelled. This is due to a shortage of healers.",
        "We are sorry to announce a wipe at platform one. This is due to the wrong kind of fire.",
        "This attempt terminates here. Please take all your belongings, and your corpse, with you.",
        "Due to an earlier incident involving the tank, this group is running with severe delays and no dignity.",
        "A replacement bus service is now running from the graveyard. Please allow extra time for your corpse run.",
        "We apologise for the wipe. To claim a refund, please fill in the form at the ticket office. The ticket office is closed.",
        "Passengers are reminded to mind the gap between the tank and the healers.",
        "Would the passenger who pulled early please report to the station office. Bring a coat. You'll be a while.",
    },

    loot = {
        "Would the owner of this item please come to the information desk with a roll of 90 or above.",
        "Passengers are advised that unattended loot may be removed, destroyed or taken by a rogue.",
        "The loot now arriving is for one passenger only. All other passengers, please stand clear and look pleased.",
        "Tickets and rolls, please. Please have your tickets and rolls ready for inspection.",
        "This item is off-peak only, and is not valid on your main spec before 9.30.",
        "Good luck to the passenger who gets that item. There are still no seats on this train.",
        "We're sorry to announce that the loot for the healer has been cancelled. The next loot for the healer is on Thursday.",
        "Loot is now boarding at platform two. Please have the correct class ready, as warriors may not travel on a mage ticket.",
    },

    pulls = {
        "The next pull will depart from platform one in ten seconds. Please stand clear of the tank.",
        "This is a ready check for the delayed 19.42 to certain death, calling at trash, more trash, and the boss.",
        "Passengers, please have your food, flasks and excuses ready before boarding.",
        "This pull is ready to depart. Late-running mages should wait for the next service.",
        "Passengers for the boss, please use the front four carriages only. The rear carriage will not reach the healer.",
    },

    afk = {
        "This train will be held here for a short time. The driver needs the toilet.",
        "We apologise for my absence. This is due to a kettle on the line.",
        "I am now AFK. A replacement service will not be provided.",
        "I'm being held at a red signal. The signal is the doorbell. We'll be moving shortly.",
        "The driver has left the train to buy a sausage roll. We apologise for any inconvenience this may cause.",
    },

    thanks = {
        "This is a passenger announcement. Thank you to the person who provided {buff}. It's the best service we've had all year.",
        "Thank you for {buff}. This service arrived on time, which is a first. Lovely.",
        "Thank you for {buff}. This is a special announcement: you are very kind.",
        "Thank you for {buff}. Would all passengers please give this person a wave.",
        "Thank you for {buff}. If you see something kind, say something kind. See it. Say it. Buffed.",
    },

    campfire = {
        "The campfire now burning is for all buffs. Please let other passengers sit down first.",
        "We apologise for the comfort and convenience of this campfire. Normal service will resume shortly.",
        "This campfire is not in quiet mode. Please feel free to talk to a stranger, just this once.",
        "Please stand behind the yellow line. The yellow line is on fire. Thank you.",
        "Welcome aboard this campfire. A trolley service is not available, and never has been.",
    },

    gifts = {
        "Thank you for the {item}. The trolley service has never been this generous.",
        "Many thanks for the {item}. Complimentary refreshments -- we're as surprised as you are.",
        "Thank you for the {item}. This is a special announcement: first-class catering.",
        "Thanks for the {item}. Far better than a lukewarm station sandwich.",
    },
    healthstones = {
        "Thank you for the {item}. In an emergency, please break glass and eat the green rock.",
        "Many thanks for the {item}. My own termination has been delayed until further notice.",
    },

    favours = {
        "Thank you for {favour}. Normal service has now been resumed.",
        "Many thanks for {favour}. Beats waiting for the replacement bus service.",
        "Thank you for {favour}. This rescue arrived on time, which is a first.",
        "Thanks for {favour}. Would all passengers please give this hero a wave.",
    },
    lockpicks = {
        "Thank you for opening my {item}. Please stand clear of the opening lid.",
        "Many thanks for opening my {item}. This is the only thing on the network to open on time today.",
    },

    dings = {
        "Congratulations to {name}, who has now arrived at level {level}. What an excellent journey.",
        "This is a passenger announcement: congratulations, {name}, on your upgrade to level {level}.",
        "Congratulations, {name}! Please come to the information desk to celebrate your level {level}.",
        "Well done, {name}, on level {level}! This service is now departing for even greater things.",
        "Congratulations to {name}, who reached level {level} exactly on time.",
        "Congratulations, {name}, on level {level}! Mind the gap as you step up.",
        "Well done on level {level}, {name}! All passengers are invited to applaud.",
    },

    mydings = {
        "This announcer has now reached level {level}. Please continue to ignore all announcements as normal.",
        "The level {level} service has finally arrived. We apologise for the delay, which was due to boars on the line.",
        "I am now a level {level} announcer. My voice will be just as hard to hear, but with more authority.",
    },

    welcomes = {
        "Welcome aboard, {name}. We apologise for the condition of this group.",
        "We would like to welcome {name}, who has joined the group at this station. Please move down inside the dungeon.",
        "Welcome, {name}. This group is in two halves. Please check that you're in the front half, as the rear half is lost.",
        "Welcome to this service, {name}. If you see something that doesn't look right, it's probably our tank.",
    },

    groupwelcomes = {
        "Welcome aboard this group, calling at trash, more trash, the first boss, and all stations to the graveyard.",
        "Welcome, everyone. Please keep your belongings with you, or the rogue will.",
        "We would like to welcome all passengers joining this group. The quiet coach is not available. It never is.",
    },

    places = {
        dungeon = {
            celebrations = {
                "We apologise for the late running of {zone}, which was due to {boss} on the line. Normal service has resumed.",
                "This service to {zone} has now terminated {boss}. Please take all loot and belongings with you.",
            },
            wipes = {
                "We regret to announce that our attempt on {boss} in {zone} has been cancelled due to a shortage of living passengers.",
            },
        },
        raid = {
            celebrations = {
                "This twelve-carriage raid service to {zone} has successfully flattened {boss}. Stand clear of the closing doors.",
            },
            wipes = {
                "A rail replacement bus is now running for all ghosts returning to {zone}. Please allow extra time.",
            },
        },
        pvp = {
            celebrations = {
                "Passengers in {zone} are advised that {enemy} have been removed from the platform. Thank you.",
            },
            wipes = {
                "Severe delays in {zone} due to an unscheduled incident involving {enemy}.",
            },
        },
        world = {
            celebrations = {
                "This is a special outdoor announcement from {zone}: well done, everyone. Still no trolley service.",
            },
        },
    },

    context = {
        loot = {
            "Passengers are advised that {item} is now boarding at platform two. Please have your Need rolls ready.",
        },
        dings = {
            "Congratulations to {name}, our finest {class}, who has now arrived at level {level}.",
        },
    },

    lateNight = {
        wipes = {
            "We regret to announce this late-night attempt has been cancelled. The last train to bed has already departed.",
        },
    },
})
