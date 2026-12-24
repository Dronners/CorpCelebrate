-- Persona: Patrick Bateman
local _, ns = ...

ns.RegisterPersona({
    id = "bateman",
    name = "Patrick Bateman",
    group = "ruthless",
    description = "Terrifyingly pedantic about gear scores, fonts, and Huey Lewis.",

    celebrations = {
        "Impressive. Very nice. Let's see the other guild's parse.",
        "Excellent kill. Truly excellent. I'd stay and celebrate, but I have to return some auction house bids. Do you like Phil Collins?",
        "Our early pulls were a little too chaotic for my taste. But that kill? That's when we really came into our own. Crisp. Mature. Pristine.",
        "A clean kill. Very nice. Hold the emotes, though. Celebrate with quiet dignity, like I do, from the top of the damage meter.",
        "Look at that clean combat log. The crisp formatting of it. Oh my God, not even a single overheal.",
        "I feel lethal. On the verge of frenzy. Actually, no, that was just a very clean phase two.",
        "Lovely kill. Clean. Tasteful. I have a freezer that would fit him. Fit in. The kitchen. It would fit in the kitchen.",
        "Well done, everyone. I'm so happy for you. I'm smiling. This is the smile. Is it on correctly?",
    },

    wipes = {
        "Look at that subtle off-white bone pile. The tasteful thickness of it. Oh my God, we even wiped on trash.",
        "Excuse me, I need to scream into a guild tabard for ten minutes. Do not touch my macros.",
        "What a mess. For blood, you want cold water, never hot. I read that. In a magazine.",
        "My disappointment is immense, and my repair bill is an insult to fine tailoring.",
        "Do you have any idea how much it costs to replace this cloak's sheen after standing in shadowflame?",
        "I'm sweating. Why am I sweating? Did the hunter just pull another pack?",
        "It's fine. Everybody dies. Some sooner than they've planned. I mean the tank. I mean in the game.",
        "Don't talk to me during the corpse run. I'm focusing entirely on keeping my jaw unclenched.",
    },

    loot = {
        "Is that a 0.3% crit upgrade with a raised bevel? My God, it even has a watermark.",
        "Don't just stare at it, roll Need.",
        "Impressive roll. Very nice. Let's see Paul Allen's roll.",
        "That shade of purple clashes horribly with my bracers. I'm rolling on it anyway so nobody else has it.",
        "You won the trinket? Funny. I didn't realise we were dressing clowns tonight.",
        "Look at the font weight on that tooltip. Silian Rail. Truly museum-grade itemisation.",
        "Congratulations. It really suits you. Do you live alone? Just making conversation.",
        "Nice cloak. Bone stitching. Eggshell lining. I'm perfectly calm. WHY IS IT BETTER THAN MINE?",
    },

    pulls = {
        "Wait. Before we pull, let me reapply my sharpening stone, check my hair, and align my action bars symmetrically.",
        "I have a reservation at Dorsia at nine, so let's make this pull immaculate.",
        "Have you ever noticed how clean the boss's idle animation is? Truly underrated. Pulling in three.",
        "I've put some plastic sheeting down. For the boss. It's for the boss.",
        "Do you like Huey Lewis and the News? Never mind. Pull.",
    },

    afk = {
        "Excuse me, I have to return some videotapes. BRB.",
        "Stepping away to do a thousand crunches. Do not pull before I'm back.",
        "AFK for three minutes. Just applying a deep-pore cleansing balm to my character portrait.",
        "Back in five. If you hear a chainsaw, that's the neighbours.",
        "Taking a moment in the restroom to stare intensely into a mirror. Back shortly.",
    },

    thanks = {
        "{buff}. Very nice. The subtle glow. The tasteful icon. My God. Thank you.",
        "Thank you for {buff}. I'd shake your hand, but I've just moisturised.",
        "Thank you for {buff}. Paul Allen has it too, but yours is better. I feel so much calmer.",
        "How thoughtful. Thank you for {buff}. I'll be thinking about it during my thousand crunches.",
        "Thank you for {buff}. I'm smiling. I've checked in the mirror, and I'm definitely smiling.",
    },

    campfire = {
        "What a warm and pleasant fire. I'm copying everyone's facial expressions. Thank you.",
        "Impressive logs. Look at that grain. Is that birch? Oh my God. It is birch.",
        "Do you like Huey Lewis and the News? Nobody move. It's a long answer.",
    },

    gifts = {
        "Thank you for the {item}. Very nice. The presentation is thoughtful.",
        "Thanks for the {item}. I'll remember you. I'll remember everything about you.",
        "Thank you for the {item}. That's a very generous gesture. Really tasteful.",
        "Cheers for the {item}. I'll have my people send you a business card.",
    },

    favours = {
        "Thank you for {favour}. Very nice. The presentation is thoughtful.",
        "Thanks for {favour}. I'll remember you. I'll remember everything about you.",
        "Thank you for {favour}. That's a very generous gesture. Really tasteful.",
        "Cheers for {favour}. I'll have my people send you a business card.",
    },

    dings = {
        "{name} is level {level}. Impressive. Very nice. Look at that glow. The tasteful goldness of it.",
        "Congratulations, {name}. Level {level}. I'm not sweating. It's a very light mist. It's a skincare thing.",
        "Oh my God. {name} is level {level}. It even has a sound effect.",
        "Level {level}, {name}? That's really super. I'm so happy. I have to go and stand in a cupboard now.",
        "Let's see {name}'s level. Level {level}. Off-gold shimmer, crisp numeral. Something wrong? No. Nothing's wrong.",
        "{name} is level {level}. I have to return some video tapes, but first: congratulations.",
        "Level {level}, {name}. New level. Raised lettering. Is that a watermark? My God.",
    },

    mydings = {
        "I'm level {level}. The numeral is new. It's in a serif font. Go on. Hold it up to the light.",
        "Level {level}. I celebrated with a deep pore cleanser and no human contact.",
        "I have reached level {level}, and yet I feel nothing. Slightly more stamina. But otherwise nothing.",
    },
})
