# GroupChevron

A World of Warcraft addon (Interface 16001, WoW: Forever client) that makes the members of your party or raid easy to spot in a crowd. Standalone: no dependency on any other addon, nothing uploaded. It saves nothing but its settings.

## Features

GroupChevron helps you quickly identify your group members, friends and guildmates in a crowd.
The addon achieves this by acting on the nameplates.
The addon is still being tested.

- Adds a pink chevron above group members
- Adds a blue chevron above friends (and Battle.net friends)
- Adds a green chevron above guildmates
- Adds a yellow single chevron and a yellow name above hostile units tied to one of your quests (kill, item drop, ...), with its own colour, chevron size, text size and name height in the **Quest hostiles** section of the options
- Shows what is left to do to a quest mob instead of its chevron: a sword (kill it), a sack (loot a quest item from it), or both side by side (always the sword at the left), each above a small chevron. Your own objectives are in the quest hostiles' colour (yellow); a kind only a party member still needs is in the party quest colour (white): your kill quest and a party member's loot quest give a yellow sword and a white sack. A mob tied only to a party member's quest gets white icons. Each section's size slider is now **Icon size**, and its preview shows both icons. Read from the mob's tooltip and your quest log, in any client language (a party member's quest you don't have: a kill when its objective names the mob, else a loot); when it cannot be told (an object or event objective, combat, dungeons where the client hides the tooltip's texts), an open book above a small chevron shows instead: yellow for your own quests, white for a party member's
- Adds a white single chevron and a white name above hostile units tied to an objective a party member still has to do (the lines the mouseover tooltip shows, no addon needed on their side), with its own settings in the **Party quest hostiles** section of the **Quest mobs** options page; your own quest hostiles keep the yellow look
- Every chevron has a black outline (one **Outline** slider per section: group members, friends, guildmates, quest hostiles, party quest hostiles; default 2, from 0 = no outline to 5) and the options page shows a live preview of the chevron (chosen colour, size and outline), beside each colour swatch.
- Draws the name of every nameplate itself (players and NPCs, friendly, neutral or hostile), in the place and colour Blizzard gives it: the same font everywhere (the font chosen in the options applies to every plate), and a name never cut with "…": a name too wide for the health bar is never drawn smaller nor split: it stays on one line, wider than the bar, still whole. The rest of the plate (health bar, buffs and debuffs, cast bar, threat colour, target highlight, level, elite and raid icons) stays Blizzard's
- Changes the nameplate font
- Colors names by class
- Displays friendlies' (non-grouped players') health bars only when below 100%
- Shows every friendly player's guild on a second line below the name ("<Guild name>"), in the name's colour
- Friendly NPCs (**Friendly NPCs** section of the options): above every NPC the game shows a service cursor for (flight master, innkeeper, banker, trainer, repairer, vendor, ...), the game's own icon for it, the one a gamepad shows above the NPC in front of you (`/gchev npcicons on|off`, `/gchev npciconsize 1-15`, default 5; opacity `/gchev npciconalpha 0.1-1`, default 0.8), "<name> (<level>)" in the game's reaction colour (green friendly, yellow neutral) with the NPC's subtitle on a line below it ("<Maître des gryphons>"), every friendly NPC's plate down to that, with the health bar only while hurt, the target included, and the name moved down into the hidden health bar's place (back above the bar while it shows) (`/gchev npccompact on|off`, on by default), their name's text size (`/gchev npcsize 1-3`) and height (`/gchev npcnamegap -40-40`, default -20). All of it needs the game's friendly NPC nameplates: `/gchev npcplates on` (or the first checkbox of that section) turns them on; the addon never changes that setting by itself. The icon is drawn by the client itself (`SetUnitCursorTexture`), in any client language, for every NPC, with nothing learned or shipped; an NPC with two services shows the one the game picks
- Enemies (**Enemies** options page): the text size (`/gchev enemysize 1-3`, default 1) and height (`/gchev enemynamegap -40-40`, default 0) of the name of every unit you can attack, hostile or neutral, NPC or player; quest hostiles keep their own settings on the **Quest mobs** page. The defaults are Blizzard's size and place
- Shows raid target icons (skull, cross, ...) centred above the name, on top of the chevron or icon, on every plate the addon marks (group members, friends, guildmates, class-coloured players, quest mobs, friendly NPCs), including bar-less ones (compact plates, friendly NPCs such as escort quest NPCs) where the game hid them; Blizzard's icon beside the health bar is hidden there so it never shows twice (or, when the client keeps the mark secret, Blizzard's icon itself is moved there). Other plates (enemies and neutral units not tied to a quest) keep Blizzard's icon beside their health bar
- Opens its options from the game's add-on menu under the minimap's calendar (or with `/gchev options`)

## Layout

| Path | Content |
|---|---|
| `GroupChevron/` | the addon: `Core.lua` (pure, unit-tested logic), `QuestMarks.lua` (the quest hostiles' icons, its dependencies injected), `GroupChevron.lua` (WoW glue), `.toc`, `chevron.tga`, `icon.tga`, `quest_*.tga` |
| `assets/` | CurseForge project icon (`curseforge-icon.png`, 400×400) |
| `docs/` | implementation notes |
| `spec/` | [busted](https://lunarmodules.github.io/busted/) tests (`Core.lua` and a smoke test of the glue against a stubbed WoW API) |
| `tools/` | generators for `chevron.tga` and `icon.tga` (Python 3, no dependencies) |
| `.luacheckrc` | luacheck configuration (Lua 5.1, WoW globals) |

## Development

Lua 5.1, as in the WoW client. Keep logic that does not need the WoW API in `Core.lua`, with tests in `spec/`.

```bash
tools/check.sh
```

`tools/check.sh` runs what the CI runs (luacheck, then the busted specs) and installs the Lua tooling first with apt if it is missing (`--no-install` to only check). Without the script: `luacheck . && busted --lua=lua5.1 spec`.

Regenerate the textures from the repository root:

```bash
python3 tools/chevron_tga.py GroupChevron/chevron.tga
python3 tools/groupchevron_icon_tga.py GroupChevron/icon.tga
python3 tools/curseforge_icon_png.py assets/curseforge-icon.png
python3 tools/preview_backdrop_tga.py GroupChevron/backdrop.tga
```

Bump `## Version` in `GroupChevron/GroupChevron.toc` with every change to the addon (patch for fixes, minor for features).

To release, run **Actions -> Release -> Run workflow** on main: it releases the `## Version` already committed in the `.toc` (nothing to choose) and fails if that version has already been released. "Dry run" only checks and tests.

## Disclaimer

This is a personal project, and its real purpose is to experiment with AI-assisted coding. The WoW addon is mostly a harmless playground for that: small, low-stakes and easy to test. It was built with AI on purpose, and that's the point of it. Use it if it's useful to you; if it isn't, no hard feelings.

## License

[MIT](LICENSE)
