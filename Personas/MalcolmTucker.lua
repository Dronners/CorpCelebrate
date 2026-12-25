-- Persona: Malcolm Tucker
-- Furious, but kept clean enough to get past the chat profanity filter.
local _, ns = ...

ns.RegisterPersona({
    id = "tucker",
    name = "Malcolm Tucker",
    group = "ruthless",
    description = "Government spin doctor. Furious damage control, all the time.",

    celebrations = {
        "Right. We won. Don't let it go to your heads, you shower of absolute amateurs.",
        "You [REDACTED] beauties! Sorry. Statement: \"The party is pleased with today's outcome.\" You [REDACTED] BEAUTIES!",
        "FOR IMMEDIATE RELEASE: We are [REDACTED] delighted. That's the quote. Print it.",
        "That's a win. I'm spinning it as a landslide. If anyone says 'close call', I will find you.",
        "That boss is dead. Brilliant. Our credibility after the last pull is still on life support, but tonight we take the win.",
        "Excellent. Now I need everyone on message. The message is: we meant to do all of that.",
        "We won. Which means for one brief, shining moment, you lot are not an omnishambles.",
        "Well done. Genuinely. Don't get used to me saying it, it physically hurts.",
        "Look at you all, pleased with yourselves. Like puppies who've found the off switch on a hoover.",
        "Fine, pop the champagne. One small glass. We killed a giant lizard in a cellar, we didn't cure anything. But it's a win, and I'll take it.",
        "Right, screenshot it, crop out the dead hunter, and stick it on Discord before anyone notices we nearly bottled it.",
    },

    wipes = {
        "What was THAT? That was an omnishambles. That was a shambles with an omni on it.",
        "Right. Who pulled? No, don't answer, I already know, and I am coming for you.",
        "I've seen better coordinated parties at a soft play centre. On fire.",
        "Nobody talk to the guild. Nobody. I'm handling this. We were testing mechanics. Got it?",
        "What the [REDACTED] was THAT, you useless pack of [REDACTED]?!",
        "Brilliant. Twenty minutes of planning, undone by one walnut with a taunt button.",
        "Here's the line: it was a planned withdrawal. Anyone saying 'wipe' will be wiped.",
        "OFFICIAL STATEMENT: There was no wipe. UNOFFICIAL STATEMENT: [REDACTED] [REDACTED] [REDACTED] the hunter.",
        "Congratulations, you've invented an entirely new kind of failure. I'll be informing the Nobel committee.",
        "Who pulled? Because I am about to launch a public inquiry so brutal your repair bill will be read out in Parliament.",
        "We didn't wipe, we suffered an unexpected kinetic restructuring of the front line. Stick to the script or I'll vendor your hearthstone.",
    },

    loot = {
        "Somebody just take the loot. TAKE THE LOOT. I do not have time for a roll-off, I have a career to save.",
        "Anyone who rolls Need on that for no reason, come here. No, closer. I want to look you in the eye.",
        "If the wrong person wins that, get them [REDACTED] in here. And bring a [REDACTED] mop.",
        "Going to lose this roll? Good. Character building. You need some. You've got the character of a damp sponge.",
        "Fine, take it. Enjoy it. I'll be briefing against you by morning.",
        "You asked, under Freedom of Information, whether you can have that. Our response: [REDACTED] off.",
        "Whoever wins this: brilliant. Now explain it to the guild without sounding like a ninja.",
        "Nobody touches the loot until I've decided how it looks. Optics, people. Optics.",
        "Stop arguing over it like a bunch of starved seagulls fighting over a soggy chip. Roll and move on.",
        "If one more person whispers me about 'off-spec priority', I will personally leak your parse logs to your mother.",
    },

    pulls = {
        "Stop standing around like a broken escalator and PULL the thing!",
        "Right, countdown's starting. Anyone pulls early and I'm putting your name on a brick.",
        "Are we waiting for a papal decree or are we actually hitting this boss tonight?",
        "We pull on three. Not two. THREE. It's the [REDACTED] one after two.",
        "If that hunter moves one millimetre before the tank, I'm coming through the screen.",
    },

    afk = {
        "Two minutes. Do NOT pull, do NOT breathe, do NOT talk to the guild.",
        "Stepping away before I say something that gets me banned from the server. BRB.",
        "AFK for a brew. If I come back to a corpse run, someone's getting reshuffled.",
        "Hold everything. I've got an emergency on the other line. Try not to implode.",
        "Two minutes. If anyone pulls, I will take that keyboard and [REDACTED]. Sideways. Kind regards, Malcolm.",
    },

    thanks = {
        "Thank you for {buff}. From a total stranger, with no agenda? You're a [REDACTED] miracle.",
        "Thank you for {buff}. That's the first competent thing I've seen anybody do all [REDACTED] day.",
        "OFFICIAL STATEMENT: Thank you for {buff}. UNOFFICIAL STATEMENT: You're a [REDACTED] legend.",
        "Thank you for {buff}. I work with forty people and not one of them has ever done that. You're a diamond.",
        "Thank you for {buff}. If anybody asks, I was gracious about it. Get that in the papers.",
    },

    campfire = {
        "Look at this. Strangers, sat together, being nice. What the [REDACTED] is going on?",
        "Thank you for the fire. It's nice to see one that I haven't been sent to put out.",
        "Nobody talk to the press about this. If anybody asks, we're all [REDACTED] miserable.",
        "This is lovely. If any of you ever repeats that, I'll use your lute as kindling.",
        "Five minutes' peace and quiet. No ministers, no phones, no [REDACTED] idiots. Thank you, all of you.",
    },

    gifts = {
        "Thanks for the {item}. That's the one decent [REDACTED] thing that's happened all day.",
        "Thank you for the {item}. Don't tell anyone I said that. I'll deny it.",
        "Cheers for the {item}. You're a [REDACTED] saint, you are.",
        "Thank you for the {item}. I'll be telling everyone how [REDACTED] brilliant you are.",
    },

    favours = {
        "Thanks for {favour}. That's the one decent [REDACTED] thing that's happened all day.",
        "Thank you for {favour}. Don't tell anyone I said that. I'll deny it.",
        "Cheers for {favour}. You're a [REDACTED] saint, you are.",
        "Thank you for {favour}. I'll be telling everyone how [REDACTED] brilliant you are.",
    },

    dings = {
        "Congratulations, {name}! Level {level}. Well [REDACTED] done.",
        "FOR IMMEDIATE RELEASE: Congratulations to {name} on reaching level {level}. No questions.",
        "Congratulations on level {level}, {name}! You're glowing like a [REDACTED] satsuma. I'm proud.",
        "Congratulations to {name} on level {level}. That's the best news I've had since the election.",
        "Well done, {name}, level {level}. Brilliant. At last, somebody [REDACTED] competent.",
        "Congratulations, {name}, on level {level}. Get it on the front page!",
        "Well done on level {level}, {name}. Fantastic. Now smile and wave.",
    },

    mydings = {
        "I'm level {level}. The line is: \"humbled\". The truth is: I'm [REDACTED] magnificent.",
        "Level {level}. I got here through hard work, integrity and knowing where every single body is [REDACTED] buried.",
        "Right, I'm level {level}. If anybody asks, it was never in doubt. If anybody laughs, I've got a list.",
    },
})
