return function(ModSupport, shared)
    local CHARS = {
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_ISAAC_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_SPINDOWN_DICE, pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Rubik's Cube", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Red Bomber", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Ordinary Life", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_MOMS_LOCK, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/reverse_card.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofisaac.png", achievement = Achievement.SOUL_OF_ISAAC, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_DICE_BAG, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_GLITCHED_CROWN, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Basement Key",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/megachest.png", achievement = Achievement.MEGA_CHEST, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/spindown_shard.png",   pos = Vector(134, 209), scale = 0.6}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/starsr.png", achievement = Achievement.REVERSED_STARS, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/broken_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_MAGDALENE_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_HYPERCOAGULATION, pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Cookie Cutter", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Blood Vessel", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Cherry Friends", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_HOLY_CROWN, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/queen_of_diamonds.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofmaggy.png", achievement = Achievement.SOUL_OF_MAGDALENE, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_MOTHERS_KISS, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_JELLY_BELLY, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Key to the Heart",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/cards/queenofhearts.png", achievement = Achievement.QUEEN_OF_HEARTS, pos = Vector(133.0, 234.0), scale = 0.8 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/needle_and_thread.png", size = 64, mark = CompletionType.ULTRA_GREED, pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/loversr.png", achievement = Achievement.REVERSED_LOVERS, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/dauntless_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_CAIN_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_BAG_OF_CRAFTING,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { trinket = "Trick Penny", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { trinket = "Sleight of Hand", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "The Mark of Cain", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_GILDED_KEY, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/laughing_boy.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofcain.png", achievement = Achievement.SOUL_OF_CAIN, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_LUCKY_SACK, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { trinket = TrinketType.TRINKET_BLUE_KEY, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { item = "Red Map",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/goldenpill.png", achievement = Achievement.GOLDEN_PILLS, pos = Vector(133.0, 234.0), scale = 0.65 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/bag_tissue.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/wofr.png", achievement = Achievement.REVERSED_WHEEL_OF_FORTUNE, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/hoarder_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_JUDAS_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_DARK_ARTS,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Black Doll", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { trinket = "Judas' Kiss", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Ceremonial Blade", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_YOUR_SOUL, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/jack_of_hearts.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofjudas.png", achievement = Achievement.SOUL_OF_JUDAS, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_NUMBER_MAGNET, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_SANGUINE_BOND, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Key Knife",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/blacksack.png", achievement = Achievement.BLACK_SACK, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/sacrificial_blood.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/magicianr.png", achievement = Achievement.REVERSED_MAGICIAN, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/deceiver_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_BLUEBABY_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_IBS,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Bag-o-Trash", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Hand-Me-Downs", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Bless of the Dead", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_DINGLE_BERRY, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/flypaper.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofbb.png", achievement = Achievement.SOUL_OF_BLUE_BABY, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_RING_CAP, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_SWARM, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Night Soil",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/charmingpoop.png", achievement = Achievement.CHARMING_POOP, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/laxative.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(133, 212), scale = 0.3}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/emperorr.png", achievement = Achievement.REVERSED_EMPEROR, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/soiled_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_EVE_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_SUMPTORIUM,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Tower of Babel", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Ultra Flesh Kid!", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "A Bird of Hope", mark = CompletionType.SATAN,  pos = Vector(106, 228), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_STRANGE_KEY, pos = Vector(120, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/queen_of_spades.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofeve.png", achievement = Achievement.SOUL_OF_EVE, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_LIL_CLOT, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_HEARTBREAK, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Adam's Rib",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/horsepill.png", achievement = Achievement.HORSE_PILLS, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/estrogen_up.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(133, 210), scale = 0.3}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/empressr.png", achievement = Achievement.REVERSED_EMPRESS, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/curdled_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_SAMSON_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_BERSERK,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Gusty Blood", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Book of Judges", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Temper Tantrum", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_TEMPORARY_TATTOO, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/jack_of_clubs.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofsamson.png", achievement = Achievement.SOUL_OF_SAMSON, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_SWALLOWED_M80, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_LARYNX, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Magic Sword",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/cranegame.png", size = 64, achievement = Achievement.CRANE_GAME, pos = Vector(133.0, 234.0), scale = 0.35 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/phantom_pains.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(135, 208), scale = 0.3}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/strengthr.png", achievement = Achievement.REVERSED_STRENGTH, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/savage_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_AZAZEL_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_HEMOPTYSIS,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "A Scalpel", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Book of Leviathan", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "The Cross of Chaos", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_WICKED_CROWN, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/jokerr.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofazazel.png", achievement = Achievement.SOUL_OF_AZAZEL, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_AZAZELS_STUMP, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_AZAZELS_RAGE, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Angel's Crown",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/hellgame.png", size = 64, achievement = Achievement.HELL_GAME, pos = Vector(133.0, 234.0), scale = 0.3 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/azazelcards.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/devilr.png", achievement = Achievement.REVERSED_DEVIL, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/benighted_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_LAZARUS_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_FLIP,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "A Cat In the Box", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Nerve Pinch", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "DNA Redactor", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_TORN_POCKET, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/jack_of_spades.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/souloflaz.png", achievement = Achievement.SOUL_OF_LAZARUS, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_TORN_CARD, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_SALVATION, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Torn Page",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/woodenchest.png", achievement = Achievement.WOODEN_CHEST, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/yum_yuck.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(133, 207), scale = 0.3}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/judgementr.png", achievement = Achievement.REVERSED_JUDGEMENT, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/enigma_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_EDEN_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { gfx = "gfx/ui/unlocks reminder/icons/other/corrupteddata.png", achievement = Achievement.CORRUPTED_DATA,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Magic Pen", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Magic Marker", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "The Book of Genesis", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_NUH_UH, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/valentines_day_card.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofeden.png", achievement = Achievement.SOUL_OF_EDEN, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_MODELING_CLAY, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_TMTRAINER, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Eden's Lock",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/cards/wildcard.png", achievement = Achievement.WILD_CARD, pos = Vector(132.0, 234.0), scale = 0.75 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/mirrored_landscape.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/worldr.png", achievement = Achievement.REVERSED_WORLD, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/capricious_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_THELOST_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_GHOST_BOMBS,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Soul Bond", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Angel's Wings", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Cherubim", mark = CompletionType.SATAN,  pos = Vector(105, 227), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_KIDS_DRAWING, pos = Vector(120, 230), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/cursed_card.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/souloflost.png", achievement = Achievement.SOUL_OF_LOST, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_CRYSTAL_KEY, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_SACRED_ORB, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "A Piece of Chalk",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 207), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/hauntedchest.png", achievement = Achievement.HAUNTED_CHEST, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/spiritual_reserves.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/foolr.png", achievement = Achievement.REVERSED_FOOL, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/baleful_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_LILITH_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_GELLO,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Mother's Love", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Friendly Sack", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Rejection", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_THE_TWINS, pos = Vector(118, 230), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/queen_of_clubs.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/souloflilith.png", achievement = Achievement.SOUL_OF_LILITH, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_ADOPTION_PAPERS, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_TWISTED_PAIR, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Baby Shoes",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/foolsgold.png", achievement = Achievement.FOOLS_GOLD, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/moms_id.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/highpriestessr.png", achievement = Achievement.REVERSED_HIGH_PRIESTESS, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/harlot_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_KEEPER_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_KEEPERS_KIN,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Auction Gavel", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Keeper's Penny", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "2+1", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_KEEPERS_BARGAIN, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/king_of_diamonds.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofkeeper.png", achievement = Achievement.SOUL_OF_KEEPER, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_CURSED_PENNY, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_STRAW_MAN, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Greed's Heart",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/goldencoin.png", achievement = Achievement.GOLDEN_PENNY, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/loaded_dice.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/hangedr.png", achievement = Achievement.REVERSED_HANGED_MAN, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/miser_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_APOLLYON_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_ABYSS,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Bottomless Bag", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Vault of Havoc", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Sinner's Heart", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_CRICKET_LEG, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/king_of_spades.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofapollyon.png", achievement = Achievement.SOUL_OF_APOLLYON, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_APOLLYONS_BEST_FRIEND, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_ECHO_CHAMBER, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Shattered Stone",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/rottenbeggar.png", achievement = Achievement.ROTTEN_BEGGAR, pos = Vector(130.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/red_rune.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/towerr.png", achievement = Achievement.REVERSED_TOWER, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/empty_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_THEFORGOTTEN_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_DECAP_ATTACK,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Pure Soul", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Handicapped Placard", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Enraged Soul", mark = CompletionType.SATAN,  pos = Vector(106, 227), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_POLISHED_BONE, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/king_of_clubs.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofforgor.png", achievement = Achievement.SOUL_OF_FORGOTTEN, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_HOLLOW_HEART, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_ISAACS_TOMB, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Bone Meal",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/goldenbattery.png", achievement = Achievement.GOLDEN_BATTERY, pos = Vector(133.0, 234.0), scale = 0.7 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/funeral_services.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/deathr.png", achievement = Achievement.REVERSED_DEATH, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/fettered_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_BETHANY_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_LEMEGETON,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Quasar", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Stargazer's Hat", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Ceiling with the Stars", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_EXPANSION_PACK, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/library_card.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofbeth.png", achievement = Achievement.SOUL_OF_BETHANY, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_BETHS_ESSENCE, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_VENGEFUL_SPIRIT, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { trinket = "Empty Page",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/confessional.png", size = 64, achievement = Achievement.CONFESSIONAL, pos = Vector(133.0, 234.0), scale = 0.3 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/quazar_shard.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/hierophantr.png", achievement = Achievement.REVERSED_HIEROPHANT, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/zealot_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
        {
            mod = "RepPlus",
            playerType = PlayerType.PLAYER_JACOB_B,
            append = false,
            hideVanillaMarks = true,
            entries = {
                { id = CollectibleType.COLLECTIBLE_ANIMA_SOLA,  pos = Vector(122, 204), scale = 0.6 },--delirium
                { item = "Red King", mark = CompletionType.ISAAC,  pos = Vector(111, 214), scale = 0.6 }, --isaac
                { item = "Tank Boys", mark = CompletionType.BLUE_BABY,  pos = Vector(123, 219), scale = 0.6 },--blue baby
                { item = "Cheese Grater", mark = CompletionType.SATAN,  pos = Vector(104, 225), scale = 0.6 },--satan
                { trinket = TrinketType.TRINKET_RC_REMOTE, pos = Vector(118, 229), scale = 0.6 }, --lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/business_card.png", mark = CompletionType.BOSS_RUSH,  pos = Vector(94, 234), scale = 0.6 },--bossrush
                { gfx = "gfx/ui/unlocks reminder/icons/cards/soulofjande.png", achievement = Achievement.SOUL_OF_JACOB, pos = Vector(94.0, 246.0), scale = 0.6 },--hush
                { trinket = TrinketType.TRINKET_FOUND_SOUL, pos = Vector(106.0, 246.0), scale = 0.6 }, --mother
                { id = CollectibleType.COLLECTIBLE_ESAU_JR, pos = Vector(120.0, 250.0), scale = 0.6 }, --beast
                { item = "Sibling Rivalry",  mark = CompletionType.MOMS_HEART, pos = Vector(100, 210), scale = 0.6 },--moms heart
                { gfx = "gfx/ui/unlocks reminder/icons/other/goldentrinket.png", achievement = Achievement.GOLDEN_TRINKET, pos = Vector(133.0, 234.0), scale = 0.5 },
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/antimaterial_card.png", size = 64, mark = CompletionType.ULTRA_GREED,  pos = Vector(134, 209), scale = 0.2}, --greed
                { gfx = "gfx/ui/unlocks reminder/icons/cards/sunr.png", achievement = Achievement.REVERSED_SUN_AND_MOON, pos = Vector(145, 222), scale = 0.7 }, --greedier
                { gfx = "gfx/ui/unlocks reminder/icons/cards/moonr.png", achievement = Achievement.REVERSED_SUN_AND_MOON, pos = Vector(139, 222), scale = 0.7 }, --greedier

                shared.GENERIC_FULL,
                { gfx = "gfx/ui/unlocks reminder/icons/mods/repplus/deserter_baby.png", mark = "all", pos = Vector(148.0, 237.0), scale = 0.5 },--all

                shared.GENERIC_MARKS
                },
        },
    }

    for _, pack in ipairs(CHARS) do
        ModSupport.addPack(pack)
    end
end