-- Persona: Train Station Announcer
-- British railway announcements
local _, ns = ...

ns.RegisterPersona({
    id = "station",
    name = "Train Station Announcer",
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
        "Congratulations to the passenger who gets that item. There are still no seats on this train.",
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
        "Now arriving, on time: {buff}. We apologise for any confusion this may cause. Thank you.",
        "Thank you for {buff}. Please mind the gap between you and everybody else today. It's enormous.",
        "Now arriving at platform me: the 14:05 {buff}. Thank you for travelling out of your way.",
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
        "Thank you for the {item}. We apologise for any inconvenience caused by your generosity.",
        "Many thanks for the {item}. This kindness will be noted on the departures board.",
        "Thank you for the {item}. We'd like to remind you that your generosity is appreciated.",
        "Thanks for the {item}. Please stand clear of the generosity as it departs.",
    },

    favours = {
        "Thank you for {favour}. We apologise for any inconvenience caused by your generosity.",
        "Many thanks for {favour}. This kindness will be noted on the departures board.",
        "Thank you for {favour}. We'd like to remind you that your help is appreciated.",
        "Thanks for {favour}. Please stand clear of the generosity as it departs.",
    },

    dings = {
        "The {name} service has now arrived at level {level}. We apologise for the wait, and for the noise.",
        "This is a passenger announcement. {name} has been upgraded to level {level}. Fares will rise accordingly.",
        "Will {name} please come to the information desk, where a level {level} is waiting to be collected.",
        "{name} is now at level {level}. Please take the stairs to the next level. The lift is out of order, and always was.",
        "We are pleased to report that {name} reached level {level} on time. An inquiry has been opened.",
        "{name} has arrived at level {level}. Mind the gap between this level and the next one.",
        "The {level} o'clock... correction, {name} is now level {level}. We apologise for any confusion.",
    },

    mydings = {
        "This announcer has now reached level {level}. Please continue to ignore all announcements as normal.",
        "The level {level} service has finally arrived. We apologise for the delay, which was due to boars on the line.",
        "I am now a level {level} announcer. My voice will be just as hard to hear, but with more authority.",
    },
})
