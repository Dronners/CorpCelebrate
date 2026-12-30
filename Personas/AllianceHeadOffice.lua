-- Persona: Alliance Head Office
-- Stormwind middle management: the Light, the King and the quarterly review.
local _, ns = ...

ns.RegisterPersona({
    id = "alliance",
    name = "Alliance Head Office",
    group = "azeroth",
    description = "Stormwind middle management. The Light, the King and the quarterly review.",

    celebrations = {
        "For the Alliance! And for the quarterly targets, which we have also, technically, killed.",
        "Boss down. On behalf of Stormwind Head Office, I'd like to thank the Light, the King, and whoever finally read the strat.",
        "That's a win for the Alliance. The Stonemasons' Guild have already quoted us for a statue. We will not be paying them.",
        "Victory! Please collect your commemorative Stormwind lanyard from the Cathedral on your way out.",
        "We won, and I couldn't be prouder. When I joined the Alliance I was a humble farmhand in Elwynn. Today I lead a cross-functional team of dwarves, gnomes and elves who mostly speak to each other. Never stop believing.",
        "Excellent work. The gnomes in R&D gave us a 12% chance of success. The gnomes in R&D are being restructured.",
        "Boss down! Ironforge Bank confirms our shared values are up 300% this quarter. The actual gold remains in committee.",
        "Win secured. SI:7 have asked me to remind you this kill is confidential until the press release. Mostly because of how the hunter died.",
        "Light be praised, that's a kill! Paladins, you can stop bubbling now. The meeting is over.",
        "Victory for the Alliance! The House of Nobles will be voting themselves a bonus to celebrate.",
        "That's a kill. Lovely. Proper teamwork, that: night elves on strategy, dwarves on delivery, gnomes on fire, but cheerfully.",
        "Boss defeated! This victory has been approved by Stormwind, Ironforge, Darnassus and Gnomeregan. Gnomeregan approved it from a temporary office.",
        "Fantastic result, team. Somewhere in Orgrimmar, a goblin is updating his CV.",
        "We did it! Let's carry this energy into Monday, which in Stormwind is always raining.",
        "Boss down! I've emailed Jaina to share the good news. She replied 'k'. From Jaina, that's practically a parade.",
        "Victory! The King has personally sent his congratulations. Well, his office did. Well, a pigeon did. It's the thought.",
        "We won! Magni Bronzebeard asked me to pass on that this kill was 'nae bad'. In Ironforge, that's a pay rise.",
        "That's a kill! Lady Prestor in HR says she's very proud of us, and asked where we'll all be sleeping tonight. Odd, but supportive.",
        "Victory! A full debrief has already gone to SI:7. Well, to the cheese shop in the Trade District. Which is just a cheese shop. Lovely brie.",
        "Victory! To celebrate, Head Office has swapped the coffee machine for Noggenfogger Elixir. Side effects may include shrinking, floating or becoming a skeleton. Productivity has never been higher.",
        "Boss down! Hemet Nesingwary has asked for the head for his wall. To be fair, he asks for everyone's head. He just likes heads.",
        "Victory! Silas Darkmoon has offered us a slot at the Faire. Our act is called 'surviving'. We've been rehearsing.",
        "Boss down! Edwin VanCleef sends his regards from the Deadmines. Lesson learnt, Stormwind: always pay your stonemasons.",
        "Victory! Whitemane wants to resurrect it so we can kill it again. She calls it 'internal mobility'. Mograine calls it Tuesday.",
        "That's a kill! Our biggest win since we finally put Hogger down. Some of us still have the scars.",
    },

    wipes = {
        "Right. That was not the Alliance at its best. That was the Alliance at its Goldshire.",
        "Wipe. The Light is still with us. It just wants a quick word first.",
        "Disappointing. I'll be raising this with the King, who will raise it with a council, who will form a committee, who will lose the minutes.",
        "We wiped. Let's not call it a failure. Let's call it a Westfall: it fell apart, and nobody will fix it for years.",
        "Team, a wipe is just a defeat that hasn't been rebranded yet. I'm told 'tactical regroup to the graveyard' tests well.",
        "Everyone to the spirit healer, please. Form an orderly queue. We are not the Horde.",
        "I've spoken to the priests and this quarter's res budget is fully spent. Please die more efficiently.",
        "That wipe has been logged with SI:7 as a 'learning event'. Ironforge has logged it as 'Tuesday'.",
        "Quick retro. What went well: the buffs. What didn't: everything after the buffs.",
        "Chin up. Stormwind was burnt to the ground once, and they rebuilt it with better plumbing. We can rebuild a pull.",
        "Wipe. I bumped into Jaina in the lift and mentioned it. The lift is now frozen. So is my pension.",
        "We wiped. I've drafted the report to the King eleven times. Every version just says 'sorry'.",
        "That wipe will be minuted at the next Alliance summit. Jaina will read it out. Slowly. Without blinking.",
        "We wiped. Who put Noggenfogger in the healers' water? I can see three skeletons and a gnome who's somehow even smaller.",
        "We wiped. Nat Pagle heard about it in Dustwallow and went straight back to fishing. Honestly, that's the healthiest response.",
        "That was the most chaotic pull since Leeroy Jenkins. At least he had chicken.",
        "Wipe. Onyxia took a deep breath, and frankly so did I when I saw the damage meters.",
        "We wiped. Like Lord Kazzak, this boss gets stronger every time one of us dies. Unlike Kazzak, it isn't even trying.",
    },

    loot = {
        "Loot! Under Alliance policy, gear is distributed fairly, transparently, and to whoever the raid leader likes most.",
        "Before anyone rolls: the Stormwind Treasury will want a word about the tax.",
        "Lovely drop. Please sign for it at the Ironforge Bank and allow three to five working days.",
        "Ooh, shiny. The Light provides. Mainly to paladins, if we're honest.",
        "An item! Need before Greed, in the true spirit of the Alliance and its many land disputes.",
        "Whoever wins this, I'm putting you forward for the Order of the Silver Hand, or at least the staff newsletter.",
        "Loot drop! The gnomes want to take it apart to see how it works. Please say no.",
        "Meritocracy time. May the most deserving person roll a 100.",
        "Lovely drop. Jaina says it's a bit last season, but she says that about anything that isn't frost.",
        "The King would like to borrow that for a portrait, whoever wins it. You will not be getting it back.",
        "I've been asked to pass the details of that drop to Elling Trias at the cheese shop. No reason. He just likes to know about loot. And cheese.",
        "Lovely drop. Baron Revilgaz in Booty Bay has offered to 'look after it'. In Booty Bay, that means it's his now.",
        "Unlike Baron Rivendare's horse, that actually dropped. Your promotion remains in the loot table.",
    },

    pulls = {
        "Right, team: for the King, for the Alliance, for the Q3 deliverables. Pull when ready.",
        "Buffs on, flasks in, sense of noble purpose engaged. Let's go.",
        "Ready check passed. We're the Alliance: we stand together, we fight together, and we file the paperwork together.",
        "Tank, you're our shield wall. Healers, you're our Light. DPS, you're our... enthusiasm. Pull.",
        "This is our moment. Stormwind is watching. Mostly from the Pig and Whistle, but watching.",
        "Ready check done. Rexxar has declined the meeting invite. He doesn't do teams. He has a bear.",
        "Quick reminder before we pull: the King is watching, Jaina is watching, and somewhere a gnome is taking notes for your appraisal.",
        "Before we pull: if anyone sees the man from the cheese shop hiding behind the boss, he is just there for the cheese. Carry on.",
        "Ready check done. Anyone who pulls early is being reassigned to Hogger duty in Elwynn. Nobody comes back from Hogger duty.",
        "Ready check done. Millhouse Manastorm has asked to join us. He will narrate every spell he casts. Out loud. All of them.",
    },

    afk = {
        "Popping to the Cathedral for a quick blessing. Two minutes. Don't pull.",
        "AFK, the King has summoned me to a meeting about a meeting. Back shortly.",
        "Just nipping to the Ironforge Bank. If I'm not back in five, the queue has claimed me.",
        "Stepping away to feed the gryphon. It's been on hold for ages.",
        "BRB, someone in Goldshire is dancing on a table again and HR needs a witness.",
        "AFK, Jaina has asked for 'a quick chat'. If I'm not back in five, I'm an ice sculpture.",
        "BRB, I've accidentally replied-all to Thrall. Cross-faction comms are going to want a word.",
        "Nipping to the cheese shop in the Trade District. For cheese. Definitely just for cheese. Back in two.",
        "AFK, I've had a Noggenfogger and I'm now about four inches tall. Give me a minute to climb back onto the chair.",
        "AFK, I'm helping a Horde chap look for Mankrik's wife. Again. She's never where he says she is.",
        "AFK, Azuregos has teleported me to Azshara for a mandatory one-to-one. Back when the flight path allows.",
    },

    thanks = {
        "Stormwind Head Office thanks you for {buff}. The King has been informed, and is very grateful.",
        "By the Light, {buff}! Thank you. A certificate is on its way to you by gryphon.",
        "Thank you for {buff}. In recognition, you may now use the good chairs in Stormwind Keep.",
        "Thank you for {buff}! Your kindness has been minuted, stamped and filed in triplicate.",
        "Thank you for {buff}. Stormwind has added you to the list of People We Like.",
    },

    campfire = {
        "On behalf of Stormwind Head Office, welcome to this fire. Please sign in, and keep your cloak away from the edge.",
        "Lovely fire. The King would have come himself, but he's been kidnapped again. Thank you, everyone.",
        "By the Light, what a turnout! Shall we go round and each say our name and favourite cathedral?",
        "Thank you all for the fire. I've brought cheese. Please don't ask which shop.",
        "Stormwind Head Office has approved this fire for morale purposes. Morale will be checked on the way out.",
    },

    gifts = {
        "Stormwind Head Office thanks you for the {item}. A medal is in the post. It's a small medal.",
        "Thank you for the {item}, citizen. The King would thank you himself, but he's in a meeting.",
        "Many thanks for the {item}. It's been logged under 'morale', in triplicate.",
        "For the Alliance, thank you for the {item}! You've made a clerk very happy.",
    },
    healthstones = {
        "Stormwind Head Office thanks you for the {item}. Please don't tell the Cathedral where we got it.",
        "Many thanks for the {item}, citizen. It's been filed under 'medical supplies', and we've asked no further questions.",
    },

    favours = {
        "Stormwind Head Office thanks you for {favour}. The King has been informed, and I'm very grateful.",
        "Thank you for {favour}, citizen. A commemorative lanyard is on its way, in triplicate.",
        "Many thanks for {favour}. It's been logged under 'miracles', and then under 'expenses'.",
        "For the Alliance, thank you for {favour}! You're a true friend of Stormwind.",
    },
    lockpicks = {
        "Stormwind Head Office thanks you for opening the {item}. We won't be asking where you learned that.",
        "Many thanks for opening my {item}, citizen. SI:7 has a vacancy, if you'd like to do this legally.",
    },

    dings = {
        "Stormwind Head Office congratulates {name} on reaching level {level}. A lanyard is on its way.",
        "By the Light! Congratulations, {name}, on level {level}! The King has been informed.",
        "Congratulations, {name}! You've been promoted to level {level}. The House of Nobles approves.",
        "Congratulations to {name} on level {level}! The gnomes have built you a cake. Stand well back from it.",
        "Well done, {name}, on level {level}! Magni Bronzebeard calls that 'nae bad', which is very high praise.",
        "Hear ye! Congratulations to {name} on level {level}! Stormwind has declared a half day in your honour.",
        "Congratulations on level {level}, {name}. All of Stormwind is proud of you.",
    },

    mydings = {
        "I'm proud to announce I've been promoted to level {level}. I started as a farmhand in Elwynn. I still smell of it.",
        "Level {level}! Stormwind has given me a bigger desk. It's in the Stockade, but it's bigger.",
        "For the Alliance, I am now level {level}. My duties are the same, but I may now use the nice stairs.",
    },

    welcomes = {
        "Stormwind Head Office welcomes {name} to the group. Your lanyard is being laminated.",
        "By the Light, welcome, {name}! The King sends his regards, or he will once we find him.",
        "Welcome to the party, {name}. Please sign the visitors' book. The gnomes will explain the fire drill.",
        "Hear ye! Welcome, {name}! You've been assigned a desk, a tabard and a very small cheese.",
    },

    groupwelcomes = {
        "Stormwind Head Office welcomes you all to the group. Tabards straight, please.",
        "By the Light, welcome, everyone! The House of Nobles has approved this party, by a narrow vote.",
        "Welcome, one and all! For the Alliance, and for the minutes of the last meeting!",
    },

    places = {
        dungeon = {
            celebrations = {
                "Stormwind Head Office is pleased to confirm {boss} has been removed from {zone}. Commemorative lanyards at the door.",
            },
            wipes = {
                "Disappointing scenes in {zone}. {boss} has been added to the Stormwind risk register.",
            },
        },
        raid = {
            celebrations = {
                "A full Alliance summit in {zone} and {boss} is down! Even Jaina sent a thumbs-up.",
            },
            wipes = {
                "An entire raid of Alliance heroes wiped by {boss} in {zone}. Please queue neatly at the spirit healer; we are not the Horde.",
            },
        },
        pvp = {
            celebrations = {
                "Victory in {zone}! Stormwind will be sending a very smug memo to Orgrimmar first thing Monday.",
            },
            wipes = {
                "A setback in {zone}. The House of Nobles has formed a subcommittee to blame the healers.",
            },
        },
        world = {
            celebrations = {
                "Lovely outdoor win in {zone}! Proper Alliance teamwork, and nobody even got rained on.",
            },
        },
    },

    context = {
        loot = {
            "Ooh, {item}! Before anyone rolls, the Stormwind Treasury will want a word about the tax.",
        },
        dings = {
            "Congratulations to {name} on level {level}! Stormwind can always use another fine {class}.",
        },
    },

    lateNight = {
        wipes = {
            "Past midnight and we've wiped again. Even the guards in Stormwind have gone home.",
        },
    },
})
