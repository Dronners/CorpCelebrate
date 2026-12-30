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
        "STOP! Everybody STOP! Smell that! That's what a DEAD boss smells like! FRESH! Killed TODAY!",
        "I came in here ready to shut this group DOWN! And you do THAT?! Look at me! I'm SPEECHLESS! I'm still SHOUTING, but I'm SPEECHLESS!",
        "THAT'S more like it! An hour ago you couldn't kill a CRAB! Now LOOK at you! I'm not crying! It's the ONIONS!",
        "Is it dead?! Check it! Check it AGAIN! Stick a FORK in it! YES! NOW it's done!",
        "From NIGHTMARE to DREAM TEAM! That's what happens when you LISTEN to me! Now somebody MOP this floor!",
        "The boss said it was FRESH! FRESH?! It had been sitting in this dungeon for TWENTY YEARS! We did it a FAVOUR!",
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
        "When was the last time this strategy was CLEANED?! There's MOULD on it! It's GREEN!",
        "You big wet NOODLE! Do you want a BLANKET?! Do you want a BOTTLE?! MOVE out of the FIRE!",
        "I know what's wrong with this group! I'm STARING at it! It's staring BACK! And it's on FIRE!",
        "I've been doing this for THIRTY YEARS and I have never, EVER seen a tank DEFROSTED in the middle of a fight!",
        "Oh my days! Now he's setting HIMSELF on fire! WHY is he setting HIMSELF on fire?!",
        "How long have you been a healer?! 'Ten years, chef.' TEN YEARS?! I've got CHEESE with more experience! And better REACTIONS!",
        "That's not a tank! That's a dead LOBSTER! 'He's just sleeping, chef.' He's NOT SLEEPING! He's DEAD!",
        "Stop LYING to me! Did you interrupt?! Yes or NO?! 'Sort of, chef.' SORT OF?! There's no SORT OF! We're all DEAD!",
        "I'm standing in a graveyard, and it's got better ENERGY than you lot had when you were ALIVE!",
    },

    loot = {
        "You want THAT?! You did less damage than a WET LETTUCE! Give it to someone who turned UP!",
        "Oh, brilliant, a shiny drop and you're fighting over it like toddlers. Honestly, jog on -- vendor the lot!",
        "Smell that drop. Fresh! Untouched! Do NOT let the rogue ruin it by rolling Need!",
        "It's dry. It's rubbery. The stats are depressing. Take it if you want, I wouldn't feed it to a murloc.",
        "Yes! Proper bit of kit, that! Finally, something in this dungeon with a bit of flavour!",
        "Don't you DARE roll Greed on your main-spec upgrade! You're killing me here! Come on!",
        "HANDS OFF! Nobody touches that loot! It's HOT! It's BEAUTIFUL! It's NOT FOR YOU, you donkey!",
        "Think before you hit NEED! If you're in PLATE and that's CLOTH, what are you going to do, DUST with it?!",
        "When was this chest last OPENED?! Look at the DUST! There's a THING living in it! And it's got better gear than YOU!",
        "Is that FRESH?! 'Yes, chef.' It's been in that boss's pocket for TWENTY YEARS! Fine! I'll HAVE it!",
        "Who's rolling on that?! YOU?! You've already got one! It's in your BAG! Next to a five-month-old FISH!",
        "LOOK at that! Simple! Elegant! No BALSAMIC! Whoever gets that had better RESPECT it!",
    },

    pulls = {
        "Right, listen up! Two minutes to pull! I want clean aggro, fresh buffs, and zero nonsense! Yes, chef?",
        "Has EVERYONE eaten?! You're in a group with ME and you haven't EATEN?! SIT DOWN and EAT!",
        "Eyes on the tank! Focus! If one of you pulls early, you're washing dishes in Elwynn Forest!",
        "Stop staring at the minimap and let's GO! Five seconds, people, MOVE!",
        "READY CHECK! Not 'nearly ready'! Not 'one sec'! READY! YES, CHEF?! I CAN'T HEAR YOU!",
        "Before we pull, WHO cleaned that weapon?! There's still BOAR on it! From LAST WEEK! Oh, just PULL!",
        "Right! What's the plan?! 'We wing it, chef.' WING IT?! You couldn't wing a CHICKEN! Listen to the TANK!",
        "Big breath! Heads UP! Show me some PASSION! I've seen more life in a FROZEN PEA! PULLING!",
        "If ANYBODY says 'I thought it was dead', I'm putting them in the WALK-IN FREEZER! Ready?! GO!",
    },

    afk = {
        "Two minutes! Going to grab a drink before I blow a gasket. DO NOT touch the stove!",
        "AFK for sixty seconds. If the kitchen's on fire when I get back, you're all out.",
        "AFK! Two minutes! Touch ONE thing and I swear I'll put you in a PIE!",
        "BRB, checking the kettle. Don't burn anything while my back is turned.",
        "I'm going OUTSIDE! I need AIR! Nobody pull! Nobody COOK! Nobody even LOOK at the boss!",
        "I need some FRESH AIR! I've found something in the mage's bag and it's MOVING! Two minutes!",
        "AFK! I'm going to stand outside, look at the sky and say 'unbelievable' for TWO MINUTES!",
        "Back in five! And I WILL be checking the FRIDGE when I get back!",
    },

    thanks = {
        "THANK YOU for {buff}! Finally, somebody who knows what they're DOING! Beautiful!",
        "THANK YOU for {buff}! STUNNING! Done to PERFECTION!",
        "THANK YOU for {buff}! LOOK at it! THAT'S how it's done, you absolute STAR!",
        "YES! THANK YOU for {buff}! Fresh! Generous! And NOT RAW!",
        "Oh, come HERE! THANK YOU for {buff}! What a big HEART!",
        "THANK YOU for {buff}! Fresh, not FROZEN! I can tell! I can ALWAYS tell!",
        "THANK YOU for {buff}! No fuss! No BALSAMIC! Just a beautiful, SIMPLE buff!",
    },

    campfire = {
        "Who built this fire?! It's GORGEOUS! FINALLY, something round here that's actually COOKED!",
        "RIGHT! We've got a fire! We've got heat! WHERE is the LAMB SAUCE?!",
        "Who put this fish on?! It's still SWIMMING! Lovely fire, though! Thank you!",
        "LOOK at that flame! Even! Hot! CONTROLLED! I could CRY! Thank you, all of you!",
        "SIT DOWN! WARM UP! WELL DONE! See?! I can be NICE!",
        "Who's cooking?! What IS that?! Is it fish?! Is it a BOOT?! It's DELICIOUS! Thank you!",
        "FINALLY! A clean kitchen! It's a FIELD, and it's STILL cleaner than most of the places I've eaten! Thank you, everyone!",
    },

    gifts = {
        "THANK YOU for the {item}! Finally, someone in this kitchen who knows how to FEED people!",
        "Thanks for the {item}! Fresh! Delicious! Done to PERFECTION!",
        "Thank you for the {item}, chef! You're the first person today who's not been RAW!",
        "Cheers for the {item}! Five stars! I could KISS you! I won't, but I could!",
        "THANK YOU for the {item}! I checked the date, I smelled it, I LOOKED at it! And it's PERFECT!",
        "THANK YOU for the {item}! No mould! No slime! You have NO idea how rare that is!",
    },
    healthstones = {
        "THANK YOU for the {item}! At last, something in here that WON'T give me food poisoning!",
        "Cheers for the {item}! With the muppets I'm working with, I'm going to NEED it!",
        "THANK YOU for the {item}! It's GREEN, and for ONCE that's a GOOD thing!",
    },

    favours = {
        "THANK YOU for {favour}! Finally, someone round here who knows how to save a DISASTER!",
        "Thanks for {favour}! STUNNING service! You're an absolute LEGEND!",
        "Thank you for {favour}, chef! Saved me from a total meltdown! Brilliant!",
        "Cheers for {favour}! That's how you rescue a service! Take a bow!",
        "THANK YOU for {favour}! I was a DISASTER! You turned me round in under an HOUR! That's MY job!",
    },
    lockpicks = {
        "THANK YOU for opening my {item}! That lock was tighter than an overcooked STEAK!",
        "Cheers for opening my {item}! Quick, clean, PRECISE! Why can't my own team work like that?!",
        "THANK YOU for opening my {item}! I daren't LOOK! If there's a dead lobster in there, I'm closing the KITCHEN!",
    },

    dings = {
        "WELL DONE, {name}! LEVEL {level}! Come HERE! Look at me! That's BEAUTIFUL!",
        "CONGRATULATIONS, {name}! Level {level}! LOOK at you! Absolutely STUNNING!",
        "Well DONE, {name}! Level {level}! Everybody STOP and take a GOOD look at this!",
        "CONGRATULATIONS on level {level}, {name}! Cooked to PERFECTION!",
        "Well DONE on level {level}, {name}, you big golden DOUGHNUT! I'm so PROUD!",
        "CONGRATULATIONS, {name}! Level {level}! FINALLY something in this kitchen that's GONE UP!",
        "Well DONE, {name}! Level {level}! I could KISS you! I won't, but I could!",
        "CONGRATULATIONS, {name}! Level {level}! You came in here FROZEN! And LOOK at you now! SIZZLING!",
        "WELL DONE, {name}! Level {level}! You've got PASSION! You've got HEART! You've still got GRAVY on your chin!",
    },

    mydings = {
        "LEVEL {level}! YES! That's not luck, that's GRAFT! And BUTTER! Mostly GRAFT!",
        "I'm level {level}! Do you know what that took?! PASSION! And about nine hundred BOARS! All of them OVERDONE!",
        "Level {level}! Done! Perfect! Golden on the outside! Absolutely FURIOUS in the middle!",
        "LEVEL {level}! I've forgotten more than you lot will EVER know! Mostly where I parked my HORSE!",
    },

    welcomes = {
        "WELCOME, {name}! Apron ON! Hands WASHED! And if you stand in that fire, I'll serve you as a STARTER!",
        "{name}! WELCOME to the kitchen! Can you cook?! Can you FIGHT?! Can you do EITHER?!",
        "Welcome, {name}! FINALLY! Fresh ingredients! Everything else in this group is out of a TIN!",
        "WELCOME, {name}, you gorgeous new DOUGHNUT! Say 'yes, chef'! LOUDER! I've heard more noise from a SALAD!",
        "WELCOME, {name}! Good to MEET you! Now show me your FRIDGE! I mean your BAGS! WHAT is THAT?!",
    },

    groupwelcomes = {
        "WELCOME, everyone! LOOK at the state of you! I've seen better line-ups in a FISH COUNTER! Let's GO!",
        "RIGHT! Welcome to the kitchen, ALL of you! Nobody pulls until I say! NOBODY! Who touched that?!",
        "WELCOME, team! Tonight we serve EVERY boss, hot, on time and DEAD! Yes, chef?! I can't HEAR you!",
        "WELCOME, all of you! I'm here to HELP! It'll sound like SCREAMING! It's HELP!",
    },

    places = {
        dungeon = {
            celebrations = {
                "YES! {boss} is DONE! Finally something in {zone} that's actually COOKED to perfection!",
                "{boss} said {zone} didn't have a problem! DENIAL! Well, NOW look! Problem SOLVED!",
            },
            wipes = {
                "SHUT {zone} DOWN! {boss} just served us RAW! Everyone OUT of the kitchen!",
                "When was {zone} last CLEANED?! There are RATS! There are SPIDERS! And {boss} is STILL in the walk-in!",
                "That wasn't a fight! That was a TRAGEDY! {boss} sent us BACK, and we hadn't even been SERVED!",
            },
        },
        raid = {
            celebrations = {
                "A FULL BRIGADE in {zone} and NOT ONE OF YOU burnt {boss}! Stunning! Honestly, stunning!",
            },
            wipes = {
                "A WHOLE RAID OF DONKEYS in {zone} and NOBODY can handle {boss}?! Where is the LAMB SAUCE?!",
                "All these cooks in {zone} and NOBODY'S in charge! {boss} didn't beat us! The QUEUE for the fire did!",
            },
        },
        pvp = {
            celebrations = {
                "BOOM! We just cooked {enemy} in {zone}! Send them BACK to the pass!",
            },
            wipes = {
                "They've made an IDIOT SANDWICH out of us in {zone}! Look at {enemy} LAUGHING at us! Wake UP!",
                "We are getting ROASTED in {zone}! By {enemy}! With NO seasoning! It's HUMILIATING!",
            },
        },
        world = {
            celebrations = {
                "Proper al fresco cooking out here in {zone}! Crisp, clean, BEAUTIFUL!",
                "Locally sourced! FREE RANGE! Killed right here in {zone}! THAT'S what I call FRESH!",
            },
        },
    },

    context = {
        loot = {
            "Smell that {item}! Fresh! Untouched! Do NOT let the rogue ruin {item} by rolling Need!",
        },
        dings = {
            "WELL DONE, {name}! Level {level}! Finally a {class} in this kitchen who's actually COOKING!",
        },
    },

    lateNight = {
        wipes = {
            "IT'S PAST MIDNIGHT AND WE'RE STILL WIPING! SHUT IT DOWN AND GO TO BED, YOU DONKEYS!",
            "It's the middle of the NIGHT! The only things awake are US and the RATS! And the RATS are playing BETTER!",
        },
    },
})
