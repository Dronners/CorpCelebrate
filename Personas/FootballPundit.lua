-- Persona: Football Pundit
-- half-time analysis from the studio sofa
local _, ns = ...

ns.RegisterPersona({
    id = "pundit",
    name = "Football Pundit",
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
        "Watch the rogue here, Clive. Off the shoulder, late run into the box, and it's rolled need on a staff.",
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
        "Thank you for {buff}! What a ball that is, Clive! They've picked me out from nowhere!",
        "Thank you for {buff}. You can't teach that, Gary. That's pure instinct.",
        "Thank you for {buff}! What an assist, right into my path. I couldn't miss.",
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
        "Thanks for the {item}! Absolute quality. That's what it's all about, Clive.",
        "Thank you for the {item}. Not many would do that. It's a real captain's gesture.",
        "Cheers for the {item}! Gary, did you see that? That's a top, top team player.",
        "Thanks for the {item}, and I'll tell you what, that's what a good football club is built on.",
    },

    favours = {
        "Thanks for {favour}! Absolute quality. That's what it's all about, Clive.",
        "Thank you for {favour}. Not many would do that. It's a real captain's gesture.",
        "Cheers for {favour}! Gary, did you see that? That's a top, top team player.",
        "Thanks for {favour}, and I'll tell you what, that's what a good football club is built on.",
    },

    dings = {
        "{name}, level {level}! What a talent, Clive! And still so much room to improve. So much room.",
        "Get in! {name} has gone up to level {level}! Promotion! They'll be dancing on the tables tonight!",
        "You've got to hand it to {name}. Nobody gave them a chance of level {level}, Gary. I certainly didn't.",
        "Level {level} for {name}. It's a big step up. The boars are quicker, they're stronger, they don't give you a second on the ball.",
        "{name} has made level {level}, and I'll tell you what, there'll be some big clubs looking at that. And some big swords.",
        "{name}, level {level}! You couldn't write it! Somebody did, but you couldn't!",
        "That's level {level} for {name}, and at the end of the day, a level's a level.",
    },

    mydings = {
        "Level {level}! I've worked hard on the training ground for that, Gary. It was mostly wolves.",
        "I'm over the moon to be level {level}, Clive. But it's all about the three points. I've put them in stamina.",
        "Promoted to level {level}! People said I'd peaked. I had. I've peaked again.",
    },
})
