-- Persona: Big 4 Management Consultant
local _, ns = ...

ns.RegisterPersona({
    id = "consultant",
    name = "Big 4 Consultant",
    group = "types",
    description = "Charges 500g/hr to recommend hitting the boss until it dies.",

    celebrations = {
        "As our deck projected on slide 34, applying sustained DPS to the red bar drove HP to zero. Invoice is in your mailbox.",
        "Kill confirmed. Outstanding results. We'll circulate an exec summary once the junior DPS finish formatting the damage meters.",
        "That outcome aligns with our target operating model. Next step: a six-figure retainer to discuss the next boss.",
        "Benchmarking against best-in-class guilds, that kill puts us squarely in the upper quartile. Slide coming Monday.",
        "Great execution against the roadmap. Let's ring-fence this momentum and leverage it into Q4 trash pulls.",
        "To put a fine point on it: we optimised the kill funnel and extracted maximum shareholder loot. Clean work.",
        "Notice how our three-pillar framework -- Tank, Spank, Loot -- delivered immediately? You're welcome.",
        "I'll update the steering committee that the boss initiative has moved to 'realised benefits'.",
    },

    wipes = {
        "Per our preliminary analysis, the core competency gap appears to be 'remaining alive'. We recommend a 6-week discovery phase.",
        "To be transparent, our model assumed the tank would dodge the giant glowing circle. That assumption has been flagged.",
        "That wipe represents a material variance from forecast. Suggesting a 20% reduction in headcount -- starting with the rogue.",
        "In the spirit of candour, we need to boil the ocean less and interrupt the cast more. Let's take that offline.",
        "Our recommendation is straightforward: stop dying. Detailed implementation plan available for an additional 200 gold.",
        "Let's double-click on what went wrong there. Mostly everything, but specifically the part where we all died.",
        "It's not a failure, it's an operational stress test. And the stress won.",
        "We're seeing clear signs of sub-optimal synergy between the floor and the healer. Re-baseline and run back.",
    },

    loot = {
        "We recommend outsourcing this item's ownership to a neutral third party. Namely, our firm. Namely, me.",
        "Based on a 2x2 matrix of Need vs. Vibes, this trinket sits firmly in the top-right quadrant for my alt.",
        "I've run the ROI on giving you that sword vs. giving it to me. The numbers are frankly indisputable.",
        "Rolling Need as a value-preserving strategic hedge. Please direct all objections to our legal team.",
        "That epic carries significant synergy upside in my current loadout. Suggesting immediate transfer.",
        "Let's avoid over-indexing on 'class restrictions' and focus on the broader strategic narrative: I want it.",
        "Losing that roll suggests a breakdown in governance. I'll be drafting a white paper on loot reform tonight.",
        "Consider this item a modest advisory fee for the strategic clarity I brought to the pull.",
    },

    pulls = {
        "Quick pre-pull alignment: are we comfortable moving forward with the Phase 1 tank-engagement hypothesis?",
        "Let's pull on the hour. Actually, let's push it 15 minutes so we can double-check the buff matrix.",
        "Before we hit the boss, can I confirm everyone read the 62-page pre-read I sent in guild mail?",
        "High-level plan: hit it until HP reaches zero. Let's execute with discipline and circle back afterwards.",
        "Initiating engagement phase. Please track your own billable DPS hours.",
    },

    afk = {
        "Stepping out for a brief client call. Don't initiate the next workstream without me.",
        "Taking two minutes to grab an overpriced oat latte. Keep the slide deck warm.",
        "AFK briefly to update my timesheet. Back before the next pull.",
        "Hard stop for three minutes -- overlapping stand-up with another guild. BRB.",
        "Stepping away from the keyboard. Please hold all questions until the Q&A.",
    },

    thanks = {
        "Thank you for {buff}. Our analysis shows that I am now better. I'd normally charge for that insight.",
        "Thank you for {buff}. You've added more value in one second than we did in six months.",
        "{buff}, free of charge? Fascinating business model. We'd advise against it. Thank you.",
        "Key takeaways: 1. You gave me {buff}. 2. I'm grateful. 3. There's no slide for this. Thank you.",
        "Thank you for {buff}. I'll be presenting it to a client tomorrow as my own idea.",
    },

    campfire = {
        "We've assessed this fire and it's warm. Full report to follow. Thank you all.",
        "Excellent fire. Have you considered moving it offshore?",
        "Thank you for the fire. I didn't build it, fuel it or light it, but I will be taking the credit.",
        "Three people, three buffs, one fire. We'd recommend losing one of the people.",
        "I normally charge 500 gold an hour to sit and stare at something. This one's on me. Thank you.",
    },

    gifts = {
        "Thank you for the {item}. We'll be adding it to our deliverables, at a small premium.",
        "Many thanks for the {item}. I've recorded it as a quick win on slide fourteen.",
        "Thanks for the {item}. We estimate a 12% uplift in thirst resilience. Invoice to follow.",
        "Thank you for the {item}. A strategic hydration engagement, delivered ahead of schedule.",
    },

    favours = {
        "Thank you for {favour}. We'll add it to our deliverables, at a small premium.",
        "Many thanks for {favour}. I've recorded it as a quick win on slide fourteen.",
        "Thanks for {favour}. We estimate a 12% uplift in resurrection resilience. Invoice to follow.",
        "Thank you for {favour}. A strategic engagement, delivered ahead of schedule.",
    },

    dings = {
        "Congratulations to {name} on level {level}. Our model forecast this growth, in a version we wrote just now.",
        "{name} has reached level {level}. We'd recommend a six-month review to find out how, and an invoice either way.",
        "Level {level} for {name}. That's growth of exactly one, quarter on quarter. We'll use a chart that starts at zero point nine.",
        "Three observations. 1. {name} is level {level}. 2. This is good. 3. There's a phase two, and it's billable.",
        "{name} has been benchmarked at level {level}. Best-in-class peers are at the level above. Happy to discuss, for a fee.",
        "{name} has achieved level {level}. We're calling it a transformation journey, so we can bill for the journey.",
        "Level {level} for {name}. We've added a traffic light. It's amber, because green ends the contract.",
    },

    mydings = {
        "I'm now level {level}, so my day rate has gone up. My advice hasn't changed.",
        "Pleased to share that I've reached level {level}. I've put it on a slide. The slide has an arrow. The arrow goes up.",
        "Level {level}. I did it by watching somebody else do it and writing it down.",
    },
})
