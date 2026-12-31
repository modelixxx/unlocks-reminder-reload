return function(ModSupport, shared)
    local CHARS = {
        {
            mod = "Andromeda",
            character = "Andromeda",
            tainted = false,
            entries = {
                { item = "Harmonic Convergence", mark = CompletionType.DELIRIUM, pos = Vector(122, 202), scale = 0.6 },--delirium
                { trinket = "Crying Pebble", mark = CompletionType.ISAAC, pos = Vector(112, 214), scale = 0.6 }, --isaac
                { item = "Gravity Shift", mark = CompletionType.BLUE_BABY,  pos = Vector(126, 221), scale = 0.6 },--blue baby
                { trinket = "Meteorite", mark = CompletionType.SATAN,  pos = Vector(104, 223), scale = 0.6 },--satan
                { item = "Extinction Event", mark = CompletionType.LAMB,  pos = Vector(116, 232), scale = 0.6 },--lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/andromeda/andromeda_runes.png", mark = CompletionType.BOSS_RUSH, pos = Vector(95, 234), scale = 0.6 },--bossrush
                { item = "Celestial Crown", mark = CompletionType.HUSH,  pos = Vector(92, 248), scale = 0.6 },--hush
                { item = "Juno", mark = CompletionType.MOTHER,  pos = Vector(107, 246), scale = 0.6 }, --mother
                { item = "Pallas", mark = CompletionType.BEAST,  pos = Vector(120, 250), scale = 0.6 },--beast
                { item = "Baby Pluto", mark = CompletionType.MEGA_SATAN,  pos = Vector(131, 237), scale = 0.6 },--mega satan
                { trinket = "Stardust", mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 206), scale = 0.6 }, --greed
                { item = "​Ophiuchus", mark = CompletionType.ULTRA_GREEDIER, pos = Vector(140, 217), scale = 0.6 },--greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/andromeda/spode.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        -------------------- tainteds -------------------- 
        {
            mod = "Andromeda",
            character = "AndromedaB",
            tainted = true,
            entries = {
                { item = "Singularity", mark = CompletionType.DELIRIUM,  pos = Vector(122, 202), scale = 0.6 },--delirium
                { trinket = "Alien Transmitter", mark = CompletionType.ISAAC,  pos = Vector(112, 214), scale = 0.6 }, --isaac
                { item = "Book of Cosmos", mark = CompletionType.BLUE_BABY,  pos = Vector(126, 221), scale = 0.6 },--blue baby
                { trinket = "Moon Stone", mark = CompletionType.SATAN,  pos = Vector(102, 225), scale = 0.5 },--satan
                { item = "Luminary Flare", mark = CompletionType.LAMB,  pos = Vector(113, 232), scale = 0.5 },--lamb
                { trinket = "Polaris", mark = CompletionType.BOSS_RUSH,  pos = Vector(95, 234), scale = 0.5 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/mods/andromeda/sirius.png", mark = CompletionType.BOSS_RUSH,   pos = Vector(89, 233), scale = 0.5 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/mods/andromeda/soul_of_andromeda.png", mark = CompletionType.HUSH,   pos = Vector(92, 248), scale = 0.6 },--hush
                { item = "Ceres", mark = CompletionType.MOTHER,  pos = Vector(107, 246), scale = 0.6 }, --mother
                { item = "Vesta", mark = CompletionType.BEAST,  pos = Vector(120, 250), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/andromeda/wisp_beggar.png", size = 64, mark = CompletionType.MEGA_SATAN,   pos = Vector(131, 234), scale = 0.4 },--mega satan
                { trinket = "Euclidean Stone", mark = CompletionType.ULTRA_GREED,  pos = Vector(135, 208), scale = 0.6 }, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/mods/andromeda/the_unknown.png", mark = CompletionType.ULTRA_GREEDIER, pos = Vector(141, 220), scale = 0.5 },--greedier

                shared.GENERIC_FULL,
                { item = "Chiron", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
    }

    for _, pack in ipairs(CHARS) do
        ModSupport.addPack(pack)
    end
end