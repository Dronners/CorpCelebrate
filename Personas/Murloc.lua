-- Persona: Corporate Murloc
-- murloc noises, then what they mean in management-speak
local _, ns = ...

ns.RegisterPersona({
    id = "murloc",
    name = "Corporate Murloc",
    group = "azeroth",
    description = "Mrglglgl. Comes with a translation.",

    celebrations = {
        "Mrglglglgl! (Translation: great win, team. Let's circle back on the loot.)",
        "Aaaaaughibbrgubugbugrguburgle! (Translation: boss down. Delighted. Full statement to follow.)",
        "Mrgl mrgl! (Translation: the boss is dead, and so is the backlog.)",
        "Mmmrrrggglll! (Translation: we won. I'd like to thank the tadpoles at home for their support.)",
        "Grglmrgl! (Translation: a win, and a very strong quarter for the coastal team.)",
        "Mrrrgl glrgl mrgl! (Translation: victory. Please reply-all with 'mrgl' so we know you're engaged.)",
        "MRGLGLGL! (Translation: we did it. Sorry for shouting. It's the only volume I have.)",
        "Mrgl. (Translation: outstanding kill. I have forty slides on why it was my idea.)",
        "Glrglrgl mrgl mrrgl glgl mrgl mrglgl grrgl! (Translation: nice kill.)",
        "Mrgl! (Translation: great news, the boss has been successfully transitioned to being dead.)",
        "Mrglmrgl glub! (Translation: big win. Celebratory fish in the break room. Please label your fish.)",
        "Rrrgl mrgl! (Translation: boss down. Twelve of my colleagues ran in uninvited, and I stand by every one of them.)",
    },

    wipes = {
        "Mrgl. Mrrrgl mrgl. (Translation: per my last email, don't stand in the fire.)",
        "Mrrrrgl... (Translation: we wiped. I'm taking this offline, by which I mean into the sea.)",
        "Glub. (Translation: I have no further comment on that wipe.)",
        "Mrglgl mrgl? (Translation: can someone walk me through what we thought was happening there?)",
        "Mrgl mrgl mrgl. (Translation: lessons were learned. None of them by me.)",
        "Grrrgl. (Translation: at 10% health I ran off to get help, as per company policy. I came back with six more problems.)",
        "Mrgl glrgl. (Translation: let's not call it a wipe. Let's call it low tide.)",
        "Mrglglgl! (Translation: I clearly said 'run'. It's not my fault nobody here did the language course.)",
    },

    loot = {
        "Mrgl?! (Translation: is anyone rolling on that, or can I put it in my mouth?)",
        "Mrglgl mrgl. (Translation: lovely drop. I have no pockets, but I'd like to be considered.)",
        "Mrrrgl! (Translation: a drop. It's shiny. That concludes my appraisal of the item.)",
        "Glrgl mrgl. (Translation: need. I can't use it. I just need to feel valued.)",
        "Mrgl mrgl glub. (Translation: loot is awarded on performance, seniority and number of fins.)",
        "Mrglmrgl. (Translation: I can offer three clams and a lightly used fish for that.)",
        "Glrgl! (Translation: it's a fantastic piece of kit. I assume it floats.)",
        "Mrgl mrrrgl. (Translation: please submit all loot requests in writing. I can't read, so it's very fair.)",
    },

    pulls = {
        "Mrglglgl? (Translation: is everyone ready? Blink sideways for yes.)",
        "Mrgl mrgl mrgl! (Translation: ready check. If you pull one of us, you pull all of us. That's teamwork.)",
        "Mrrrgl. (Translation: quick stand-up before we pull. I always stand like this.)",
        "Glrgl! (Translation: the strategy is to run at it, screaming. It's worked on every beach so far.)",
        "Mrgl? Mrgl. (Translation: any questions before we pull? No, me neither. I've understood nothing.)",
    },

    afk = {
        "Mrgl. (Translation: back in five. I'm drying out.)",
        "Mrglgl glub. (Translation: stepping away. If it's urgent, stand near the shore and I'll find you.)",
        "Mrrrgl mrgl. (Translation: on a call with the coastal office. It's mostly just this noise.)",
        "Glub glub. (Translation: I'm AFK. My out-of-office message is also this.)",
        "Glrgl mrgl. (Translation: nipping out for sushi. It's awkward. I know most of them.)",
    },

    thanks = {
        "Mrglglgl! (Translation: thank you for {buff}. I'm genuinely touched. Also damp.)",
        "Mrgl mrgl mrgl! (Translation: {buff}! Thank you. You're a credit to the shoreline.)",
        "Aaaaughibbrgubugbugrguburgle! (Translation: thank you for {buff}. That was not a threat.)",
        "Mmmrrggl! (Translation: many thanks for {buff}. A fish is in the post.)",
        "Grglrgl! (Translation: thanks for {buff}. I'll be telling the tadpoles about you.)",
    },

    campfire = {
        "Mrglglgl! (Translation: what a lovely fire. Please don't look at me as if I'm dinner.)",
        "Mrgl mrgl! (Translation: thank you for having me. I've never been this dry.)",
        "Aaaaughibbrgubugbugrguburgle! (Translation: is this seat taken?)",
        "Mmmrrggl! (Translation: whoever is cooking fish, we need to talk. He was in Accounts.)",
        "Grglmrgl! (Translation: thank you, everyone. This is the warmest welcome I've had without a sword in it.)",
    },

    gifts = {
        "Mrglglgl! (Translation: thank you for the {item}. Not fish, yet surprisingly delicious.)",
        "Mrgl mrgl! (Translation: many thanks for the {item}. You have fed the shoreline.)",
        "Glrrgl! (Translation: cheers for the {item}. Far fresher than what washes up on the beach.)",
        "Mrrrggl! (Translation: thank you for the {item}. A lightly used clam has been set aside for you.)",
    },
    healthstones = {
        "Mrglglgl! (Translation: thank you for the {item}. The shiniest pebble on the whole beach.)",
        "Glrrgl! (Translation: cheers for the {item}. I usually die in two hits. Now it's three.)",
    },

    favours = {
        "Mrglglgl! (Translation: thank you for {favour}. The sea is grateful.)",
        "Mrgl mrgl! (Translation: many thanks for {favour}. We will remember you at the next tide.)",
        "Glrrgl! (Translation: cheers for {favour}. You saved me a very damp walk.)",
        "Mrrrggl! (Translation: thank you for {favour}. Twelve of my colleagues will NOT aggro you today.)",
    },
    lockpicks = {
        "Mrglglgl! (Translation: thank you for opening my {item}. It is very hard to do with fins.)",
        "Glrrgl! (Translation: cheers for opening my {item}. I had been biting it since Tuesday.)",
    },

    dings = {
        "Mrglglgl! (Translation: congratulations to {name} on level {level}. HR has approved one celebratory fish.)",
        "Mrgl mrgl MRGL! (Translation: congratulations on level {level}, {name}! We are throwing you a party.)",
        "Aaaaughibbrgubugbugrguburgle! (Translation: well done on level {level}, {name}. That was a happy noise.)",
        "Grglmrgl! (Translation: congratulations, {name}, on level {level}. The tadpoles will hear of this.)",
        "Mmmrrggl! (Translation: well done, {name}, level {level}! You shine like a wet pebble. That's our top award.)",
        "Mrgl! (Translation: congratulations on level {level}, {name}. A banner has been made. It is seaweed.)",
        "Glrrgl mrrg! (Translation: well done on level {level}, {name}! You may now sit on the big rock.)",
    },

    mydings = {
        "Mrgl! (Translation: I am now level {level}. I have more scales and more direct reports.)",
        "MRGLGLGLGL! (Translation: level {level}! I'd like to thank the tide, which has always been there, twice a day.)",
        "Rrrgl glub. (Translation: I've been promoted to level {level}. I'm moving to a slightly deeper puddle.)",
    },

    welcomes = {
        "Mrglglgl! (Translation: welcome to the group, {name}. Your desk is the damp one.)",
        "Mrgl mrgl! (Translation: welcome, {name}! We don't bite. That was a different team.)",
        "Aaaaughibbrgubugbugrguburgle! (Translation: welcome, {name}. Please don't run, we're only saying hello.)",
        "Grglmrgl! (Translation: a warm, wet welcome to {name}. Your starter fish is in the post.)",
    },

    groupwelcomes = {
        "Mrglglgl MRGL! (Translation: welcome, everyone. If one of us is attacked, the whole department will come.)",
        "Mmmrrggl! (Translation: welcome, all. Today's agenda: hello, bosses, fish, any other fish.)",
        "Glrrgl mrrg! (Translation: welcome to the group. It's lovely to be on the inside of one for once.)",
    },

    places = {
        dungeon = {
            celebrations = {
                "Mrglglgl! (Translation: {boss} is down in {zone}. Way too dry in here, let's loot and leave.)",
            },
            wipes = {
                "Mrrrgl... (Translation: {boss} wiped us in {zone}. I'm retreating to the nearest puddle.)",
            },
        },
        raid = {
            celebrations = {
                "MRGLGLGL! (Translation: a whole raid of colleagues in {zone} and {boss} is finished. Almost as many of us as on a beach!)",
            },
            wipes = {
                "Glub. (Translation: {boss} wiped the entire raid in {zone}. Even twelve extra murlocs wouldn't have saved that.)",
            },
        },
        pvp = {
            celebrations = {
                "Mrgl mrgl! (Translation: total victory over {enemy} in {zone}! We ran at them screaming and it worked!)",
            },
            wipes = {
                "Grrrgl! (Translation: {enemy} flattened us in {zone}. I'm filing a formal complaint with the tide.)",
            },
        },
        world = {
            celebrations = {
                "Mrglgl! (Translation: lovely outdoor win in {zone}. Still far too far from the coast.)",
            },
        },
    },

    context = {
        loot = {
            "Mrgl?! (Translation: is anyone rolling on {item}, or can I put it in my mouth?)",
        },
        dings = {
            "Mrglglgl! (Translation: congratulations to {name} on level {level}! Our favourite {class} on the shoreline!)",
        },
    },

    lateNight = {
        wipes = {
            "Mrrrgl... (Translation: it's past midnight and we're wiping. Even the tide has gone to sleep.)",
        },
    },
})
