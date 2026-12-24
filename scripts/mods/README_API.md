## You can add your own modded character's unlocks using the new Unlocks Reminder API. 
To do so, register a pack inside some callback in your main.lua (MC_POST_MODS_LOADED (REPENTOGON callback) would be perfect for this)) (or you can play with other files too if you want to be cool).

The example use is as follows:
```lua
local myMod = RegisterMod("your awesome mod name", 1)

...

myMod:AddCallback(ModCallbacks.MC_POST_MODS_LOADED, function()
    if not UnlocksReminderAPI then return end

    local shared = UnlocksReminderAPI.Shared --needed for shared sprites. just always write it

    UnlocksReminderAPI.AddPack({ --function which creates the pack 
        mod = "MyModGlobal", --optional, global var check
        character = "MyCharacter", --the name should be EXACTLY as it defined in your players.xml file. if for some reason it won't work for you / you want to add extra unlocks for vanilla characters, then use playerType = Isaac.GetPlayerTypeByName("MyCharacter", false) / playerType = PlayerType.PLAYER_*VANILLACHARACTERNAME*
        tainted = false, --self-explanatory
        append = false, --should mainly be used for vanilla characters. just always leave it at false for modded
        entries = {
            --this is the main unlocks field. it has a few quirks and gimmicks, and many things depend on your mod code
            --first, there's 3 main types to display an unlock:
            { item = "My Item name", } --used for passives and actives. URR should find the sprite for the unlock by itself, comparing the name to xml file
            { trinket = "My Trinket Name", } --ditto for previous but for trinkets
            { gfx = "gfx/path/to/the/sprite" } --used for anything that's not an item or trinket (like cards, entities and so on). the path to the sprite starts from resources/, so if you have the sprite ready, just enter the path
            --each entry comes with parameters:
            .., pos = Vector(x, y) --the position of the unlock on the screen. so you wont be guessing, the approximate positions are written for you in the template.lua file, but you of course can and probably will modify them yourself.
            .., scale = s --the scale of the unlock. the best values for the best quality are divisible by 0.5 (0.5, 1.0). the others work too, but can look more smudged. test for yourself (the values close to being divisible by 0.5 work cool too (like 0.6, 0.45 etc.)).
            .., rot = r --not recommended to use, as the unlocks look really bad when rotated, with rare exceptions. default is 0.
            size = 32 / 64 / 128 --used exclusively for gfx entries. the choice here simply depends on the gfx's size in pixels - if it's bigger than 32x32, use 64, bigger than 64x64, use 128, bigger than 128x128.. then what exactly are you trying to fit in there..?

            --with those parameters, you can already make your unlocks appear on the paper. just make yourself a rule - actives/passives - use item, trinket - use trinket, anything else - use gfx.
            --but for the full compatibility you gotta add achievement check. now this is the point where it depends on your unlocks implementation. refer to this:
                have achievements implemented? (achievements.xml, using REPENTOGON)
                    yes: are they tied to the items?
                        yes: "only use achievement = "ACHIEVEMENT_NAME" corresponding to the unlock for gfx. items and trinkets will check themselves"
                        no: "use achievement = "ACHIEVEMENT_NAME" corresponding to the unlock for every entry"
                    no: use mark = CompletionType.BOSS corresponding to the unlock. for multi-goal unlocks use tables { CompletionType.BOSS1, CompletionType.BOSS2, ..} or tainted templates (mark = "tainted_duo" / "tainted_four")

            --at last, there's shared helpers. that's why you have UnlocksReminderAPI.Shared variable for at the start
            shared.GENERIC_FULL --a sheet for when you have an unlock for the full completion. put it after all the unlocks before the actual fullclear unlock
            shared.GENERIC_MARKS / shared.GENERIC_MARKS_TAINTED --the marks with bosses hints. ALWAYS PUT ONE OF THEM AS LAST ENTRY

            --so, the generic example for the item in mod with achievements implemented would look something like that:
            { item = "Sacred Heart 2", achievement = "SACRED_HEART_SECOND", pos = Vector(100, 200), scale = 0.5 },
            shared.GENERIC_MARKS
        }
    })
end)
```

You can check the mods folder to check the already implemented modded characters unlocks and to use the template. There you can also find urrapi_types.lua - throw it into your mod's folder for the autocomplete and auto typos highlighting. It's optional though.
If you have any questions, don't be shy to share your issues/suggestions with me via github/steam/any other means you know.