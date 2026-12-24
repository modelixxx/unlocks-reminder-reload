--the order of the entries really don't matter (except for GENERIC_..). the positions they are in now are just for pos clarification 

local myMod = RegisterMod("My Awesome Mod", 1)

myMod:AddCallback(ModCallbacks.MC_POST_MODS_LOADED, function()
    if not UnlocksReminderAPI then return end

    local shared = UnlocksReminderAPI.Shared
    ---@type URRCharacterPack[] --have urrapi_types.lua in your mod's folder for this to work. optional
    local CHARS = { --use it if you have more than 1 character (tainted included)
        -- default char template
        {
            mod = "ModName", --optional, just in case
            character = "CharacterXMLName", --exact players.xml name
            tainted = false,
            entries = {
                { item = "",   pos = Vector(122, 202), scale = 0.6 },--delirium
                { item = "",   pos = Vector(112, 214), scale = 0.6 }, --isaac
                { item = "",   pos = Vector(126, 221), scale = 0.6 },--blue baby
                { item = "",   pos = Vector(104, 223), scale = 0.6 },--satan
                { item = "",   pos = Vector(116, 232), scale = 0.6 },--lamb
                { item = "",   pos = Vector(95, 234), scale = 0.6 },--bossrush
                { item = "",   pos = Vector(92, 248), scale = 0.6 },--hush
                { item = "",   pos = Vector(107, 246), scale = 0.6 }, --mother
                { item = "",   pos = Vector(120, 250), scale = 0.6 },--beast
                { item = "",   pos = Vector(99, 208), scale = 0.6 },--moms heart
                { item = "",   pos = Vector(131, 237), scale = 0.6 },--mega satan
                { trinket = "",   pos = Vector(134, 206), scale = 0.6 }, --greed
                { gfx = "", size = 32, achievement = "ACHIEVEMENT_NAME", pos = Vector(140, 217), scale = 0.6 },--greedier

                shared.GENERIC_FULL,
                { item = "", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
            },
        },
        -- tainted template
        {
            mod = "ModName",
            character = "CharacterXMLName",
            tainted = true,
            entries = {
                { item = "",   pos = Vector(122, 202), scale = 0.6 },--delirium
                { trinket = "", mark = "tainted_four",  pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "", size = 64, achievement = "ACHIEVEMENT_NAME",   pos = Vector(137, 211), scale = 0.3 },--greedier
                { gfx = "", size = 64, mark = "tainted_duo",   pos = Vector(93.0, 238.0), scale = 0.2 },--bossrush,hush
                { trinket = "",   pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "",   pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "", size = 128, achievement = "ACHIEVEMENT_NAME",   pos = Vector(133.0, 232.0), scale = 0.15 },--mega satan

                shared.GENERIC_MARKS_TAINTED
            },
        },
    }

    --use if you've declared the CHARS table. you can just use the AddPack function if you only have 1 character
    for _, pack in ipairs(CHARS) do
        UnlocksReminderAPI.AddPack(pack)
    end
end)