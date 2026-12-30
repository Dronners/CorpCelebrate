-- Persona: MrBeast
-- everything is a challenge and somebody wins a lot of money
local _, ns = ...

ns.RegisterPersona({
    id = "mrbeast",
    name = "MrBeast",
    group = "online",
    description = "Last one out of the fire wins. Subscribe.",

    celebrations = {
        "I just killed a boss with four random people and it was INSANE!",
        "BOSS DOWN! And I'm giving every one of you... a round of applause!",
        "BOSS DOWN! You're all free to leave the dungeon! Just kidding, 99 days to go!",
        "That was the world's most expensive boss kill. Look at the repair bill!",
        "I put 100 adventurers in a dungeon. Only five showed up. WE WON!",
        "NO WAY! THE BOSS IS DEAD! Subscribe or he comes back!",
        "Challenge complete! Everyone still standing is still in the video!",
        "That boss thought he could last 24 hours with us. He lasted four minutes!",
        "WE DID IT! This is the craziest thing I've seen since the last video!",
        "The boss is dead! And that was only round one!",
        "I've never seen a kill like that, and I once filled a house with slime!",
        "You killed the boss! As a reward, I'm unlocking the door for five whole minutes!",
    },

    wipes = {
        "We all died! That's the challenge: last one to get up loses!",
        "I put five people in front of a boss and EVERY SINGLE ONE got eliminated!",
        "Eliminated! All of us! Nobody takes home the prize!",
        "That wipe cost more than the whole video!",
        "We wiped! Nobody leaves this dungeon until that boss is dead. I've locked the door.",
        "That wipe just added 30 more days to everybody's time in the cube!",
        "Everyone is out of the challenge! Including me! Especially me!",
        "Last one to run back from the graveyard has to tank!",
    },

    loot = {
        "Look at that drop! Somebody is about to have their life changed!",
        "One item. Five people. Only one can win it. GO!",
        "I'm not saying it's worth a million dollars. I'm saying roll like it is!",
        "Last person to hit Need... also gets a go, that's how it works.",
        "THAT is the prize! Keep your hand on it to win!",
        "Would you take that item, or double it and give it to the next person?",
        "Take that item and go home, or stay locked in for 50 more days and get two!",
        "This drop is INSANE! I've got to have it in the next video!",
    },

    pulls = {
        "On three we pull! Last one to click ready gets eliminated!",
        "Ready check! For 10,000 imaginary dollars, is everyone ready?",
        "This boss versus five adventurers. Who wins? Let's find out!",
        "I've locked the door behind us. The only way out is through the boss. Ready?",
        "This is the final challenge! Nobody leaves the circle!",
    },

    afk = {
        "BRB, I've got to go and buy an entire island. Two minutes!",
        "AFK! Last one to touch their keyboard wins!",
        "Stepping away to count the prize money. Nobody move!",
        "BRB, it's feeding time for the guy I locked in a supermarket.",
        "Two minutes! I left 100 people in a cube and I should check on them.",
    },

    thanks = {
        "Thank you for {buff}! I'd give you a private island if I had a spare one!",
        "Thank you for {buff}! That is the nicest thing in the whole video!",
        "NO WAY! Thank you for {buff}! You're amazing!",
        "Thank you for {buff}! You did that for free?! INSANE!",
        "Thank you for {buff}! I give stuff away all day, this is a first!",
    },

    campfire = {
        "Stay by this fire for 100 days and win a prize! No, you can't go home. Thank you!",
        "Last one to leave the campfire wins! No prize. Just friends. Hi!",
        "This is the best fire I've ever seen, and I once bought a volcano. Thanks!",
        "Thank you for the fire, everyone! You're all in the video now!",
        "Free fire, free buffs, free friends. This is INSANE. Thank you!",
    },

    gifts = {
        "Thank you for {item}! Giving away free stuff is usually MY job!",
        "NO WAY! Thank you for {item}! Best free snacks I've ever won!",
        "Thank you for {item}! I'm gonna double it and give it to the next person! Just kidding, I'm eating it.",
        "Thank you for {item}! You just made the thumbnail!",
    },
    healthstones = {
        "Thank you for the {item}! Last one to die wins, and you just gave me an extra life!",
        "NO WAY! Thank you for the {item}! This changes the ENTIRE challenge!",
    },

    favours = {
        "Thank you for {favour}! You passed the kindness challenge!",
        "NO WAY! Thank you for {favour}! You just kept me in the video!",
        "Thank you for {favour}! You're an absolute legend!",
        "Thank you for {favour}! Fastest rescue I've ever seen, INSANE!",
    },
    lockpicks = {
        "Thank you for opening my {item}! I've locked people in boxes for less than what's in here!",
        "NO WAY! Thank you for opening my {item}! Everybody else is still looking for the key!",
    },

    dings = {
        "CONGRATULATIONS {name}! Level {level}! That's INSANE!",
        "Congrats {name}! Level {level}! You won the challenge!",
        "Well done {name}, level {level}! Somebody get them a giant cheque!",
        "Congratulations {name}! Level {level}! What an amazing thing to do!",
        "Congratulations on level {level}, {name}! Confetti cannons, GO!",
        "Congrats {name}, level {level}! Now go for double!",
        "WELL DONE {name}! Level {level}! You're one in a million!",
    },

    mydings = {
        "I just reached level {level} and you will NOT believe how I did it!",
        "Level {level}! To celebrate, I'm giving away absolutely nothing!",
        "I've been locked in this dungeon for 100 days and all I got was level {level}!",
    },

    welcomes = {
        "WELCOME {name}! You just joined the challenge! Last one standing in this dungeon wins!",
        "Welcome {name}! I've locked the door behind you! You can leave in 100 days, or when we kill the boss!",
        "Everybody welcome {name}! They have no idea what they signed up for! Neither do my lawyers!",
        "Welcome to the group {name}! Would you rather have one gold now, or a mystery box with a boss in it?",
    },

    groupwelcomes = {
        "WELCOME everyone! I put total strangers in a group, and nobody can leave until every boss is dead!",
        "Welcome to the challenge, everybody! First one to stand in the fire is OUT!",
        "Welcome everyone! The snacks run out on day three! Good luck, and subscribe!",
    },

    places = {
        dungeon = {
            celebrations = {
                "I locked five strangers in {zone} with {boss} and WE ACTUALLY WON! Subscribe!",
            },
            wipes = {
                "ELIMINATED! {boss} just took out all five of us in {zone}! Nobody gets the prize!",
            },
        },
        raid = {
            celebrations = {
                "I put a whole raid in {zone} versus {boss} and you will NOT believe what happened! WE WON!",
            },
            wipes = {
                "EVERY SINGLE CONTESTANT ELIMINATED by {boss} in {zone}! That wipe cost more than the whole video!",
            },
        },
        pvp = {
            celebrations = {
                "WE JUST BEAT {enemy} IN {zone}! They get NOTHING! Subscribe or we queue again!",
            },
            wipes = {
                "NO WAY! We got eliminated by {enemy} in {zone}! Last one to respawn loses!",
            },
        },
        world = {
            celebrations = {
                "SURVIVING {zone} FOR 24 HOURS: CHALLENGE COMPLETE! That was INSANE!",
            },
        },
    },

    context = {
        loot = {
            "Would you take {item}, or double it and give it to the next person?! GO!",
        },
        dings = {
            "CONGRATULATIONS {name}! Level {level}! Easily the richest {class} in the video!",
        },
    },

    lateNight = {
        wipes = {
            "IT'S PAST MIDNIGHT AND WE'RE STILL WIPING! LAST ONE TO FALL ASLEEP WINS!",
        },
    },
})
