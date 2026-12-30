return function(ModSupport, shared)
local INSANE_MODE = { gfx = "gfx/ui/unlocks reminder/icons/mods/communityremix/insanemode.png", pos = Vector(105, 204), scale = 0.4 }
local INSANE_MODE_ALT = { gfx = "gfx/ui/unlocks reminder/icons/mods/communityremix/insanemode.png",  pos = Vector(100, 198), scale = 0.5 }
local CR_VANILLA_POS = Vector(92, 199)
local CR_VANILLA_SCALE = 0.5

    local CHARS = { --no unlocks for mega satan. no unlocks for tainteds and steven
        {
            mod = "CommunityRemix",
            character = "Adam",
            tainted = false,
            entries = {
                { item = "Forbidden Seed",   pos = Vector(122, 202), scale = 0.6 },--delirium
                { item = "The Apple",   pos = Vector(112, 214), scale = 0.6 }, --isaac
                { trinket = "Fig Leaf",   pos = Vector(126, 221), scale = 0.6 },--blue baby
                { item = "Mortal Coil",   pos = Vector(104, 223), scale = 0.6 },--satan
                { item = "Sinner's Scars",   pos = Vector(116, 232), scale = 0.6 },--lamb
                { item = "Heartache",   pos = Vector(95, 234), scale = 0.6 },--bossrush
                { trinket = "Bloody Feather",   pos = Vector(92, 248), scale = 0.6 },--hush
                { item = "Adam's Rib",   pos = Vector(107, 246), scale = 0.6 }, --mother
                { item = "The Beast of Prophecy",   pos = Vector(120, 250), scale = 0.6 },--beast
                { item = "Ophiuchus",   pos = Vector(99, 208), scale = 0.6 },--moms heart
                INSANE_MODE,
                { item = "Blood Money",   pos = Vector(134, 206), scale = 0.6 }, --greed
                { item = "Snake Eyes", pos = Vector(140, 217), scale = 0.6 },--greedier

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "CommunityRemix",
            character = "Abel",
            tainted = false,
            entries = {
                { item = "Mom's Cellphone",   pos = Vector(122, 202), scale = 0.6 },--delirium
                { trinket = "Sugar",   pos = Vector(112, 214), scale = 0.8 }, --isaac
                { item = "D3",   pos = Vector(126, 221), scale = 0.8 },--blue baby
                { item = "Mystery Meat",   pos = Vector(104, 223), scale = 0.6 },--satan
                { item = "Spice",   pos = Vector(116, 232), scale = 0.6 },--lamb
                { item = "Bowl o' Beans",   pos = Vector(95, 234), scale = 0.6 },--bossrush
                { item = "Patient Zero",   pos = Vector(92, 248), scale = 0.6 },--hush
                { trinket = "Infanticide",   pos = Vector(107, 246), scale = 0.6 }, --mother
                { item = "The Mark of Cain",   pos = Vector(120, 250), scale = 0.6 },--beast
                { item = "Gacha Bombs",   pos = Vector(99, 208), scale = 0.6 },--moms heart
                INSANE_MODE,
                { item = "The Pebble",   pos = Vector(134, 206), scale = 0.8 }, --greed
                { item = "Gummy Bear", pos = Vector(140, 217), scale = 0.8 },--greedier

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "CommunityRemix",
            character = "Elijah", --no unlock for greedier
            tainted = false,
            entries = {
                { item = "Echo Bombs",   pos = Vector(122, 202), scale = 0.6 },--delirium
                { item = "Oven Mitt",   pos = Vector(112, 214), scale = 0.6 }, --isaac
                { trinket = "Burnt Fuse",   pos = Vector(126, 221), scale = 0.6 },--blue baby
                { item = "Lead Mask",   pos = Vector(104, 223), scale = 0.6 },--satan
                { item = "Cryobombs",   pos = Vector(116, 232), scale = 0.6 },--lamb
                { item = "Molotov Cocktail",   pos = Vector(95, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/mods/communityremix/safety_scissors.png", achievement = "Elijah holds Safety Scissors",   pos = Vector(92, 248), scale = 0.6 },--hush
                { item = "Meat Hook",   pos = Vector(107, 246), scale = 0.6 }, --mother
                { item = "Crimson Stick",   pos = Vector(120, 250), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/communityremix/secret_tunnels.png", achievement = "Secret Tunnels",  pos = Vector(99, 208), scale = 0.6 },--moms heart
                INSANE_MODE,
                { trinket = "Gilded Fuse",   pos = Vector(134, 206), scale = 0.6 }, --greed

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "CommunityRemix",
            character = "Steven",
            tainted = false,
            entries = {
                shared.NO_UNLOCKS
            }
        },
        -------------------- tainteds -------------------- 
        {
            mod = "CommunityRemix",
            character = "Adam",
            tainted = true,
            entries = {
                shared.NO_UNLOCKS
                },
        },
        {
            mod = "CommunityRemix",
            character = "Abel",
            tainted = true,
            entries = {
                shared.NO_UNLOCKS
                },
        },
        {
            mod = "CommunityRemix",
            character = "Elijah",
            tainted = true,
            entries = {
                shared.NO_UNLOCKS
                },
        },
        {
            mod = "CommunityRemix",
            character = "Steven",
            tainted = true,
            entries = {
                shared.NO_UNLOCKS
                },
        },
    }

for _, pack in ipairs(CHARS) do
    ModSupport.addPack(pack)
end

local CR_VANILLA_UNLOCKS = {
    [PlayerType.PLAYER_ISAAC]        = "Akedah",
    [PlayerType.PLAYER_MAGDALENE]    = "Communion Wine",
    [PlayerType.PLAYER_CAIN]         = { trinket = "Lucky Charm" },
    [PlayerType.PLAYER_JUDAS]        = "Ceremonial Blade",
    [PlayerType.PLAYER_BLUEBABY]     = { trinket = "Bygone" },
    [PlayerType.PLAYER_EVE]          = "Occam's Razor",
    [PlayerType.PLAYER_SAMSON]       = "Donkey's Jawbone",
    [PlayerType.PLAYER_AZAZEL]       = "Goat Heart",
    [PlayerType.PLAYER_LAZARUS]      = "Misericorde",
    [PlayerType.PLAYER_EDEN]         = "_NULL",
    [PlayerType.PLAYER_THELOST]      = { gfx = "gfx/ui/unlocks reminder/icons/mods/communityremix/sanctified_heart.png", size = 64, achievement = "Sanctified Hearts", pos = CR_VANILLA_POS, scale = 0.3 },
    [PlayerType.PLAYER_LILITH]       = { trinket = "Dark Penny" },
    [PlayerType.PLAYER_KEEPER]       = { trinket = "Bum Mug" },
    [PlayerType.PLAYER_APOLLYON]     = "Cloud Nine",
    [PlayerType.PLAYER_THEFORGOTTEN] = { trinket = "Hand-Me-Downs" },
    [PlayerType.PLAYER_BETHANY]      = { trinket = "Beth's Virtue" },
    [PlayerType.PLAYER_JACOB]        = "Twin Candles",

    [PlayerType.PLAYER_ISAAC_B]        = "Akedah",
    [PlayerType.PLAYER_MAGDALENE_B]    = "Communion Wine",
    [PlayerType.PLAYER_CAIN_B]         = { trinket = "Lucky Charm" },
    [PlayerType.PLAYER_JUDAS_B]        = "Ceremonial Blade",
    [PlayerType.PLAYER_BLUEBABY_B]     = { trinket = "Bygone" },
    [PlayerType.PLAYER_EVE_B]          = "Occam's Razor",
    [PlayerType.PLAYER_SAMSON_B]       = "Donkey's Jawbone",
    [PlayerType.PLAYER_AZAZEL_B]       = "Goat Heart",
    [PlayerType.PLAYER_LAZARUS_B]      = "Misericorde",
    [PlayerType.PLAYER_EDEN_B]         = "_NULL",
    [PlayerType.PLAYER_THELOST_B]      = { gfx = "gfx/ui/unlocks reminder/icons/mods/communityremix/sanctified_heart.png", size = 64, achievement = "Sanctified Hearts", pos = CR_VANILLA_POS, scale = 0.3 },
    [PlayerType.PLAYER_LILITH_B]       = { trinket = "Dark Penny" },
    [PlayerType.PLAYER_KEEPER_B]       = { trinket = "Bum Mug" },
    [PlayerType.PLAYER_APOLLYON_B]     = "Cloud Nine",
    [PlayerType.PLAYER_THEFORGOTTEN_B] = { trinket = "Hand-Me-Downs" },
    [PlayerType.PLAYER_BETHANY_B]      = { trinket = "Beth's Virtue" },
    [PlayerType.PLAYER_JACOB_B]        = "Twin Candles",
}

for playerType, def in pairs(CR_VANILLA_UNLOCKS) do
    local entry = {}
    if type(def) == "string" then
        entry.item = def
    else
        for k, v in pairs(def) do entry[k] = v end
    end
    entry.pos = entry.pos or CR_VANILLA_POS
    entry.scale = entry.scale or CR_VANILLA_SCALE

    ModSupport.addPack({
        mod = "CommunityRemix",
        playerType = playerType,
        append = true,
        entries = {
            entry,
            INSANE_MODE_ALT,
        },
    })
end
end