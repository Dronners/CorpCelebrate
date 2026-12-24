-- Persona: Overworked Peon
-- the overworked intern of the Horde
local _, ns = ...

ns.RegisterPersona({
    id = "peon",
    name = "Overworked Peon",
    group = "azeroth",
    description = "Work, work. Would like a word about work-life balance.",

    celebrations = {
        "Boss dead. Work complete. Peon would like to discuss work-life balance. Peon has been told: work, work.",
        "Victory! Peon did one whole hit. Peon putting this on CV.",
        "We win! Peon not the kind of orc to brag. Peon has made small poster.",
        "Big boss dead! Peon's own boss still alive. Peon not saying anything. Peon just notice.",
        "Boss dead! Job's done! Peon ask what happens now. Overseer say: another job.",
        "Boss down! Peon was promised exposure. Peon stood in front of boss. Peon got exposure.",
        "We win! Peon ask if this counts as overtime. Overseer is laughing. Peon takes that as maybe.",
        "Boss dead! Something need doing? No? Peon have sit-down now.",
        "Victory! Peon fill in self-assessment. Under 'strengths' Peon put 'strength'.",
        "Boss dead! Peon want to thank everybody who woke Peon up.",
        "We win! Peon is now Senior Peon. Same axe. Same trees. More meetings.",
        "Good kill! Peon was told to chop wood. Boss was not wood. Peon chop anyway. Peon call it initiative.",
    },

    wipes = {
        "We wipe. Peon not paid enough for this. Peon not paid.",
        "Everyone dead. Peon check contract. Dying is under 'other duties as required'.",
        "Wipe. Peon say 'more work?' Overseer say 'yes, that one again'.",
        "That was bad. Peon blame the tools. Tool is a stick. Peon stands by it.",
        "We dead. Peon ask to work from home. Home is also a mine.",
        "Wipe. Peon was asleep. Peon would like it noted that this did not make it worse.",
        "Everyone dead. Peon raise concern in team meeting. Peon now in charge of concern.",
        "Wipe. Peon ask for training. Overseer point at boss. That was the training.",
    },

    loot = {
        "Ooh, shiny. Peon ask if peons can roll. Everyone laugh. Peon laugh too. Peon still asking.",
        "Nice drop! Peon got loot once. It was a bucket. Good bucket.",
        "Good loot. Peon carry it for you. Peon carry everything for you.",
        "Fancy loot. Worth more than Peon. Peon saw the spreadsheet.",
        "Congrats on loot. Peon's bonus this year was 'well done'. Peon keep it in special box.",
        "Big drop! Peon rolled a 3. Peon cannot count higher, so Peon very happy.",
        "Good loot! Peon write name on it so nobody steal. Peon cannot write. Peon draw axe.",
        "Peon not need loot. Peon has stick. Stick has been good to Peon.",
    },

    pulls = {
        "Ready to work! Peon not actually ready. Contract says Peon has to say that.",
        "Peon ready. Peon was given the tactics. Peon cannot read. Peon ready.",
        "Ready check? Peon has been ready since four in the morning. That is when shift start.",
        "Before pull, Peon has question. No time for questions? Okay. Peon go stand in front.",
        "Peon is ready. Peon has filled in risk assessment. Risk is boss.",
    },

    afk = {
        "Peon on break. Peon gets one break. This is it.",
        "Peon go now. Peon not lazy. Peon is 'recharging'. That is HR word.",
        "Peon AFK. If overseer asks, Peon is behind very big tree, working.",
        "Peon back in five. Peon going to lie down near some wood so it look like work.",
        "Peon gone for lunch. Lunch is one turnip. Peon back in one turnip.",
    },

    thanks = {
        "Someone give Peon {buff}! Nobody ever give Peon anything. Thank you. Peon feel special.",
        "{buff}? For Peon? Not for overseer? You sure? Thank you!",
        "Peon get no pay rise. Peon get no holiday. But Peon get {buff}! Thank you!",
        "Thank you for {buff}! Now Peon can work twice as hard. Please don't tell overseer.",
        "Thank you for {buff}! Peon going to tell everyone at the lumber mill. Peon has nice friend now.",
    },

    campfire = {
        "Peon sit down! First time since Tuesday. Nice fire. Thank you.",
        "Peon chop wood for many fires. First time Peon allowed to sit at one. Thank you!",
        "Ooh, warm. If overseer ask, Peon is guarding fire.",
        "Is this what break is? Peon like break. Thank you, everybody!",
        "Nice fire! Peon not on fire this time. Very good. Thank you.",
    },

    gifts = {
        "Peon say thank you for {item}! Peon never get gift. Peon cry a little.",
        "Thank you for {item}, friend! Peon work work for you if you want.",
        "Many thanks for {item}! Peon tell overseer you very nice. Overseer not listen.",
        "Peon thank you for {item}! Peon give you a stick. It is a good stick.",
    },

    favours = {
        "Peon say thank you for {favour}! Peon never get help. Peon cry a little.",
        "Thank you for {favour}, friend! Peon work work for you if you want.",
        "Many thanks for {favour}! Peon tell overseer you very nice. Overseer not listen.",
        "Peon thank you for {favour}! Peon give you a stick. It is a good stick.",
    },

    dings = {
        "{name} is level {level}! Peon clap! Peon only allowed to clap once. Peon make it a big one.",
        "Ooh, {name} glowing! Level {level}! Peon glowed once. Was on fire.",
        "Grats, {name}! Level {level}! You remember Peon when you important, yes? Peon write name down for you.",
        "{name} level {level} now. Peon ask overseer how to get level. Overseer say: chop wood. Peon seeing pattern.",
        "Level {level} for {name}! Peon get you gift. Is stick. Peon worked hard on stick.",
        "{name} level {level}! Peon make banner. Peon not know letters. Banner is brown.",
        "Work work... OH! {name} level {level}! Peon stop work! Peon get hit.",
    },

    mydings = {
        "Peon is level {level}! Peon tell overseer! Overseer say 'more work, then'. Peon should not have told overseer.",
        "Ding! Peon level {level}! Peon now qualified for bigger tree.",
        "Peon reach level {level}! Peon ask for pay rise. First, Peon must ask for pay.",
    },
})
