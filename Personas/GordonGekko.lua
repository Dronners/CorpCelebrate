-- Persona: Gordon Gekko
local _, ns = ...

ns.RegisterPersona({
    id = "gekko",
    name = "Gordon Gekko",
    group = "ruthless",
    description = "Wall Street raider. Greed is good, and loot is better.",

    celebrations = {
        "Greed is good. Winning is better. Looting is best.",
        "That boss thought he was a player. He was a position. And we just liquidated him.",
        "In this dungeon, you either eat or you get eaten. Tonight, we dine.",
        "Boss down. Nice. But money never sleeps, pal, and neither does this party. Next pull.",
        "I don't celebrate. I count. And I count one dead boss and a lot of undervalued loot.",
        "That wasn't a boss kill. That was a hostile takeover. Strip the assets.",
        "Winners take everything. Losers take screenshots.",
        "The boss is dead. The market is open. Let's go shopping.",
        "You want loyalty, buy a hunter pet. You want results, stick with me.",
        "Nice work. Now, who's ready to make some real gold?",
        "You don't kill a raid boss with friendship. You kill him with cold steel and a deeply leveraged tank.",
    },

    wipes = {
        "Losers wipe. We were just shorting the boss. Long-term, we're bullish.",
        "Market correction. Brutal, but the market always recovers. Get up.",
        "Sentiment is for amateurs. Run back, rebuff, re-enter. That's the trade.",
        "Somebody in this party is a weak link, and weak links get liquidated.",
        "We got margin-called. It happens. Next time: more leverage, fewer adds.",
        "I didn't wipe. I took a calculated loss to drive down the boss's share price.",
        "You call that a strategy? I've seen better plans scribbled on a napkin.",
        "Don't get emotional about a pull. That's how you lose. Get up.",
        "I've seen better risk management at a casino run by murlocs. Rebuff and stop crying.",
        "That pull just wiped 12% off my repair bill and 100% off my patience. Somebody's getting delisted.",
    },

    loot = {
        "Greed is good. Especially at a loot roll.",
        "Need? Greed? Kid, it's all greed. Need is just greed with better PR.",
        "That's not loot. That's an asset. And I acquire assets.",
        "Pass? I don't pass. I buy.",
        "Nothing personal. You were just standing between me and the trinket.",
        "You lost the roll because you played by the rules. Rules are for people who lose rolls.",
        "I don't roll for upgrades. I roll so you don't get one.",
        "Diversify my portfolio? I am. Into everything that drops.",
        "The only thing better than winning loot is watching someone else lose it.",
        "DKP is a fiat currency backed by nothing. That sword is a hard asset. Hand it over.",
        "I'll give you 10 gold for it now, or nothing when I replace you with a guy from trade chat. Clock's ticking.",
    },

    pulls = {
        "Stop talking, start pulling. Time is gold and you're bleeding both.",
        "Ready check's up. If you're not clicking yes, you're out of the trade.",
        "The market's open, pal. Pull the boss before someone else takes our position.",
        "Enough chit-chat. We didn't come here to admire the architecture. Engage.",
        "Timing is everything. Wait any longer and you're just paying rent on an empty dungeon.",
    },

    afk = {
        "Two minutes. Taking a call from a guy who moves markets. Don't move a muscle.",
        "BRB. Gotta check my auction house positions before the close.",
        "Stepping away for 60 seconds. If you pull without me, you're shorting your own survival.",
        "Quick break. Try not to lose all our capital while I'm gone.",
        "Away from the desk. Keep the engine running.",
    },

    thanks = {
        "{buff}, for nothing? Kid, you've got a lot to learn about business. But thank you.",
        "Thank you for {buff}. Rule one: never give it away for free. Please don't learn it.",
        "{buff}, and you didn't ask for a cut? I should be worried. Thank you, pal.",
        "{buff} for zero down. Best deal I've made all year, and I didn't even have to lie. Thank you.",
        "Thank you for {buff}. Greed is good. But you're not so bad either.",
    },

    campfire = {
        "Nice fire. Who owns it? I'll give you double.",
        "A free fire with free buffs? Somebody here's getting fleeced, and for once it's not my fault. Thank you.",
        "Lunch is for wimps. Campfires, I'll allow. Thanks, everybody.",
        "You see a campfire. I see three people giving away assets. Thank you. Never change.",
        "I've made some of my best deals round a fire. Usually I started it.",
    },

    gifts = {
        "Thanks for the {item}, pal. I'll remember it. I remember everything that makes me money.",
        "Thank you for the {item}. That's what I call a smart investment. You'll see a return.",
        "Cheers for the {item}. Lunch is for wimps, but this is nice.",
        "Thanks for the {item}. Greed is good, but so is generosity when it's mine.",
    },

    favours = {
        "Thanks for {favour}, pal. I'll remember it. I remember everything that makes me money.",
        "Thank you for {favour}. That's what I call a smart investment. You'll see a return.",
        "Cheers for {favour}. Lunch is for wimps, but this is nice.",
        "Thanks for {favour}. Greed is good, but so is generosity when it's mine.",
    },

    dings = {
        "{name} just hit level {level}. Up one and climbing. Buy now, sell at the top.",
        "Level {level}, {name}. Nice. You had one good day, pal. Now have another one.",
        "{name} is level {level}. That's what happens when you stop picking flowers and start picking winners.",
        "Congratulations, {name}. Level {level}. You're worth more today than yesterday. Don't tell anyone, I'm still buying.",
        "{name}, level {level}. In my business we call that growth. Then we borrow against it.",
        "{name}, level {level}. Greed is good, but so is grinding. Don't tell the pig.",
        "Level {level} for {name}. Liquidity, momentum, a new hat. That's a portfolio, pal.",
    },

    mydings = {
        "Level {level}. I'd say it's an honour, but I shorted everyone else's.",
        "I'm level {level}. If you want a friend, get a hunter to lend you one. If you want a winner, stand here.",
        "Up to level {level}. The most valuable commodity I know of is experience, and I've cornered it.",
    },
})
