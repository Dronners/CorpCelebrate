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
        "Lovely kill. Clean. Tasteful. I'm going to have it printed on a business card. Off-white. Raised lettering.",
        "Well done, everyone. I'm so happy for you. I'm smiling. This is the smile. Is it on correctly?",
    },

    wipes = {
        "Look at that subtle off-white bone pile. The tasteful thickness of it. Oh my God. It's us.",
        "Excuse me, I need to scream into a guild tabard for ten minutes. Do not touch my macros.",
        "What a mess. My suit is ruined. My hair is ruined. Nobody look at me until I've moisturised.",
        "My disappointment is immense, and my repair bill is an insult to fine tailoring.",
        "Do you have any idea how much it costs to replace this cloak's sheen after standing in shadowflame?",
        "I'm sweating. Why am I sweating? Did the hunter just pull another pack?",
        "It's fine. I'm fine. I'm completely calm. I've only snapped two pens.",
        "Don't talk to me during the corpse run. I'm focusing entirely on keeping my jaw unclenched.",
    },

    loot = {
        "Is that a 0.3% crit upgrade with a raised bevel? My God, it even has a watermark.",
        "Don't just stare at it, roll Need.",
        "Impressive drop. Very nice. Let's see Paul Allen's drop.",
        "That shade of purple clashes horribly with my bracers. I'm rolling on it anyway so nobody else has it.",
        "You're rolling on that? Funny. I didn't realise we were dressing clowns tonight.",
        "Look at the font weight on that tooltip. Silian Rail. Truly museum-grade itemisation.",
        "It would really suit you. Almost as much as it suits me. I'm rolling Need.",
        "Look at it. Bone stitching. Eggshell trim. I'm perfectly calm. WHY IS IT BETTER THAN MINE?",
    },

    pulls = {
        "Wait. Before we pull, let me reapply my sharpening stone, check my hair, and align my action bars symmetrically.",
        "I have a reservation at Dorsia at nine, so let's make this pull immaculate.",
        "Have you ever noticed how clean the boss's idle animation is? Truly underrated. Pulling in three.",
        "I've warmed up, I've moisturised and I've checked my hair twice. Pull.",
        "Ready check. I've chosen some music for this one: Huey Lewis and the News. Pull when I nod.",
    },

    afk = {
        "Excuse me, I have to return some videotapes. BRB.",
        "Stepping away to do a thousand crunches. Do not pull before I'm back.",
        "AFK for three minutes. Just applying a deep-pore cleansing balm to my character portrait.",
        "Back in five. I need to check whether anyone has a better business card than me.",
        "Taking a moment in the restroom to stare intensely into a mirror. Back shortly.",
    },

    thanks = {
        "Thank you for {buff}. Very nice. The subtle glow. The tasteful icon. Impressive.",
        "Thank you for {buff}. I'd shake your hand, but I've just moisturised.",
        "Thank you for {buff}. It's even better than Paul Allen's. You've made my day.",
        "Thank you for {buff}. How thoughtful. You have excellent taste.",
        "Thank you for {buff}. I'm genuinely smiling. That doesn't happen often.",
    },

    campfire = {
        "What a warm and pleasant fire. I'm practising my friendly face. Is it working? Thank you.",
        "Impressive logs. Look at that grain. Is that birch? Oh my God. It is birch.",
        "Do you like Huey Lewis and the News? Get comfortable, I have a lot to say. Thanks for the fire.",
    },

    gifts = {
        "Thank you for the {item}. Very nice. The presentation is thoughtful.",
        "Thanks for the {item}. That was really very kind. I'm impressed.",
        "Thank you for the {item}. That's a very generous gesture. Really tasteful.",
        "Cheers for the {item}. I'll have my people send you a business card.",
    },

    favours = {
        "Thank you for {favour}. Very nice. Flawless execution.",
        "Thanks for {favour}. That was really very kind. I'm impressed.",
        "Thank you for {favour}. That's a very generous gesture. Really tasteful.",
        "Cheers for {favour}. I'll have my people send you a business card.",
    },

    dings = {
        "Congratulations, {name}. Level {level}. Impressive. Very nice.",
        "Congratulations, {name}, on level {level}. The tasteful gold of that glow. Flawless.",
        "Oh my God. Congratulations, {name}, on level {level}. It even has a sound effect.",
        "Well done on level {level}, {name}. That's really super. I'm so happy for you.",
        "Congratulations to {name} on level {level}. Crisp numeral. Excellent choice.",
        "Congratulations, {name}, on level {level}. I'd shake your hand, but I've just moisturised.",
        "Well done, {name}. Level {level}. Raised lettering. Truly impressive.",
    },

    mydings = {
        "I'm level {level}. The numeral is new. It's in a serif font. Go on. Hold it up to the light.",
        "Level {level}. I celebrated with a deep pore cleanser and no human contact.",
        "I have reached level {level}, and yet I feel nothing. Slightly more stamina. But otherwise nothing.",
    },
})
