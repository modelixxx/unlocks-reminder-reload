return function(ModSupport, shared)

    local CHARS = {
        {
            mod = "Samael",
            character = "Samael",
            tainted = false,
            entries = {
                { item = "Malakh Mot", mark = CompletionType.DELIRIUM,  pos = Vector(122, 202), scale = 0.6 },--delirium
                { gfx = "gfx/ui/unlocks reminder/icons/mods/samael/bag_o_bones.png", mark = CompletionType.ISAAC,  pos = Vector(112, 214), scale = 0.6 }, --isaac
                { item = "Spirit of Denial", mark = CompletionType.BLUE_BABY,  pos = Vector(126, 221), scale = 0.6 },--blue baby
                { item = "Reaper Bum", mark = CompletionType.SATAN,  pos = Vector(104, 223), scale = 0.5 },--satan
                { item = "Spirit of Anger", mark = CompletionType.LAMB,  pos = Vector(116, 232), scale = 0.5 },--lamb
                { item = "Punishment of the Grave", mark = CompletionType.BOSS_RUSH,  pos = Vector(95, 234), scale = 0.5 },--bossrush
                { item = "Spirit of Depression", mark = CompletionType.HUSH,  pos = Vector(92, 248), scale = 0.5 },--hush
                { item = "Thanatophobia", mark = CompletionType.MOTHER,  pos = Vector(107, 246), scale = 0.5 }, --mother
                { item = "Spirit of Acceptance", mark = CompletionType.BEAST,  pos = Vector(120, 250), scale = 0.5 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/other/dedication.png", mark = CompletionType.MOMS_HEART, size = 32,   pos = Vector(99, 208), scale = 0.6 },--moms heart
                { item = "Spirit of Bargaining", mark = CompletionType.MEGA_SATAN,  pos = Vector(131, 237), scale = 0.5 },--mega satan
                { gfx = "gfx/ui/unlocks reminder/icons/mods/samael/xiii.png", mark = CompletionType.ULTRA_GREED,  pos = Vector(139, 212), scale = 0.5 }, --greed

                shared.GENERIC_FULL,
                { trinket = "Wraith Skull", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "Samael",
            character = "Samael",
            tainted = true,
            entries = {
                { item = "Memento Mori", mark = CompletionType.DELIRIUM,  pos = Vector(122, 202), scale = 0.6 },--delirium
                { trinket = "Sigil of Samael", mark = "tainted_four",   pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/samael/xiiir.png", mark = CompletionType.ULTRA_GREEDIER, size = 32 ,   pos = Vector(137, 211), scale = 0.5 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/samael/soulofsamael.png", mark = "tainted_duo", size = 32,   pos = Vector(93.0, 238.0), scale = 0.5 },--bossrush,hush
                { item = "Thanatophilia", mark = CompletionType.MOTHER,   pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { trinket = "Sigil of Lilith",  mark = CompletionType.BEAST,  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/samael/ferryman.png", mark = CompletionType.MEGA_SATAN, size = 64, pos = Vector(133.0, 232.0), scale = 0.5 },--mega satan

                shared.GENERIC_MARKS_TAINTED
                },
        },
    }

    for _, pack in ipairs(CHARS) do
        ModSupport.addPack(pack)
    end
end