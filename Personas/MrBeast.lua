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
        "Thank you for {buff}! You just won a private island! (You didn't.)",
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
        "Thank you for {item}! That's usually MY job!",
        "NO WAY! Thank you for {item}! You're a legend!",
        "Thank you for {item}! Best prize I've ever won!",
        "Thank you for {item}! I was not ready for that!",
    },

    favours = {
        "Thank you for {favour}! You passed the kindness challenge!",
        "NO WAY! Thank you for {favour}! You're a legend!",
        "Thank you for {favour}! Best prize I've ever won!",
        "Thank you for {favour}! I was not ready for that!",
    },

    dings = {
        "CONGRATULATIONS {name}! Level {level}! That's INSANE!",
        "Congrats {name}! Level {level}! You won the challenge!",
        "Well done {name}, level {level}! Somebody get them a giant cheque!",
        "Congratulations {name}! Level {level}! You're now allowed out of the cube!",
        "Congratulations on level {level}, {name}! Confetti cannons, GO!",
        "Congrats {name}, level {level}! Double it and go again!",
        "WELL DONE {name}! Level {level}! Only one in a million... sort of!",
    },

    mydings = {
        "I just reached level {level} and you will NOT believe how I did it!",
        "Level {level}! To celebrate, I'm giving away absolutely nothing!",
        "I've been locked in this dungeon for 100 days and all I got was level {level}!",
    },
})
