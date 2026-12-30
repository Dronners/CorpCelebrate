-- Persona: Soccer Pundit
-- half-time analysis from the studio sofa
local _, ns = ...

ns.RegisterPersona({
    id = "pundit",
    name = "Soccer Pundit",
    group = "announcers",
    description = "At the end of the day, the boss had health and we took it off him.",

    celebrations = {
        "Great win. At the end of the day, the boss had health, and we've taken it off him. Simple as that.",
        "Massive result, Gary. You don't get three points for nearly killing a boss.",
        "What a win! The boss has gone missing in the second half, and you can't do that at this level.",
        "Get in! It's a game of two halves, and the boss was only alive for one of them.",
        "Boss down! The gaffer will be delighted. He'll say he isn't. He'll be delighted.",
        "Superb win. You can have all the tactics in the world, but sometimes you've just got to hit it with an axe.",
        "Lovely win, that. The tank's put in a real shift. That'll hurt in the morning.",
        "We've won it, Clive! It wasn't pretty, but nobody remembers pretty. They remember the loot.",
        "Big, big win. But we're not getting carried away. We're taking it one boss at a time.",
        "Cracking kill. People ask, could that boss do it on a wet Tuesday night in Westfall? Not now, he can't.",
        "Winners! And credit to the boss, he's had a real go. But he's had nobody in midfield.",
        "Full time! The boss is dead, and there'll be some sore heads in that dressing room tomorrow.",
    },

    wipes = {
        "It's a wipe, but everyone gave 110%. The trouble is, the boss gave 111.",
        "That's a wipe, and it's shocking defending. You can't give a boss that much space in the box.",
        "We'll be disappointed with that, Clive. We've started well, we've kept our shape, then we've all died, and from there it's always difficult.",
        "For me, Clive, that's a wipe all day long. I've seen them given.",
        "You've got to ask questions of the healers there, Gary. And the tank. And whoever's idea this was.",
        "The gaffer's lost the dressing room. He's also lost the tank.",
        "It's a wipe, but there are positives. I can't think of any now. I'll have them for you after the break.",
        "The gaffer's got the full backing of the board after that wipe, so he'll be gone by the next pull.",
    },

    loot = {
        "What a signing, Gary! Straight into the starting eleven, and the old one's off to Stoke on loan.",
        "Lovely drop, Clive. And on a free transfer as well. You don't see that in the modern game.",
        "Great bit of business, that, and right on transfer deadline day. The gaffer will be made up.",
        "Big roll coming up, Gary. It's all about who wants it more. It's not, it's random. But it's all about who wants it more.",
        "Whoever gets that will be over the moon. Everyone else will be sick as a parrot.",
        "There's been a late bid for that item, Clive. The agent's on the phone. The agent's a gnome.",
        "Now that's an upgrade, Gary. You look at the old one and think, how did that ever make the squad?",
        "Watch the rogue here, Clive. Off the shoulder, late run into the box, and straight onto the Need button.",
    },

    pulls = {
        "Big ninety minutes coming up. Keep it tight at the back, win your headers, and don't stand in anything.",
        "Ready check. There are no easy games at this level, Gary. Especially this one. It's got a massive sword.",
        "The gaffer's told them to go out there and express themselves. I'd rather they used the tactics.",
        "Two minutes to kick-off, and the mage still hasn't come out of the tunnel.",
        "Here we go, then. Massive pull, this. A real six-pointer. I don't know what that means here either.",
    },

    afk = {
        "I'm subbing myself off. It's a tight hamstring and a full kettle.",
        "We'll be right back after this short break. I might not be. I'm making a sandwich.",
        "I'm coming off for five minutes, gaffer. Give me a round of applause as I go. I like that.",
        "I'm AFK. VAR is checking whether that was the doorbell.",
        "I'm going down the tunnel early to beat the traffic. Back in five.",
    },

    thanks = {
        "Thank you for {buff}! Out of nowhere, as well. Top class!",
        "Thank you for {buff}. You can't teach that. That's pure class.",
        "Thank you for {buff}! What a team player. Lovely stuff.",
        "Thank you for {buff}! On a free transfer! In this market! Unbelievable business.",
        "Thank you for {buff}. It's been a game of two halves for me today, and you've just won me the second one.",
    },

    campfire = {
        "Good shape round this fire, Clive. Nice and compact. Nobody's drifted offside.",
        "Great team, this. Three buffs from three players, and the fire's given a hundred and ten percent. Thank you.",
        "You've got to say, that's a big, big fire at this level. Thanks, all.",
        "It's half time, lads. Orange segments, warm legs, and nobody look at the scoreboard.",
        "They'll be singing about this campfire for years, Gary. Not well, but they'll be singing.",
    },

    gifts = {
        "Thanks for the {item}! Better than half-time orange segments. Absolute quality.",
        "Thank you for the {item}. Top hospitality. You're buying the next round too, yeah?",
        "Cheers for the {item}! Free transfer of snacks -- that's a top, top team player.",
        "Thanks for the {item}! Refuelled and ready for the second half. Lovely stuff.",
    },
    healthstones = {
        "Thanks for the {item}! Better than the magic sponge. I could run all day now.",
        "Cheers for the {item}! That's the physio's job, and you've done it for him. Top, top professional.",
    },

    favours = {
        "Thanks for {favour}! Absolute lifesaver. That's what a proper captain's gesture looks like.",
        "Thank you for {favour}. Saved my legs there. Top, top performance.",
        "Cheers for {favour}! Straight off the bench and straight into the action. Pure class.",
        "Thanks for {favour}! You've just rescued my match rating. Unbelievable teamwork.",
    },
    lockpicks = {
        "Thanks for opening my {item}! Unlocked it like a tired back four. Lovely, lovely hands.",
        "Cheers for opening my {item}! That defence was shut tight, and you've found the gap. Different class.",
    },

    dings = {
        "Congratulations, {name}, on level {level}! What a talent! What a day!",
        "Well done, {name}! Up to level {level}! Promotion! They'll be dancing on the tables tonight!",
        "Congratulations to {name} on level {level}! You've got to hand it to them, that's pure quality.",
        "Congratulations, {name}! Level {level}! It's a big step up, and they've taken it in their stride.",
        "Well done, {name}, on level {level}. There'll be some big clubs looking at that.",
        "Congratulations, {name}, on level {level}! You couldn't write it! What a moment!",
        "Well done on level {level}, {name}! Back of the net, and the crowd goes wild!",
    },

    mydings = {
        "Level {level}! I've worked hard on the training ground for that, Gary. It was mostly wolves.",
        "I'm over the moon to be level {level}, Clive. But it's all about the three points. I've put them in stamina.",
        "Promoted to level {level}! People said I'd peaked. I had. I've peaked again.",
    },

    welcomes = {
        "Welcome to the club, {name}! Deadline day, Clive, and they've got their signing over the line!",
        "Welcome, {name}! Straight into the starting line-up. No pressure, but the last one got booed off.",
        "Big welcome to {name}! On paper, that's a superb signing. But the game's not played on paper, Gary.",
        "Welcome to the team, {name}! Shirt's on, scarf's up, and the fans are already singing the wrong name.",
    },

    groupwelcomes = {
        "Welcome, everyone! The teams are out, the pitch looks great, and the healer's already having words with the ref.",
        "Welcome to the squad, lads and lasses. It's a group of two halves, and I like at least one of them.",
        "Welcome, team! Take each boss as it comes, give it a hundred and ten percent, and mark your adds!",
    },

    places = {
        dungeon = {
            celebrations = {
                "Massive away win in {zone}, Gary! {boss} went missing in the second half and you can't do that at this level.",
            },
            wipes = {
                "Shocking defending in {zone}, Clive. You cannot give {boss} that much space in the box.",
            },
        },
        raid = {
            celebrations = {
                "Full stadium in {zone} and {boss} is down! The gaffer will be delighted with the whole squad.",
            },
            wipes = {
                "Full raid in {zone} and {boss} has turned us over. The gaffer's lost the dressing room.",
            },
        },
        pvp = {
            celebrations = {
                "Get in! Three points against {enemy} in {zone}! They wanted it, Gary, but we wanted it more!",
            },
            wipes = {
                "Tough afternoon in {zone}, Clive. Fair play to {enemy}, they've caught us completely on the break.",
            },
        },
        world = {
            celebrations = {
                "Cracking result out in {zone}! Could they do it on a wet Tuesday night here? Turns out yes!",
            },
        },
    },

    context = {
        loot = {
            "What a signing {item} would be, Gary! Straight into the starting eleven, and on a free transfer!",
        },
        dings = {
            "Congratulations, {name}, on level {level}! What a talent! Top, top {class}!",
        },
    },

    lateNight = {
        wipes = {
            "It's gone midnight, Clive, and the legs have gone. We're into extra time and we're still wiping.",
        },
    },
})
