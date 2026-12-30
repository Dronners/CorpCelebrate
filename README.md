# CorpCelebrate

A lightweight World of Warcraft add-on that posts random, cringey corporate-jargon lines to chat after boss kills, wipes, loot drops, level-ups, pre-pull waits and AFK breaks.

> **[Party]** You: I'm humbled and honoured to announce that we have successfully actioned the boss. Thank you to everyone who leaned in. Agree?

## Commands

| Command     | When to use it                     | Example line                          |
|-------------|------------------------------------|---------------------------------------|
| `/corpwin`  | After a boss kill                  | "Synergy!" / "Boss offboarded."       |
| `/corpwipe` | After a wipe or an accidental pull | "Learning opportunity." / "Scope creep." |
| `/corploot` | When gear is up for a roll         | "Procurement approved." / "Trickle-down loot." |
| `/corppull` | Before pulling a boss              | "Just waiting on stakeholder sign-off to engage." |
| `/corpafk`  | Stepping away or bio breaks (also sets your `<AFK>` Out-of-Office auto-reply outside battlegrounds and arenas) | "Stepping away for a quick mindfulness break. Back in 5." |
| `/corpfire` | Sitting round a campfire            | "I see a warm lead. Thank you for having me, everyone!" |
| `/corpding` | Someone levels up: your target, or you if you haven't got one | "Huge congratulations to Bob on being promoted to level 42!" |
| `/corpwelcome` | Someone joins: welcomes the group member you're targeting by name, or the whole group if you aren't targeting one | "Welcome aboard, Bob. This is your captain speaking. Your seat is wherever the healer can see you." |

The add-on picks the chat channel for you:

- **Raid** when you're in a raid
- **Party** when you're in a group
- **Say** when you're solo
- **Instance chat** when you're only in an instance group, such as a battleground

`/corpfire` is the exception. It always uses **Say**, because the people round a campfire are often strangers. `/corpding` uses Say too if your target isn't in your group. `/corpwelcome` only posts when you're in a group.

It never posts the same line twice in a row, and it only posts when you type a command or press a macro, unless you turn on [automatic posting](#automatic-posting).

## Personas

Each persona has its own celebrations, wipe excuses, loot lines, pre-pull lines, AFK excuses, thank-yous, campfire small talk, level-up congratulations and welcomes — plus location-aware lines for dungeons, raids, battlegrounds and the open world (naming the boss, zone or opposing faction), item-aware loot roll lines, class-aware level-up lines, and late-night lines between midnight and 5am. Tick as many as you like: the commands pick at random from every ticked persona, so you can have one small list or one big one.

| Group | Persona | What they're like | Lines |
|---|---|---|---|
| World of Warcraft | **Alliance Head Office** | Stormwind middle management. The Light, the King and the quarterly review. | 126 |
|  | **Horde Head Office** | Orgrimmar middle management. Blood, thunder and blue-sky thinking. | 123 |
|  | **Corporate Murloc** | Mrglglgl. Comes with a translation. | 87 |
|  | **Overworked Peon** | Work, work. Would like a word about work-life balance. | 87 |
|  | **DKP Raid Leader** | Performance management by spreadsheet. Everything costs you points. | 87 |
| Office types | **LinkedIn Influencer** (default) | The original middle-management cringe. Agree? | 377 |
|  | **HR Business Partner** | Weaponised empathy. Mandatory fun. Already drafting your exit interview. | 84 |
| Awkward bosses | **Michael Scott** | World's Best Boss. Wants to be loved. Has prepared a speech. | 143 |
|  | **Bill Lumbergh** | Passive-aggressive manager. Gonna need you in on Saturday. | 94 |
|  | **David Brent** | A mate first, a boss second. Has brought his guitar. | 94 |
|  | **Dwight Schrute** | Assistant (to the) Raid Leader. Trusts nobody, especially mages. | 128 |
| Ruthless bosses | **Gavin Belson** | Tech CEO. Every boss kill makes the world a better place. | 137 |
|  | **Gordon Ramsay** | Caps lock stuck on. It's RAW. You're an idiot sandwich. | 137 |
|  | **Unhinged President** | Tremendous kills. The best. Many people are saying it. | 206 |
| Announcers | **UK Train Station Announcer** | We apologise for the late running of this boss kill. | 88 |
|  | **Soccer Pundit** | At the end of the day, the boss had health and we took it off him. | 87 |
|  | **David Attenborough** | Nature documentary, in a hushed voice. Must never interfere. | 108 |
|  | **Airline Captain** | This is your captain speaking. We're expecting some light wiping. | 103 |
| Extremely online | **Gen Z Intern** | No cap, this raid could have been an email. Logs off at five. | 87 |
|  | **Twitch Streamer** | Talks to chat. Did you clip that? Smash that follow button. | 87 |
|  | **MrBeast** | Last one out of the fire wins. Subscribe. | 87 |
|  | **Facebook Boomer** | Types with far too many dots... Regards, Keith | 88 |

Only the LinkedIn Influencer is ticked to start with. If you untick everything, it's used anyway, so the commands always have something to say.

### Choosing personas

Open **Esc → Options → AddOns → CorpCelebrate**, type `/corp`, or click the CorpCelebrate button on the minimap or its entry in the add-on menu there (Left-click opens options, Right-click cycles automatic posting mode, Middle-click previews a line). Drag the button to move it, or untick **Minimap button** in the options to hide it. There's a tick box for each persona, a **Preview** button that shows you a sample line (only you see it), **Tick all** / **Untick all** buttons, and a **Separate for this character** checkbox if you want alts to keep their own persona picks. Personas are listed in groups, and each group has a button that ticks or unticks all of it. If nothing is ticked, the default persona (LinkedIn Influencer) is used.

You can do the same from chat:

| Command | What it does |
|---|---|
| `/corp` | Open the options panel |
| `/corp list` | Show every persona and whether it's ticked |
| `/corp on michael` | Tick a persona (by name, or the start of one) |
| `/corp off influencer` | Untick a persona |
| `/corp all` / `/corp none` | Tick or untick every persona |
| `/corp char on` / `/corp char off` | Save personas separately for this character, or share them account-wide |
| `/corp reset` | Back to the default persona only |
| `/corp preview lumbergh` | Show yourself a sample line |
| `/corp auto on` / `/corp auto off` | Post to your group automatically, or turn automatic posting off |
| `/corp log` | Show what automatic posting did lately, and why it stayed quiet |
| `/corp test on` / `/corp test off` | Automatic lines show only in your own chat window, or go to your group |
| `/corp thanks on` / `/corp thanks off` | Whisper a thank-you to strangers who buff you |
| `/corp notes on` / `/corp notes off` | Tell you when someone else's CorpCelebrate posted instead of yours |
| `/corp who` | List who in your group has CorpCelebrate |

Your choices are saved between sessions.

## Automatic posting

CorpCelebrate can post for you when something happens. It starts as **Just me**: the lines show in your own chat window and nobody else sees them. When you're ready to share them, type `/corp`, click **Automation...** and choose **My group**, or type `/corp auto on`. To stop them altogether, choose **Off**.

| When | Posts a line like | First in each dungeon or raid | After that |
|---|---|---|---|
| A boss is killed | `/corpwin` | always | 20% |
| A boss wipes you, or the whole group is dead | `/corpwipe` | always | 25% |
| A loot roll starts on a blue or better item (not from a boss, which already got its line) | `/corploot` | 20% | 20% |
| Someone starts a ready check | `/corppull` | always | 20% |
| You or someone in your group levels up | `/corpding` | always | 100% |

20% works like **drawing from a bag of five** with one winner in it. Each time it doesn't post, one is taken out, so the next boss is 25% (1 in 4), then 33%, then 50%, then certain. Once it posts, the bag refills. You get one line somewhere in every five bosses, equally likely to be any of them, and never a long silence.

"First" starts over when you enter a different dungeon or raid, or the same one after half an hour away. A corpse run, a `/reload` or a quick relog doesn't count as a new start.

`/corpafk` stays manual, because the game can't tell you're about to step away. So does `/corpfire`, because the game only lets add-ons use Say outdoors when you've just pressed something.

### Just me

This is how CorpCelebrate starts, so you can see how it behaves before your group does. Automatic lines show only in your own chat window, even solo in the open world. Your group sees nothing, and anyone else running CorpCelebrate posts as normal. The first line tells you how to go live, and `/corp log` shows when the chance said no. To come back to it later, choose **Just me (try it out)** on the Automation page, or type `/corp test on`.

### Fine-tuning

Also on the Automation page, you can:

- switch each trigger on or off, choose whether the first one always posts, and set its chance: 100%, 50%, 33%, 25%, 20% or 10% (bags of 1, 2, 3, 4, 5 and 10)
- choose **where** it posts: open world, dungeons, raids, battlegrounds and arenas. Raids, battlegrounds and arenas start unticked.

Good to know:

- Lines go to party, raid or instance chat. The game doesn't let add-ons post in Say in the open world on their own, so when you're solo outdoors nothing is posted. Solo inside a dungeon, it posts in Say.
- If someone else's CorpCelebrate posts instead of yours, a note in your own chat window says so. Untick **Tell me why my line wasn't posted** on the Automation page to hide these notes.
- If several people in your group run CorpCelebrate, only one of them posts, and they all share one chance and one count. Each copy waits a moment at random, then tells the others it's answering with a hidden add-on message. If two copies answer at the same moment, they hear each other and the one whose character name sorts first posts. So a boss kill gets one line whether one person or the whole raid runs it. `/corp who` shows who else has it; if they show up, the messages are getting through.
- It posts at most one line of each kind every 30 seconds. Level-ups are the exception: everyone gets their own.
- Lines arrive two to four seconds after the event, not on the same instant.

### Saying thanks

CorpCelebrate can whisper a thank-you to strangers who buff you. For example, from the LinkedIn Influencer: *"Huge thanks for Arcane Intellect! Companies don't buff people. People buff people. Let's connect."*

It's off until you turn it on. Tick **Whisper a thank-you to strangers who buff you** on the Automation page, or type `/corp thanks on`. It's part of automatic posting, so that has to be on too. With **Just me (try it out)** you see the whispers but nobody gets them.

- Each person gets one whisper every half hour at most. If they cast several buffs in a row, the whisper names them all.
- A second tickbox, **Whisper a thank-you to anyone who trades you food, water or a healthstone**, thanks the mage or warlock, as long as you give nothing back. Unlike the buff thank-yous, this includes people in your group. It shares the half-hour limit, so a mage who hands you water then food gets one whisper. Tables don't count, because the game doesn't say who made them.
- A third tickbox, **Whisper a thank-you for resurrections, summons and opened lockboxes**, thanks them once you accept, or once a rogue has unlocked a box you put in the "will not be traded" slot (tips are fine). These are rare, so group members count too. The same half-hour limit applies, and a rez then a summon from the same person is one whisper.
- Topping up a buff you already have counts too.
- Only buffs that last two minutes or more count, so heals and shields don't set it off.
- Whispers go out a few seconds after the buff, and never while you're fighting. If a fight lasts more than a minute, that thank-you is skipped.
- The game hides buff details from add-ons during some fights, so buffs cast then may be missed.
- People in your group aren't whispered.
- Lines come from whichever personas you've ticked, like everything else. To keep whispers to one persona instead, pick it under **Whisper as** on the Automation page.
- It works anywhere in the open world. In dungeons, raids, battlegrounds and arenas it follows your **Post in** choices.

## Installation

1. Download the latest release, or click **Code → Download ZIP**.
2. Extract it into your add-ons folder, for example:
   `World of Warcraft\_classic_era_\Interface\AddOns\`
3. Make sure the folder is called exactly **`CorpCelebrate`**. GitHub ZIPs extract as `CorpCelebrate-main`, so rename the folder, or WoW won't load it.
4. Restart the game, or type `/reload`.

The finished layout should look like this:

```
Interface/AddOns/CorpCelebrate/
├── CorpCelebrate.toc
├── Bindings.xml
├── CorpCelebrate.lua
├── Automation.lua
├── Thanks.lua
├── Options.lua
└── Personas/
    ├── Influencer.lua
    ├── MichaelScott.lua
    └── ...
```

The `tests/` folder and the other repository files can stay or go. WoW loads `Bindings.xml` and the files listed in the `.toc`.

## Keybindings and macros

You can bind any command directly under **Esc → Options → Keybindings → CorpCelebrate** without using up macro slots.

If you prefer action-bar buttons, press **Esc → Macros → New**, pick an icon, and put one command in the body:

```
/corpwin
```

Drag the macro to an action bar. Do the same for `/corpwipe`, `/corploot`, `/corppull`, `/corpafk`, `/corpfire`, `/corpding` and `/corpwelcome`.

## "Out of date" add-on

The `.toc` targets `## Interface: 16001, 16002` (WoW Forever 1.60.1 and 1.60.2). If your client shows CorpCelebrate as out of date, you have two options:

- **Quick fix:** on the character select screen, click **AddOns** and tick **Load out of date AddOns**.
- **Proper fix:** find your client's interface number by typing this in game:

  ```
  /run print((select(4, GetBuildInfo())))
  ```

  Put that number on the `## Interface:` line of `CorpCelebrate.toc`, then `/reload`.

## Adding your own lines

Each persona is a file in `Personas/`. Open one and add strings to its `celebrations`, `wipes`, `loot`, `pulls`, `afk`, `thanks`, `gifts`, `healthstones`, `favours`, `lockpicks`, `campfire`, `dings` (someone else levels up), `mydings` (you do), `welcomes` (one person) or `groupwelcomes` (everyone) tables. You can also add optional `places` (`dungeon`, `raid`, `pvp`, `world`, supporting `{boss}`, `{zone}` and `{enemy}`), `context` (`loot` with `{item}`, `dings` with `{name}`, `{level}` and `{class}`), and `lateNight` (midnight–5am) tables. Loot lines post as a roll starts, so don't write them as if someone has already won. Keep each line under 255 characters, which is WoW's chat limit (and under 200 for lines with placeholders so long names fit). In `thanks` lines, write `{buff}` where the buff's name should go (`{item}` in `gifts`, `healthstones` and `lockpicks` lines, `{favour}` in `favours` lines). Level-up lines use `{name}` and `{level}` the same way; `mydings` lines only have `{level}`. `welcomes` lines use `{name}`; `groupwelcomes` lines have no placeholders.

## Adding a persona

1. Copy one of the files in `Personas/` and give it a new name, e.g. `Personas/AgileCoach.lua`.
2. Change the `id` (short, lowercase, no spaces), `name` and `description`, and replace the lines. Set `group` to `azeroth`, `types`, `awkward`, `ruthless`, `announcers` or `online`; without one it's listed under Others.
3. Add the file to `CorpCelebrate.toc`, after the other persona files and before `Automation.lua`.

It appears in the options panel and in `/corp list` automatically. To remove a persona, delete its file and its line in the `.toc`.

## Testing

The tests load the add-on outside the game, in `.toc` order, with stand-ins for WoW's chat, group, frame, timer, event and settings functions. They check channel selection, slash commands, persona mixing and saved choices, the options panel's tick boxes, automatic posting (triggers, places, chance, cooldown, group wipes and the one-copy-posts rule), thank-you whispers, no repeats until every line has had a turn, every line's length, and the fallback when a message can't be sent. You need Lua 5.1, the version WoW uses:

```sh
sudo apt install lua5.1                                  # Debian / Ubuntu
luac5.1 -p *.lua Personas/*.lua                         # syntax check
lua5.1 tests/test_corpcelebrate.lua
```

GitHub Actions runs the same checks on every push.

## Releasing

New versions are uploaded to [CurseForge](https://www.curseforge.com/wow/addons) by GitHub Actions:

1. Bump `## Version:` in `CorpCelebrate.toc` and commit.
2. Tag that commit with the same version and push the tag: `git tag v1.4.3 && git push origin v1.4.3`.

The release workflow checks the tag matches the `.toc`, runs the tests, then the [BigWigs packager](https://github.com/BigWigsMods/packager) builds the zip, writes the changelog from the commits since the last tag, and uploads it. `.pkgmeta` keeps the tests and README out of the zip. It needs a repository secret called `CF_API_KEY`, a token from [wow.curseforge.com/account/api-tokens](https://wow.curseforge.com/account/api-tokens).

## Feedback

Found a bug, or got a line that deserves to be in here? Open an issue on [GitHub](https://github.com/Dronners/CorpCelebrate/issues), or whisper **Cantankerous Girth** in WoW Forever.

## License

[MIT](LICENSE)
