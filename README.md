# CorpCelebrate

A lightweight World of Warcraft add-on that posts random, cringey corporate-jargon lines to chat after boss kills, wipes and loot drops.

> **[Party]** You: I'm humbled and honoured to announce that we have successfully actioned the boss. Thank you to everyone who leaned in. Agree?

## Commands

| Command     | When to use it                     | Example line                          |
|-------------|------------------------------------|---------------------------------------|
| `/corpwin`  | After a boss kill                  | "Synergy!" / "Boss offboarded."       |
| `/corpwipe` | After a wipe or an accidental pull | "Learning opportunity." / "Scope creep." |
| `/corploot` | Rolling on, winning or losing gear | "Procurement approved." / "Trickle-down loot." |

The add-on picks the chat channel for you:

- **Raid** when you're in a raid
- **Party** when you're in a group
- **Say** when you're solo
- **Instance chat** when you're only in an instance group, such as a battleground

It never posts the same line twice in a row, and it only posts when you type a command or press a macro.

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
└── CorpCelebrate.lua
```

The `tests/` folder and the other repository files can stay or go. WoW only loads the files listed in the `.toc`.

## Macros

Press **Esc → Macros → New**, pick an icon, and put one command in the body:

```
/corpwin
```

Drag the macro to an action bar. Do the same for `/corpwipe` and `/corploot`.

## "Out of date" add-on

The `.toc` targets `## Interface: 11507` (Classic Era). If your client shows CorpCelebrate as out of date, you have two options:

- **Quick fix:** on the character select screen, click **AddOns** and tick **Load out of date AddOns**.
- **Proper fix:** find your client's interface number by typing this in game:

  ```
  /run print((select(4, GetBuildInfo())))
  ```

  Put that number on the `## Interface:` line of `CorpCelebrate.toc`, then `/reload`.

## Adding your own lines

Open `CorpCelebrate.lua` and add strings to the `celebrations`, `wipes` or `loot` tables. Keep each line under 255 characters, which is WoW's chat limit.

## Testing

The tests run the add-on outside the game with stand-ins for WoW's chat and group functions. They check channel selection, slash command registration, no back-to-back repeats, and the fallback when a message can't be sent. You need Lua 5.1, the version WoW uses:

```sh
sudo apt install lua5.1        # Debian / Ubuntu
luac5.1 -p CorpCelebrate.lua   # syntax check
lua5.1 tests/test_corpcelebrate.lua
```

GitHub Actions runs the same checks on every push.

## License

[MIT](LICENSE)
