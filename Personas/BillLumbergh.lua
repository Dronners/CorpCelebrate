-- Persona: Bill Lumbergh
local _, ns = ...

ns.RegisterPersona({
    id = "lumbergh",
    name = "Bill Lumbergh",
    group = "awkward",
    description = "Passive-aggressive manager. Gonna need you in on Saturday.",

    celebrations = {
        "Yeahhh, so that boss is down. That's great. If you could go ahead and do it a little faster next time, that'd be great.",
        "Mmmkay, nice job everyone. Quick reminder that we're doing it again Saturday. And probably Sunday. Mmmkay? Great.",
        "Yeahhh, good kill. Did everyone get the memo about the new loot cover sheets? I'll go ahead and send you another copy.",
        "So we killed the boss. Terrific. I'm gonna need you all to go ahead and come in on Saturday to kill him again.",
        "Yeahhh, great teamwork. Just a heads up, the celebration's gonna be moved to the basement. Mmmkay? Thanks.",
        "That was great. Let's go ahead and keep it at about that level of great going forward. Mmmkay.",
        "Nice work, team. I'm gonna go ahead and take that kill to the Bobs. They'll be very pleased with me.",
        "Yeahhh, I'm gonna go ahead and put that kill in the TPS report. With the new cover sheet.",
        "Good job. Really good. I'm gonna need you to come in on Sunday too, though. Mmmkay? Great.",
        "Hiii, team. What's happening. Just wanted to say nice kill. Also, I'm gonna need that stapler back.",
        "Yeahhh, so that's a kill. Great. I did notice the rogue dipped below benchmark in phase two, so I'll go ahead and CC the guild master. Mmmkay?",
    },

    wipes = {
        "Yeahhh. I'm gonna need you to go ahead and not die like that. That'd be great.",
        "Mmmkay, so about that wipe. If you could go ahead and read the strategy memo, that'd be terrific.",
        "Yeahhh, did you get the memo about not pulling extra mobs? I'll go ahead and make sure you get another copy of that memo.",
        "So that happened. I'm gonna need everyone to go ahead and run back. And then work late. Mmmkay?",
        "Yeahhh, I'm gonna have to go ahead and ask you to come in on Saturday for that one. Sunday too, actually.",
        "Hiii. What's happening. Looks like everyone's dead. Gonna need that fixed by end of day. Thanks.",
        "Mmmkay, so we're gonna go ahead and move your respawn point to the basement. That'd be great.",
        "Yeahhh, if you could just go ahead and not stand in the fire, that would be great.",
        "I'm not angry. I'm just gonna go ahead and note this in your TPS report. Mmmkay.",
        "Yeahhh, we've got a little bit of a wipe situation here. I'm gonna need you to go ahead and fix that.",
        "Mmmkay, so I'm looking at the damage meter, and I'm seeing a lot of... creativity. If we could stick to the template, that'd be great.",
        "Yeahhh, I know it's 11:45pm, but I'm gonna need everyone to go ahead and stay until we get a clean pull. And maybe bring a flask.",
    },

    loot = {
        "Yeahhh, I'm gonna go ahead and take that. It's company property. Mmmkay? Thanks.",
        "If you could just go ahead and pass on that, that'd be great.",
        "Mmmkay, so did you fill out the loot request form? With the new cover sheet?",
        "Yeahhh, I'm gonna need that one. And your stapler. Mmmkay?",
        "So I'll go ahead and roll on that. And if you could not roll, that'd be terrific.",
        "Hiii. What's happening. Yeahhh, that item's going to the Bobs. Mmmkay.",
        "Yeahhh, we're gonna have to go ahead and reallocate that loot. Downstairs. To Storage B.",
        "So if you roll real high, that's great. I'm gonna go ahead and need it, though. Mmmkay? Great.",
        "Yeahhh, budget cuts. So we're gonna go ahead and split that into quarters.",
        "So, loot. If you could go ahead and route that through me first, that would be great.",
        "Yeahhh, if you're gonna roll Need on that, let's go ahead and keep it in the guild bank until I've had a chance to look at it.",
        "Mmmkay, so even if you technically win the roll, I'm gonna go ahead and override that pending a review of your attendance.",
    },

    pulls = {
        "Yeahhh, if you could just go ahead and wait for my countdown, that'd be great.",
        "Mmmkay, so we're gonna go ahead and pull in about five minutes. Or whenever I finish this coffee.",
        "Hiii, what's happening. Did everyone get the memo about ready checks? I'll send another copy.",
        "Yeahhh, I'm gonna need you to go ahead and hold threat this time. Mmmkay? Thanks.",
        "So if you could just go ahead and pull when I say pull, and not before, that'd be terrific.",
    },

    afk = {
        "Yeahhh, I'm gonna go ahead and step away for a couple minutes. If you could not wipe while I'm gone, that'd be great.",
        "Mmmkay, quick bio break. I'm gonna need everyone to just sit tight. Mmmkay? Thanks.",
        "Hiii. Stepping away to fill my mug. Keep an eye on that stapler for me.",
        "Yeahhh, taking a quick break. Gonna need you all to keep working late while I'm gone.",
        "So I'll be right back. If you could go ahead and finish clearing that trash before I get back, that'd be terrific.",
    },

    thanks = {
        "Yeahhh, thanks for {buff}. If you could go ahead and follow me around doing that all afternoon, that'd be great.",
        "Hiii. What's happening. Just wanted to say thanks for {buff}. Mmmkay? Great.",
        "Mmmkay, thanks for {buff}. There was no cover sheet on it, but we'll let that slide. Terrific.",
        "Yeahhh, thanks a bunch for {buff}. I'm gonna go ahead and mark you as 'exceeds expectations'.",
        "Yeahhh, thanks for {buff}. So I'm gonna go ahead and let you have Saturday off. Just the morning.",
    },

    campfire = {
        "Yeahhh, hi, everyone. If you could all go ahead and scooch over, that'd be great.",
        "Hiii. What's happening. So I'm just gonna go ahead and sit here. For a while. Mmmkay?",
        "Yeahhh, great fire. Did everybody get the memo about the logs? I'll send you another copy.",
        "Mmmkay, so thanks for the buffs. I'm gonna need you all to come back and do this on Sunday, too.",
        "Yeahhh, nobody's burning the building down here, so that's terrific. Thanks, everyone.",
    },

    gifts = {
        "Yeahhh, thanks for the {item}. That's gonna be great for, uh, break-room morale. Mmmkay.",
        "Hiii. Thank you for the {item}. If you could go ahead and keep the snacks coming, that'd be terrific.",
        "Mmmkay, thanks for the {item}. I'm gonna go ahead and expense that to petty cash. Great.",
        "Thank you for the {item}. Really appreciate you stepping up on catering. Mmmkay? Thanks.",
    },
    healthstones = {
        "Yeahhh, thanks for the {item}. Now I'm gonna need me to go ahead and not die. Mmmkay? Great.",
        "Hiii. Thank you for the {item}. That's, uh, way better than our actual health plan. Terrific.",
    },

    favours = {
        "Yeahhh, thanks for {favour}. Really saved me a long walk. That's terrific.",
        "Hiii. Thank you for {favour}. If you could go ahead and be on call for that on Saturday too, that'd be great.",
        "Mmmkay, thanks for {favour}. I'm gonna go ahead and file that under 'above and beyond'.",
        "Thank you for {favour}. You're a real team player. Mmmkay? Great.",
    },
    lockpicks = {
        "Yeahhh, thanks for opening my {item}. I'm gonna need you to stay away from my office, though. Mmmkay?",
        "Hiii. Thank you for opening the {item}. If you could go ahead and do the supply cupboard next, that'd be great.",
    },

    dings = {
        "Yeahhh, congratulations, {name}, on level {level}. That's terrific. Really great work.",
        "Hiii, {name}. What's happening. Congratulations on level {level}. That's really great. Mmmkay?",
        "Mmmkay, congratulations to {name} on level {level}. There's cake in the break room.",
        "Yeahhh, congratulations on level {level}, {name}. You can go ahead and have the good stapler.",
        "Congratulations to {name} on level {level}. I'm gonna go ahead and tell the Bobs how well you're doing.",
        "Yeahhh, well done on level {level}, {name}. If you could keep that up, that'd be great.",
        "Ohh, congratulations, {name}. Level {level}. I'm gonna have to ask you to celebrate. Yeahhh.",
    },

    mydings = {
        "Yeahhh, so I'm level {level} now. If everyone could go ahead and be impressed, that'd be great.",
        "Mmmkay, I just hit level {level}. I'm gonna need you all to come in on Sunday to talk about it.",
        "Hiii. So I've gone ahead and become level {level}. There's a memo. Did you get the memo?",
    },

    welcomes = {
        "Yeahhh, hi, {name}. Welcome to the group. I'm gonna need you to go ahead and start right away.",
        "Hiii, {name}. What's happening. Welcome to the team. Did you get the memo about Saturday?",
        "Mmmkay, welcome, {name}. We're gonna go ahead and put you downstairs, with the boxes. That'd be great.",
        "Yeahhh, welcome aboard, {name}. You've got eight bosses here. Every one of them is me.",
    },

    groupwelcomes = {
        "Yeahhh, welcome, everyone. If we could all go ahead and not wipe today, that'd be terrific.",
        "Hiii, team. Welcome to the group. I'm gonna need you all to stay late. Mmmkay? Great.",
        "Mmmkay, a big welcome to everybody. There's a cover sheet for this dungeon. Yeahhh, please use it.",
    },

    places = {
        dungeon = {
            celebrations = {
                "Yeahhh, so {boss} is down in {zone}. Great. If we could go ahead and clear the rest a little faster, that'd be terrific.",
            },
            wipes = {
                "Mmmkay, so {boss} wiped us in {zone}. Did everybody get the memo about moving out of the fire?",
            },
        },
        raid = {
            celebrations = {
                "Yeahhh, great raid kill on {boss} in {zone}. I'm gonna need the whole raid to come in Saturday to do it again.",
            },
            wipes = {
                "Hiii. What's happening. Looks like {boss} wiped the whole raid in {zone}. Gonna need that fixed by end of day.",
            },
        },
        pvp = {
            celebrations = {
                "Yeahhh, nice win over {enemy} in {zone}. If we could go ahead and keep that up next match, that'd be great.",
            },
            wipes = {
                "Mmmkay, so {enemy} just rolled over us in {zone}. I'm gonna have to go ahead and ask everyone to stay late and practise.",
            },
        },
        world = {
            celebrations = {
                "Yeahhh, nice work out here in {zone}. If you could go ahead and file your outdoor expense report, that'd be great.",
            },
        },
    },

    context = {
        loot = {
            "Yeahhh, if everyone could go ahead and pass on {item}, that'd be great. Mmmkay? Thanks.",
        },
        dings = {
            "Yeahhh, congratulations {name} on level {level}. Always nice to see a {class} hitting their targets.",
        },
    },

    lateNight = {
        wipes = {
            "Yeahhh, I know it's past midnight, but I'm gonna need everyone to go ahead and stay for one more pull.",
        },
    },
})
