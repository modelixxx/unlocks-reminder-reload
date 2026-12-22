local Data = {}

Data.paper = {
    { gfx = "gfx/ui/main menu/sheet.png", size = 128, pos = Vector(132, 250), scale = 0.85, noShadow = true },
}
Data.shared = {
    { id = CollectibleType.COLLECTIBLE_MEGA_BLAST, pos = Vector(170, 261), scale = 0.5 },
    { id = CollectibleType.COLLECTIBLE_MEGA_MUSH, pos = Vector(214, 262), scale = 0.5 },
    { id = CollectibleType.COLLECTIBLE_DEATH_CERTIFICATE, pos = Vector(265, 262), scale = 0.5 }
}
Data.dailys = {
    { gfx = "gfx/ui/unlocks reminder/icons/other/dailypaper.png", pos = Vector(42, -205), scale = 1, size = 128, noShadow = true },
    { id = CollectibleType.COLLECTIBLE_BROKEN_MODEM, pos = Vector(25, -205), scale = 0.5 },
    { trinket = TrinketType.TRINKET_CRACKED_CROWN, pos = Vector(50, -207), scale = 0.5 },
    { gfx = "gfx/ui/unlocks reminder/icons/other/dedication.png", achievement = Achievement.HORF, pos = Vector(72, -205), scale = 0.5 },
}
Data.unlocks = { --default
    [PlayerType.PLAYER_ISAAC] = {
        { id = CollectibleType.COLLECTIBLE_D_INFINITY, pos = Vector(122, 202), scale = 0.75 }, --delirium
        { id = CollectibleType.COLLECTIBLE_ISAACS_TEARS, pos = Vector(112, 214), scale = 0.6 }, --isaac
        { id = CollectibleType.COLLECTIBLE_D20, pos = Vector(126, 221), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_MOMS_KNIFE, pos = Vector(104, 223), scale = 0.5 }, --satan
        { trinket = TrinketType.TRINKET_MISSING_POSTER, pos = Vector(116, 232), scale = 0.5, rot = 5 }, --lamb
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
        { id = CollectibleType.COLLECTIBLE_EUCHARIST, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { id = CollectibleType.COLLECTIBLE_RELIC, pos = Vector(113, 215), scale = 0.6 }, --isaac
        { id = CollectibleType.COLLECTIBLE_CELTIC_CROSS, pos = Vector(126, 221), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_GUARDIAN_ANGEL, pos = Vector(106, 227), scale = 0.5 }, --satan
        { trinket = TrinketType.TRINKET_MAGGYS_FAITH, pos = Vector(118, 232), scale = 0.6 }, --lamb
        { id = CollectibleType.COLLECTIBLE_MAGGYS_BOW, pos = Vector(95, 234), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_PURITY, pos = Vector(95, 248), scale = 0.5 }, --hush
        { id = CollectibleType.COLLECTIBLE_YUCK_HEART, pos = Vector(107, 246), scale = 0.5 }, --mother
        { id = CollectibleType.COLLECTIBLE_CANDY_HEART, pos = Vector(120, 250), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/cutebaby.png", achievement = Achievement.CUTE_BABY, pos = Vector(99, 211), scale = 0.6 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/redbaby.png", achievement = Achievement.RED_BABY, pos = Vector(131, 237), scale = 0.5 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_CENSER, pos = Vector(134, 211), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_GLYPH_OF_BALANCE, pos = Vector(140, 219), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_CAIN] = {
        { trinket = TrinketType.TRINKET_SILVER_DOLLAR, pos = Vector(122, 204), scale = 0.75 }, --delirium
        { id = CollectibleType.COLLECTIBLE_SACK_OF_PENNIES, pos = Vector(113, 215), scale = 0.6 }, --isaac
        { trinket = TrinketType.TRINKET_CAINS_EYE, pos = Vector(124, 218), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_BOMB_BAG, pos = Vector(106, 227), scale = 0.5 }, --satan
        { id = CollectibleType.COLLECTIBLE_ABEL, pos = Vector(118, 232), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_CAINS_OTHER_EYE, pos = Vector(95, 234), scale = 0.7 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_D12, pos = Vector(95, 248), scale = 0.5 }, --hush
        { id = CollectibleType.COLLECTIBLE_GUPPYS_EYE, pos = Vector(107, 246), scale = 0.5 }, --mother
        { id = CollectibleType.COLLECTIBLE_POUND_OF_FLESH, pos = Vector(120, 250), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/glassbaby.png", achievement = Achievement.GLASS_BABY, pos = Vector(99, 211), scale = 0.6 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/greenbaby.png", achievement = Achievement.GREEN_BABY, pos = Vector(131, 234), scale = 0.5 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_EVIL_EYE, pos = Vector(134, 211), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_SACK_OF_SACKS, pos = Vector(140, 219), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_JUDAS] = {
        { id = CollectibleType.COLLECTIBLE_SHADE, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { id = CollectibleType.COLLECTIBLE_GUILLOTINE, pos = Vector(111.0, 217.0), scale = 0.6 }, --isaac
        { trinket = TrinketType.TRINKET_LEFT_HAND, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { trinket = TrinketType.TRINKET_JUDAS_TONGUE, pos = Vector(105.0, 227.0), scale = 0.6 }, --satan
        { trinket = TrinketType.TRINKET_CURVED_HORN, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_JUDAS_SHADOW, pos = Vector(95.0, 233.0), scale = 0.55 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_BETRAYAL, pos = Vector(95.0, 249.0), scale = 0.55 }, --hush
        { id = CollectibleType.COLLECTIBLE_AKELDAMA, pos = Vector(107.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_REDEMPTION, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/shadowbaby.png", achievement = Achievement.SHADOW_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/brownbaby.png", achievement = Achievement.BROWN_BABY, pos = Vector(131.0, 234.0), scale = 0.5 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_MY_SHADOW, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_EYE_OF_BELIAL, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_BLUEBABY] = {
        { id = CollectibleType.COLLECTIBLE_KING_BABY, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { id = CollectibleType.COLLECTIBLE_D6, pos = Vector(111.0, 217.0), scale = 0.6 }, --isaac
        { id = CollectibleType.COLLECTIBLE_FATE, pos = Vector(124.0, 220.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_FORGET_ME_NOW, pos = Vector(105.0, 227.0), scale = 0.6 }, --satan
        { trinket = TrinketType.TRINKET_SOUL, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_BLUE_BABYS_ONLY_FRIEND, pos = Vector(95.0, 236.0), scale = 0.55 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_FATES_REWARD, pos = Vector(95.0, 249.0), scale = 0.55 }, --hush
        { id = CollectibleType.COLLECTIBLE_ETERNAL_D6, pos = Vector(107.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_MONTEZUMAS_REVENGE, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/deadbaby.png", achievement = Achievement.DEAD_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/bluebaby.png", achievement = Achievement.BLUE_COOP_BABY, pos = Vector(131.0, 234.0), scale = 0.5 }, --mega satan
        { trinket = TrinketType.TRINKET_CRACKED_DICE, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { trinket = TrinketType.TRINKET_MECONIUM, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_EVE] = {
        { id = CollectibleType.COLLECTIBLE_DULL_RAZOR, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { trinket = TrinketType.TRINKET_EVES_BIRD_FOOT, pos = Vector(111.0, 215.0), scale = 0.6 }, --isaac
        { id = CollectibleType.COLLECTIBLE_SACRIFICIAL_DAGGER, pos = Vector(124.0, 220.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_RAZOR_BLADE, pos = Vector(105.0, 227.0), scale = 0.6 }, --satan
        { trinket = TrinketType.TRINKET_BLACK_LIPSTICK, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_EVES_MASCARA, pos = Vector(95.0, 233.0), scale = 0.55 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_ATHAME, pos = Vector(95.0, 249.0), scale = 0.55 }, --hush
        { id = CollectibleType.COLLECTIBLE_BIRD_CAGE, pos = Vector(107.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_CRACKED_ORB, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/crowbaby.png", achievement = Achievement.CROW_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/lilbaby.png", achievement = Achievement.LIL_BABY, pos = Vector(131.0, 234.0), scale = 0.5 }, --mega satan
        { trinket = TrinketType.TRINKET_BLACK_FEATHER, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { trinket = TrinketType.TRINKET_CROW_HEART, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_SAMSON] = {
        { trinket = TrinketType.TRINKET_BLOODY_CROWN, pos = Vector(122, 201), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_BLOODY_LUST, pos = Vector(111.0, 215.0), scale = 0.6 }, --isaac
        { trinket = TrinketType.TRINKET_BLOODY_PENNY, pos = Vector(124.0, 216.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_BLOOD_RIGHTS, pos = Vector(105.0, 227.0), scale = 0.6 }, --satan
        { trinket = TrinketType.TRINKET_SAMSONS_LOCK, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_SAMSONS_CHAINS, pos = Vector(95.0, 233.0), scale = 0.55 }, --bossrush
        { trinket = TrinketType.TRINKET_BLIND_RAGE, pos = Vector(95.0, 249.0), scale = 0.55 }, --hush
        { id = CollectibleType.COLLECTIBLE_BLOODY_GUST, pos = Vector(107.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_EMPTY_HEART, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/fightingbaby.png", achievement = Achievement.FIGHTING_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/ragebaby.png", achievement = Achievement.RAGE_BABY, pos = Vector(131.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_LUSTY_BLOOD, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { trinket = TrinketType.TRINKET_STEM_CELL, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_AZAZEL] = {
        { id = CollectibleType.COLLECTIBLE_DARK_PRINCES_CROWN, pos = Vector(122, 202), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_SATANIC_BIBLE, pos = Vector(111.0, 215.0), scale = 0.6 }, --isaac
        { id = CollectibleType.COLLECTIBLE_ABADDON, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { trinket = TrinketType.TRINKET_DAEMONS_TAIL, pos = Vector(105.0, 227.0), scale = 0.5 }, --satan
        { id = CollectibleType.COLLECTIBLE_DEMON_BABY, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_THE_NAIL, pos = Vector(95.0, 233.0), scale = 0.55 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_MAW_OF_THE_VOID, pos = Vector(93.0, 249.0), scale = 0.55 }, --hush
        { trinket = TrinketType.TRINKET_DEVILS_CROWN, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_LIL_ABADDON, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/begottenbaby.png", achievement = Achievement.BEGOTTEN_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/blackbaby.png", achievement = Achievement.BLACK_BABY, pos = Vector(131.0, 234.0), scale = 0.6 }, --mega satan
        { gfx = "gfx/ui/unlocks reminder/icons/babies/lilith.png", achievement = Achievement.LILITH, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { trinket = TrinketType.TRINKET_BAT_WING, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_LAZARUS] = {
        { id = CollectibleType.COLLECTIBLE_COMPOUND_FRACTURE, pos = Vector(122, 202), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_LAZARUS_RAGS, pos = Vector(111.0, 215.0), scale = 0.5 }, --isaac
        { trinket = TrinketType.TRINKET_STORE_CREDIT, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { trinket = TrinketType.TRINKET_BROKEN_ANKH, pos = Vector(105.0, 227.0), scale = 0.5 }, --satan
        { id = CollectibleType.COLLECTIBLE_BLUE_BOX, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_MISSING_NO, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_EMPTY_VESSEL, pos = Vector(91.0, 249.0), scale = 0.5 }, --hush
        { id = CollectibleType.COLLECTIBLE_TINYTOMA, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_ASTRAL_PROJECTION, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/bethany.png", achievement = Achievement.BETHANY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/longbaby.png", achievement = Achievement.LONG_BABY, pos = Vector(131.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_KEY_BUM, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_PLAN_C, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_EDEN] = {
        { id = CollectibleType.COLLECTIBLE_EDENS_SOUL, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_BLANK_CARD, pos = Vector(111.0, 215.0), scale = 0.5 }, --isaac
        { trinket = TrinketType.TRINKET_MYSTERIOUS_PAPER, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_BOOK_OF_SECRETS, pos = Vector(106.0, 227.0), scale = 0.5 }, --satan
        { id = CollectibleType.COLLECTIBLE_MYSTERY_SACK, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_UNDEFINED, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_EDENS_BLESSING, pos = Vector(91.0, 249.0), scale = 0.5 }, --hush
        { trinket = TrinketType.TRINKET_M, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_EVERYTHING_JAR, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/glitchbaby.png", achievement = Achievement.GLITCH_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/yellowbaby.png", achievement = Achievement.YELLOW_BABY, pos = Vector(131.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_GB_BUG, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_METRONOME, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_THELOST] = {
        { gfx = "gfx/ui/unlocks reminder/icons/cards/holycard.png", achievement = Achievement.HOLY_CARD, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_ISAACS_HEART, pos = Vector(111.0, 215.0), scale = 0.5 }, --isaac
        { id = CollectibleType.COLLECTIBLE_BODY, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_MIND, pos = Vector(106.0, 227.0), scale = 0.5 }, --satan
        { id = CollectibleType.COLLECTIBLE_SOUL, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_D100, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_SWORN_PROTECTOR, pos = Vector(92.0, 247.0), scale = 0.6 }, --hush
        { id = CollectibleType.COLLECTIBLE_LOST_SOUL, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_HUNGRY_SOUL, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/0baby.png", achievement = Achievement.ZERO_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/whitebaby.png", achievement = Achievement.WHITE_BABY, pos = Vector(131.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_ZODIAC, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_DADS_LOST_COIN, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/other/fullcompletepaper.png", size = 128, achievement = Achievement.GODHEAD, pos = Vector(148.0, 237.0), scale = 0.3 }, --all
        { id = CollectibleType.COLLECTIBLE_GODHEAD, pos = Vector(148.0, 237.0), scale = 0.5, rot = -10 }, --all
    },
    [PlayerType.PLAYER_LILITH] = {
        { id = CollectibleType.COLLECTIBLE_EUTHANASIA, pos = Vector(122, 201), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_RUNE_BAG, pos = Vector(113.0, 215.0), scale = 0.5 }, --isaac
        { id = CollectibleType.COLLECTIBLE_CAMBION_CONCEPTION, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_SERPENTS_KISS, pos = Vector(104.0, 227.0), scale = 0.55 }, --satan
        { id = CollectibleType.COLLECTIBLE_SUCCUBUS, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_IMMACULATE_CONCEPTION, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_INCUBUS, pos = Vector(92.0, 247.0), scale = 0.6 }, --hush
        { id = CollectibleType.COLLECTIBLE_BLOOD_PUPPY, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_C_SECTION, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/goatbaby.png", achievement = Achievement.GOAT_HEAD_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/bigbaby.png", achievement = Achievement.BIG_BABY, pos = Vector(132.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_BOX_OF_FRIENDS, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_DUALITY, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_KEEPER] = {
        { id = CollectibleType.COLLECTIBLE_CROOKED_PENNY, pos = Vector(122, 201), scale = 0.7 }, --delirium
        { gfx = "gfx/ui/unlocks reminder/icons/other/woodennickel_keeper.png", achievement = Achievement.KEEPER_HOLDS_WOODEN_NICKEL, pos = Vector(112.0, 215.0), scale = 0.5 }, --isaac
        { id = CollectibleType.COLLECTIBLE_DEEP_POCKETS, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { gfx = "gfx/ui/unlocks reminder/icons/other/storekey_keeper.png", achievement = Achievement.KEEPER_HOLDS_STORE_KEY, pos = Vector(104.0, 227.0), scale = 0.55 }, --satan
        { trinket = TrinketType.TRINKET_KARMA, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { gfx = "gfx/ui/unlocks reminder/icons/other/stickynickel.png", achievement = Achievement.STICKY_NICKELS, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { gfx = "gfx/ui/unlocks reminder/icons/other/3hp_keeper.png", achievement = Achievement.KEEPER_HOLDS_A_PENNY, pos = Vector(92.0, 247.0), scale = 0.5 }, --hush
        { id = CollectibleType.COLLECTIBLE_KEEPERS_SACK, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_KEEPERS_BOX, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/supergreedbaby.png", achievement = Achievement.SUPER_GREED_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/noosebaby.png", achievement = Achievement.NOOSE_BABY, pos = Vector(132.0, 234.0), scale = 0.6 }, --mega satan
        { trinket = TrinketType.TRINKET_RIB_OF_GREED, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_EYE_OF_GREED, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_APOLLYON] = {
        { id = CollectibleType.COLLECTIBLE_VOID, pos = Vector(122, 201), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_LOCUST_OF_WRATH, pos = Vector(116.0, 215.0), scale = 0.5 }, --isaac
        { trinket = TrinketType.TRINKET_LOCUST_OF_FAMINE, pos = Vector(127.0, 218.0), scale = 0.5 }, --blue baby
        { trinket = TrinketType.TRINKET_LOCUST_OF_PESTILENCE, pos = Vector(105.0, 226.0), scale = 0.55 }, --satan
        { trinket = TrinketType.TRINKET_LOCUST_OF_DEATH, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { trinket = TrinketType.TRINKET_LOCUST_OF_CONQUEST, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_HUSHY, pos = Vector(92.0, 247.0), scale = 0.6 }, --hush
        { id = CollectibleType.COLLECTIBLE_LIL_PORTAL, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_WORM_FRIEND, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { id = CollectibleType.COLLECTIBLE_SMELTER, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/mortbaby.png", achievement = Achievement.MORT_BABY, pos = Vector(132.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_BROWN_NUGGET, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { gfx = "gfx/ui/unlocks reminder/icons/cards/blackrune.png", achievement = Achievement.BLACK_RUNE, pos = Vector(143.0, 218.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_THEFORGOTTEN] = {
        { id = CollectibleType.COLLECTIBLE_BOOK_OF_THE_DEAD, pos = Vector(122, 201), scale = 0.7 }, --delirium
        { id = CollectibleType.COLLECTIBLE_SLIPPED_RIB, pos = Vector(113.0, 215.0), scale = 0.5 }, --isaac
        { id = CollectibleType.COLLECTIBLE_JAW_BONE, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_POINTY_RIB, pos = Vector(104.0, 227.0), scale = 0.55 }, --satan
        { id = CollectibleType.COLLECTIBLE_BRITTLE_BONES, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_DIVORCE_PAPERS, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_HALLOWED_GROUND, pos = Vector(92.0, 246.0), scale = 0.6 }, --hush
        { id = CollectibleType.COLLECTIBLE_BONE_SPURS, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_SPIRIT_SHACKLES, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { id = CollectibleType.COLLECTIBLE_MARROW, pos = Vector(99.0, 209.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/boundbaby.png", achievement = Achievement.BOUND_BABY, pos = Vector(132.0, 234.0), scale = 0.6 }, --mega satan
        { trinket = TrinketType.TRINKET_FINGER_BONE, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_DADS_RING, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_BETHANY] = {
        { id = CollectibleType.COLLECTIBLE_STAR_OF_BETHLEHEM, pos = Vector(122, 203), scale = 0.5 }, --delirium
        { id = CollectibleType.COLLECTIBLE_BOOK_OF_VIRTUES, pos = Vector(113.0, 215.0), scale = 0.5 }, --isaac
        { trinket = TrinketType.TRINKET_BLESSED_PENNY, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_URN_OF_SOULS, pos = Vector(104.0, 227.0), scale = 0.55 }, --satan
        { id = CollectibleType.COLLECTIBLE_ALABASTER_BOX, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { trinket = TrinketType.TRINKET_BETHS_FAITH, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_DIVINE_INTERVENTION, pos = Vector(92.0, 247.0), scale = 0.6 }, --hush
        { id = CollectibleType.COLLECTIBLE_REVELATION, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_JAR_OF_WISPS, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/wispbaby.png", achievement = Achievement.WISP_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/glowingbaby.png", achievement = Achievement.GLOWING_BABY, pos = Vector(132.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_SOUL_LOCKET, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_VADE_RETRO, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    [PlayerType.PLAYER_JACOB] = {
        { id = CollectibleType.COLLECTIBLE_SUPLEX, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { id = CollectibleType.COLLECTIBLE_STAIRWAY, pos = Vector(113.0, 215.0), scale = 0.5 }, --isaac
        { id = CollectibleType.COLLECTIBLE_BIRTHRIGHT, pos = Vector(124.0, 218.0), scale = 0.5 }, --blue baby
        { id = CollectibleType.COLLECTIBLE_RED_STEW, pos = Vector(104.0, 227.0), scale = 0.55 }, --satan
        { id = CollectibleType.COLLECTIBLE_DAMOCLES, pos = Vector(118.0, 232.0), scale = 0.5 }, --lamb
        { id = CollectibleType.COLLECTIBLE_ROCK_BOTTOM, pos = Vector(94.0, 234.0), scale = 0.5 }, --bossrush
        { id = CollectibleType.COLLECTIBLE_VANISHING_TWIN, pos = Vector(92.0, 247.0), scale = 0.6 }, --hush
        { id = CollectibleType.COLLECTIBLE_MAGIC_SKIN, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_FRIEND_FINDER, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/babies/doublebaby.png", achievement = Achievement.DOUBLE_BABY, pos = Vector(99.0, 211.0), scale = 0.55 }, --moms heart
        { gfx = "gfx/ui/unlocks reminder/icons/babies/illusionbaby.png", achievement = Achievement.ILLUSION_BABY, pos = Vector(132.0, 234.0), scale = 0.6 }, --mega satan
        { id = CollectibleType.COLLECTIBLE_INNER_CHILD, pos = Vector(136.0, 211.0), scale = 0.5 }, --greed
        { id = CollectibleType.COLLECTIBLE_GENESIS, pos = Vector(140.0, 220.0), scale = 0.5 }, --greedier
    },
    --tainteds
    [PlayerType.PLAYER_ISAAC_B] = {
        { id = CollectibleType.COLLECTIBLE_SPINDOWN_DICE, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { trinket = TrinketType.TRINKET_MOMS_LOCK, pos = Vector(117, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/starsr.png", achievement = Achievement.REVERSED_STARS, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofisaac.png", achievement = Achievement.SOUL_OF_ISAAC, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_DICE_BAG, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_GLITCHED_CROWN, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/megachest.png", achievement = Achievement.MEGA_CHEST, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_MAGDALENE_B] = {
        { id = CollectibleType.COLLECTIBLE_HYPERCOAGULATION, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { trinket = TrinketType.TRINKET_HOLY_CROWN, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/loversr.png", achievement = Achievement.REVERSED_LOVERS, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofmaggy.png", achievement = Achievement.SOUL_OF_MAGDALENE, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_MOTHERS_KISS, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_JELLY_BELLY, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/cards/queenofhearts.png", achievement = Achievement.QUEEN_OF_HEARTS, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_CAIN_B] = {
        { id = CollectibleType.COLLECTIBLE_BAG_OF_CRAFTING, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_GILDED_KEY, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/wofr.png", achievement = Achievement.REVERSED_WHEEL_OF_FORTUNE, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofcain.png", achievement = Achievement.SOUL_OF_CAIN, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_LUCKY_SACK, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { trinket = TrinketType.TRINKET_BLUE_KEY, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/goldenpill.png", achievement = Achievement.GOLDEN_PILLS, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_JUDAS_B] = {
        { id = CollectibleType.COLLECTIBLE_DARK_ARTS, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_YOUR_SOUL, pos = Vector(114, 220), scale = 0.65 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/magicianr.png", achievement = Achievement.REVERSED_MAGICIAN, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofjudas.png", achievement = Achievement.SOUL_OF_JUDAS, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_NUMBER_MAGNET, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_SANGUINE_BOND, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/blacksack.png", achievement = Achievement.BLACK_SACK, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_BLUEBABY_B] = {
        { id = CollectibleType.COLLECTIBLE_IBS, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_DINGLE_BERRY, pos = Vector(114, 218), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/emperorr.png", achievement = Achievement.REVERSED_EMPEROR, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofbb.png", achievement = Achievement.SOUL_OF_BLUE_BABY, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_RING_CAP, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_SWARM, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/charmingpoop.png", achievement = Achievement.CHARMING_POOP, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_EVE_B] = {
        { id = CollectibleType.COLLECTIBLE_SUMPTORIUM, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_STRANGE_KEY, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/empressr.png", achievement = Achievement.REVERSED_EMPRESS, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofeve.png", achievement = Achievement.SOUL_OF_EVE, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_LIL_CLOT, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_HEARTBREAK, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/horsepill.png", achievement = Achievement.HORSE_PILLS, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_SAMSON_B] = {
        { id = CollectibleType.COLLECTIBLE_BERSERK, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { trinket = TrinketType.TRINKET_TEMPORARY_TATTOO, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/strengthr.png", achievement = Achievement.REVERSED_STRENGTH, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofsamson.png", achievement = Achievement.SOUL_OF_SAMSON, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_SWALLOWED_M80, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_LARYNX, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/cranegame.png", size = 64, achievement = Achievement.CRANE_GAME, pos = Vector(135.0, 234.0), scale = 0.4 }, --mega satan
    },
    [PlayerType.PLAYER_AZAZEL_B] = {
        { id = CollectibleType.COLLECTIBLE_HEMOPTYSIS, pos = Vector(122, 204), scale = 0.65 }, --delirium
        { trinket = TrinketType.TRINKET_WICKED_CROWN, pos = Vector(114, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/devilr.png", achievement = Achievement.REVERSED_DEVIL, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofazazel.png", achievement = Achievement.SOUL_OF_AZAZEL, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_AZAZELS_STUMP, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_AZAZELS_RAGE, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/hellgame.png", size = 64, achievement = Achievement.HELL_GAME, pos = Vector(133.0, 234.0), scale = 0.4 }, --mega satan
    },
    [PlayerType.PLAYER_LAZARUS_B] = {
        { id = CollectibleType.COLLECTIBLE_FLIP, pos = Vector(122, 204), scale = 0.65 }, --delirium
        { trinket = TrinketType.TRINKET_TORN_POCKET, pos = Vector(113, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/judgementr.png", achievement = Achievement.REVERSED_JUDGEMENT, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/souloflaz.png", achievement = Achievement.SOUL_OF_LAZARUS, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_TORN_CARD, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_SALVATION, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/woodenchest.png", achievement = Achievement.WOODEN_CHEST, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_EDEN_B] = {
        { gfx = "gfx/ui/unlocks reminder/icons/other/corrupteddata.png", achievement = Achievement.CORRUPTED_DATA, pos = Vector(122, 204), scale = 0.6 }, --delirium
        { trinket = TrinketType.TRINKET_NUH_UH, pos = Vector(113, 219), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/worldr.png", achievement = Achievement.REVERSED_WORLD, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofeden.png", achievement = Achievement.SOUL_OF_EDEN, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_MODELING_CLAY, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_TMTRAINER, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/cards/wildcard.png", achievement = Achievement.WILD_CARD, pos = Vector(135.0, 234.0), scale = 1 }, --mega satan
    },
    [PlayerType.PLAYER_THELOST_B] = {
        { id = CollectibleType.COLLECTIBLE_GHOST_BOMBS, pos = Vector(122, 202), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_KIDS_DRAWING, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/foolr.png", achievement = Achievement.REVERSED_FOOL, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/souloflost.png", achievement = Achievement.SOUL_OF_LOST, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_CRYSTAL_KEY, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_SACRED_ORB, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/hauntedchest.png", achievement = Achievement.HAUNTED_CHEST, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_LILITH_B] = {
        { id = CollectibleType.COLLECTIBLE_GELLO, pos = Vector(122, 204), scale = 0.65 }, --delirium
        { trinket = TrinketType.TRINKET_THE_TWINS, pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/highpriestessr.png", achievement = Achievement.REVERSED_HIGH_PRIESTESS, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/souloflilith.png", achievement = Achievement.SOUL_OF_LILITH, pos = Vector(93.0, 240.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_ADOPTION_PAPERS, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_TWISTED_PAIR, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/foolsgold.png", achievement = Achievement.FOOLS_GOLD, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_KEEPER_B] = {
        { id = CollectibleType.COLLECTIBLE_KEEPERS_KIN, pos = Vector(121, 200), scale = 0.6 }, --delirium
        { trinket = TrinketType.TRINKET_KEEPERS_BARGAIN, pos = Vector(112, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/hangedr.png", achievement = Achievement.REVERSED_HANGED_MAN, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofkeeper.png", achievement = Achievement.SOUL_OF_KEEPER, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_CURSED_PENNY, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_STRAW_MAN, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/goldencoin.png", achievement = Achievement.GOLDEN_PENNY, pos = Vector(133.0, 234.0), scale = 0.75 }, --mega satan
    },
    [PlayerType.PLAYER_APOLLYON_B] = {
        { id = CollectibleType.COLLECTIBLE_ABYSS, pos = Vector(122, 204), scale = 0.65 }, --delirium
        { trinket = TrinketType.TRINKET_CRICKET_LEG, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/towerr.png", achievement = Achievement.REVERSED_TOWER, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofapollyon.png", achievement = Achievement.SOUL_OF_APOLLYON, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_APOLLYONS_BEST_FRIEND, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_ECHO_CHAMBER, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/rottenbeggar.png", achievement = Achievement.ROTTEN_BEGGAR, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
    [PlayerType.PLAYER_THEFORGOTTEN_B] = {
        { id = CollectibleType.COLLECTIBLE_DECAP_ATTACK, pos = Vector(122, 204), scale = 0.65 }, --delirium
        { trinket = TrinketType.TRINKET_POLISHED_BONE, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/deathr.png", achievement = Achievement.REVERSED_DEATH, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofforgor.png", achievement = Achievement.SOUL_OF_FORGOTTEN, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_HOLLOW_HEART, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_ISAACS_TOMB, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/goldenbattery.png", achievement = Achievement.GOLDEN_BATTERY, pos = Vector(133.0, 234.0), scale = 0.75 }, --mega satan
    },
    [PlayerType.PLAYER_BETHANY_B] = {
        { id = CollectibleType.COLLECTIBLE_LEMEGETON, pos = Vector(122, 204), scale = 0.7 }, --delirium
        { trinket = TrinketType.TRINKET_EXPANSION_PACK, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/hierophantr.png", achievement = Achievement.REVERSED_HIEROPHANT, pos = Vector(137, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofbeth.png", achievement = Achievement.SOUL_OF_BETHANY, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_BETHS_ESSENCE, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_VENGEFUL_SPIRIT, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/confessional.png", size = 64, achievement = Achievement.CONFESSIONAL, pos = Vector(133.0, 233.0), scale = 0.35 }, --mega satan
    },
    [PlayerType.PLAYER_JACOB_B] = {
        { id = CollectibleType.COLLECTIBLE_ANIMA_SOLA, pos = Vector(122, 204), scale = 0.65 }, --delirium
        { trinket = TrinketType.TRINKET_RC_REMOTE, pos = Vector(115, 220), scale = 0.7 }, --isaac,bb,satan,lamb
        { gfx = "gfx/ui/unlocks reminder/icons/cards/sunr.png", achievement = Achievement.REVERSED_SUN_AND_MOON, pos = Vector(142, 213), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/moonr.png", achievement = Achievement.REVERSED_SUN_AND_MOON, pos = Vector(134, 211), scale = 0.7 }, --greedier
        { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofjande.png", achievement = Achievement.SOUL_OF_JACOB, pos = Vector(93.0, 242.0), scale = 0.6 }, --bossrush,hush
        { trinket = TrinketType.TRINKET_FOUND_SOUL, pos = Vector(106.0, 246.0), scale = 0.55 }, --mother
        { id = CollectibleType.COLLECTIBLE_ESAU_JR, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
        { gfx = "gfx/ui/unlocks reminder/icons/other/goldentrinket.png", achievement = Achievement.GOLDEN_TRINKET, pos = Vector(133.0, 234.0), scale = 0.6 }, --mega satan
    },
}
return Data