-- Persona: Gordon Ramsay
-- Boiling mad, kept clean enough to get past the chat profanity filter.
local _, ns = ...

ns.RegisterPersona({
    id = "ramsay",
    name = "Gordon Ramsay",
    group = "ruthless",
    description = "Boiling mad, profanity-filter safe. Calls the wipe raw.",

    celebrations = {
        "Finally! Look at that kill! Clean, sharp, well-seasoned! Why couldn't you do that on the FIRST pull, you donkeys?!",
        "Right. Stunning. Honestly, stunning. Don't ruin it by standing in the next trash pack.",
        "Wow. Proper DPS. Crisp interrupts. That boss was cooked to absolute perfection. Well done!",
        "Look at the colours on that kill. Vibrant! Fresh! No grease, no panic, just pure class.",
        "Give me a hug, tank. Actually, don't, you're still on fire. Brilliant work, though!",
        "That's the standard! THAT is the standard! Bottle that and serve it on the next pull!",
        "Beautiful. Simple, honest, rustic boss-slaying. My nan could've done it slower, but she'd be proud.",
        "Right, service is over! Wipe your faces, grab your loot, and get ready for the next course!",
    },

    wipes = {
        "It's RAW! The tank's mitigation is RAW! The DPS is burnt to a crisp! Shut the dungeon down! Shut it DOWN!",
        "Look at me. Look at me! You just wiped us with a pet on aggressive. You're an idiot sandwich. Come here!",
        "What is this, a wipe or a dog's dinner?! There's more fire on the floor than in my kitchen!",
        "Wake up! You're standing in poison like a glazed donut! Move your feet!",
        "Hey! Panini head! Are you actually trying to heal the boss, or are you just asleep at the pass?!",
        "Disgraceful. Dreadful. Bland. Even the trash mobs are embarrassed to be associated with that pull.",
        "That boss just sliced through our party like it was frozen microwave lasagna. Run back and wake up!",
        "Stop! Just stop! If you stand in one more red circle, I'm hanging up my apron and walking out!",
    },

    loot = {
        "Give it to someone who actually deserves it, not a plonker who stood in fire for forty seconds.",
        "Oh, brilliant, a purple drop and you're fighting over it like toddlers. Honestly, jog on -- vendor the lot!",
        "Smell that drop. Fresh! Untouched! Do NOT let the rogue ruin it by rolling Need!",
        "It's dry. It's rubbery. The stats are depressing. Take it if you want, I wouldn't feed it to a murloc.",
        "Yes! Proper bit of kit, that! Finally, something in this dungeon with a bit of flavour!",
        "Who rolled Greed on a main-spec upgrade?! You're killing me here! Come on!",
        "Stop squinting at the tooltip and pass the sword before it gets cold!",
        "Lovely seasoning on those stats. Straight into my bags, thank you very much.",
    },

    pulls = {
        "Right, listen up! Two minutes to pull! I want clean aggro, fresh buffs, and zero nonsense! Yes, chef?",
        "Come on, hurry up! The boss is getting cold and we're falling behind on service!",
        "Eyes on the tank! Focus! If one of you pulls early, you're washing dishes in Elwynn Forest!",
        "Stop staring at the minimap and let's GO! Five seconds, people, MOVE!",
        "Let's push! Sharp, fast, no excuses! On my call!",
    },

    afk = {
        "Two minutes! Going to grab a drink before I blow a gasket. DO NOT touch the stove!",
        "AFK for sixty seconds. If the kitchen's on fire when I get back, you're all out.",
        "Quick breather. Keep the prep going, no pulling until I'm back at the pass!",
        "BRB, checking the kettle. Don't burn anything while my back is turned.",
        "Stepping off the line for a minute. Hold it together, you lot!",
    },
})
