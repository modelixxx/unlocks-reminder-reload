# Unlocks Reminder Reload
A REPENTOGON-based remake of the [older quality of life mod](https://steamcommunity.com/sharedfiles/filedetails/?id=3334902042), now with completely reworked unlocks displaying, live counters, mod support, all of which is highly configurable via RGON's ImGui.

**Requires [REPENTOGON](https://repentogon.com/) to function.**

## Features
The main function of the mod stays the same - displaying you the unlocks in the bottom left side of the screen. However, now the mod uses different concept of showing the items, which is the database system that stores and displays each unlock for each character one by one.
- Thanks to that, now the mod will automatically show the unlocks you've unlocked as completed on the sheet.
- Counters! Once scrapped feature in the original version of the mod, is now back better than it can be, with live counting of Greed donation machine, global (Death Cert., Mega Mush, Mega Blast) and daily (Dedication, Modem, Cracked Crown) unlocks!
- Mod support is finally here!! After 2 long years of asking, it's actually here. Also featuring *experimental* API, which lets you add your own reminders to your characters! (more on this later)
  
And the best of it all is - that it's highly customizable! Just press the ~ in the menu and click "Unlocks Reminder Reload", to access a moderate config list. Don't like the marks hint layer or want it more transparent? It's your command. Counters aren't for you? Then get rid of them! ~~We even added an option for rideable dragons counter!~~

## Currently supported mods
Unlocks Reminder Reload currently supports the following mods (with more to come!):
- [Fiend Folio: RELOADED](https://steamcommunity.com/sharedfiles/filedetails/?id=3778123093)
- [Samael](https://steamcommunity.com/sharedfiles/filedetails/?id=897795840)
- [Epiphany](https://steamcommunity.com/sharedfiles/filedetails/?id=3012430463)
- [Repentance Plus!](https://steamcommunity.com/sharedfiles/filedetails/?id=2627014611)
- [Community Remix](https://steamcommunity.com/sharedfiles/filedetails/?id=3128085237)
- [Andromeda](https://steamcommunity.com/sharedfiles/filedetails/?id=2722017893)

## Unlocks Reminder API
Warning: this is currently experimental and has the possibility to not work perfectly. The feedback from those who'd test it would be very appreciated.

You can add your own Reminders to your great characters using the mod's API. The process is rather simple - use UnlocksReminderAPI.AddPack function in your code somewhere to then add your entries. For the full instruction see [this readme](./scripts/mods/README_API.md) and [this template](./scripts/mods/template.lua).

## Author's note
This is my first mod on full-on lua, and it turned out to be a lot bigger than I expected. If you've found a bug / crash / have a suggestion regarding code, mod etc., please don't be shy to connect me via github/steam/discord. Any help in further polishing of the mod is greatly appreciated.
Also, the mod has saved sprites from other mods. It is done exclusively to make the work with some particular unlocks easier and not so dependent on other mod (e.g. if mod's author changes the location/name of sprite so that URR won't lose the unlock). All of the work saved in gfx/ui/unlocks reminder/icons/mods belongs to the mod's authors.
