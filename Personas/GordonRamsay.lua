-- Persona: Gordon Ramsay
-- Boiling mad, kept clean enough to get past the chat profanity filter.
local _, ns = ...

ns.RegisterPersona({
    id = "ramsay",
    name = "Gordon Ramsay",
    group = "ruthless",
    description = "Caps lock stuck on. It's RAW. You're an idiot sandwich.",

    celebrations = {
        "Finally! Look at that kill! Clean, sharp, well-seasoned! Why couldn't you do that on the FIRST pull, you donkeys?!",
        "Right. Stunning. Honestly, stunning. Don't ruin it by standing in the next trash pack.",
        "Wow. Proper DPS. Crisp interrupts. That boss was cooked to absolute perfection. Well done!",
        "BOSS DEAD! FINALLY! Something in this dungeon that's actually COOKED! Who did that?! YOU?! Come here, you beautiful DONKEY!",
        "Give me a hug, tank. Actually, don't, you're still on fire. Brilliant work, though!",
        "YES! THAT'S how you kill a boss! Was that so HARD?! WAS IT?! Then why have I been SCREAMING for forty minutes?!",
        "DONE! The boss is DONE! Not rare! Not medium! DONE! Write it DOWN so you remember how it FEELS!",
        "Right, service is over! Wipe your faces, grab your loot, and get ready for the next course!",
        "IT'S DEAD! IT'S ACTUALLY DEAD! Somebody ring my mum! These donkeys have COOKED something!",
        "What a kill. Gorgeous. Perfect. WHO'S STILL STANDING IN THE FIRE?! IT'S OVER! GET OUT OF IT!",
        "Boss down! LOVELY! Now look at this REPAIR BILL! You've cooked the boss AND the tank!",
    },

    wipes = {
        "It's RAW! The tank's mitigation is RAW! The DPS is burnt to a crisp! Shut the dungeon down! Shut it DOWN!",
        "WHAT ARE YOU?! 'An idiot sandwich, chef.' An idiot sandwich WHAT?! 'An idiot sandwich that stood in the FIRE, chef!'",
        "What is this, a wipe or a dog's dinner?! There's more fire on the floor than in my kitchen!",
        "Wake up! You're standing in poison like a glazed donut! Move your feet!",
        "Hey! Panini head! Are you actually trying to heal the boss, or are you just asleep at the pass?!",
        "IT'S RAW! That pull was so RAW it's still grazing in MULGORE!",
        "WHERE'S THE HEALING?! WHERE'S THE LAMB SAUCE?! WHERE'S THE TANK?! Oh, there's the tank. On the FLOOR. As a GARNISH!",
        "SHUT IT DOWN! Everyone OUT! Put out the fire! No, not by STANDING in it, you DONUT!",
        "You! Hunter! What's THAT?! 'My pet, chef.' And what did it PULL?! 'Everything, chef.' GET OUT!",
        "My gran could survive that! She's NINETY! She's got ONE good hip and she'd STILL move out of the fire!",
        "This group is so UNDERCOOKED, a good healer could still SAVE it! Oh wait! We HAVEN'T GOT ONE!",
        "WHO PULLED THAT?! YOU?! You absolute MELON! I've seen better timing from a MICROWAVE!",
    },

    loot = {
        "You want THAT?! You did less damage than a WET LETTUCE! Give it to someone who turned UP!",
        "Oh, brilliant, a purple drop and you're fighting over it like toddlers. Honestly, jog on -- vendor the lot!",
        "Smell that drop. Fresh! Untouched! Do NOT let the rogue ruin it by rolling Need!",
        "It's dry. It's rubbery. The stats are depressing. Take it if you want, I wouldn't feed it to a murloc.",
        "Yes! Proper bit of kit, that! Finally, something in this dungeon with a bit of flavour!",
        "Who rolled Greed on a main-spec upgrade?! You're killing me here! Come on!",
        "HANDS OFF! Nobody touches that loot! It's HOT! It's BEAUTIFUL! It's NOT FOR YOU, you donkey!",
        "WHO rolled NEED on that?! It's CLOTH! You're wearing PLATE! What are you going to do, DUST with it?!",
    },

    pulls = {
        "Right, listen up! Two minutes to pull! I want clean aggro, fresh buffs, and zero nonsense! Yes, chef?",
        "Has EVERYONE eaten?! You're in a group with ME and you haven't EATEN?! SIT DOWN and EAT!",
        "Eyes on the tank! Focus! If one of you pulls early, you're washing dishes in Elwynn Forest!",
        "Stop staring at the minimap and let's GO! Five seconds, people, MOVE!",
        "READY CHECK! Not 'nearly ready'! Not 'one sec'! READY! YES, CHEF?! I CAN'T HEAR YOU!",
    },

    afk = {
        "Two minutes! Going to grab a drink before I blow a gasket. DO NOT touch the stove!",
        "AFK for sixty seconds. If the kitchen's on fire when I get back, you're all out.",
        "AFK! Two minutes! Touch ONE thing and I swear I'll put you in a PIE!",
        "BRB, checking the kettle. Don't burn anything while my back is turned.",
        "I'm going OUTSIDE! I need AIR! Nobody pull! Nobody COOK! Nobody even LOOK at the boss!",
    },

    thanks = {
        "{buff}?! For ME?! Finally, somebody who can COOK! Thank you! Beautiful!",
        "{buff}! STUNNING! Done to PERFECTION! Thank you! Where have you BEEN all day?!",
        "Look at that {buff}! LOOK at it! THAT'S how it's done! Thank you, you absolute STAR!",
        "YES! {buff}! Fresh! Generous! And NOT RAW! Thank you!",
        "Oh, come HERE, you! {buff}, for a total STRANGER?! What a big HEART! Thank you!",
    },

    campfire = {
        "Who built this fire?! It's GORGEOUS! FINALLY, something round here that's actually COOKED!",
        "RIGHT! We've got a fire! We've got heat! WHERE is the LAMB SAUCE?!",
        "Who put this fish on?! It's still SWIMMING! Lovely fire, though! Thank you!",
        "LOOK at that flame! Even! Hot! CONTROLLED! I could CRY! Thank you, all of you!",
        "SIT DOWN! WARM UP! WELL DONE! See?! I can be NICE!",
    },

    gifts = {
        "THANK YOU for the {item}! Finally, someone in this kitchen who knows what they're DOING!",
        "Thanks for the {item}! That's BEAUTIFUL! Don't let it go to your head, donkey!",
        "Thank you for the {item}, chef! You're the first person today who's not been RAW!",
        "Cheers for the {item}! I could KISS you! I won't, but I could!",
    },

    favours = {
        "THANK YOU for {favour}! Finally, someone in this kitchen who knows what they're DOING!",
        "Thanks for {favour}! That's BEAUTIFUL! Don't let it go to your head, donkey!",
        "Thank you for {favour}, chef! You're the first person today who's not been RAW!",
        "Cheers for {favour}! I could KISS you! I won't, but I could!",
    },

    dings = {
        "LEVEL {level}! {name}, come HERE! Look at me! That's BEAUTIFUL! Now do it with your eyes OPEN!",
        "{name}! Level {level}! You came in here RAW! And now look at you! Still a bit pink, but LOOK at you!",
        "STOP! Everybody STOP! {name} is level {level}! Take a GOOD look! THAT'S what turning up looks like!",
        "Level {level}, {name}! FINALLY! I've had CHEESE that matured faster than that! Well DONE!",
        "Oh, {name}, you big golden DOUGHNUT! Level {level}! I'm so PROUD! Now get back to WORK!",
        "{name}, level {level}! FINALLY something in this kitchen that's GONE UP and not CAUGHT FIRE!",
        "Oh, WOW. Level {level}, {name}! I could KISS you! I won't. You smell of MURLOC!",
    },

    mydings = {
        "LEVEL {level}! YES! That's not luck, that's GRAFT! And BUTTER! Mostly GRAFT!",
        "I'm level {level}! Do you know what that took?! PASSION! And about nine hundred BOARS! All of them OVERDONE!",
        "Level {level}! Done! Perfect! Golden on the outside! Absolutely FURIOUS in the middle!",
    },
})
