local Data = {}

Data.unlocks = {
    [PlayerType.PLAYER_ISAAC] = {
        { id = CollectibleType.COLLECTIBLE_D_INFINITY, pos = Vector(122, 204), scale = 0.5 }, --delirium
        { id = CollectibleType.COLLECTIBLE_ISAACS_TEARS, pos = Vector(112, 214), scale = 0.6 }, --isaac
        { id = CollectibleType.COLLECTIBLE_D20, pos = Vector(126, 221), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_MOMS_KNIFE, pos = Vector(104, 223), scale = 0.5 }, --satan
        { trinket = TrinketType.TRINKET_MISSING_POSTER, pos = Vector(116, 232), scale = 0.5 }, --lamb
        { trinket = TrinketType.TRINKET_ISAACS_HEAD, pos = Vector(95, 234), scale = 0.65 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_FARTING_BABY, pos = Vector(95, 248), scale = 0.5 }, --hush
        { id = CollectibleType.COLLECTIBLE_MEAT_CLEAVER, pos = Vector(107, 246), scale = 0.5 }, --mother
        { id = CollectibleType.COLLECTIBLE_OPTIONS, pos = Vector(120, 250), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/lostbaby.png", achievement = Achievement.LOST_BABY, pos = Vector(99, 211), scale = 0.6 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/crybaby.png", achievement = Achievement.CRY_BABY, pos = Vector(131, 237), scale = 0.5 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_LIL_CHEST, pos = Vector(134, 211), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_D1, pos = Vector(140, 219), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_MAGDALENE] = {
        {}
    }
}

return Data