return function(ModSupport, shared)
    local ZWSP = "\226\128\139"
    local CHARS = {
        -- default char template
        {
            mod = "Epiphany",
            character = ZWSP .. "Isaac",
            tainted = false,
            entries = {
                { item = "D5", achievement = "D5", pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Mother's Shadow", achievement = "MOTHERS_SHADOW", pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/!_card.png", size = 32, achievement = "!CARD",   pos = Vector(145, 215), scale = 0.8 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofisaac.png", size = 64, achievement = "ESSENCE_OF_ISAAC",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "Dad's Wallet", achievement = "DADS_WALLET",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "First Page", achievement = "FIRST_PAGE",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/dicemachine.png", achievement = "DICE_MACHINE", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Blighted Dice", achievement = "BLIGHTED_DICE", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        {
            mod = "Epiphany",
            character = ZWSP .. "Magdalene",
            tainted = false,
            entries = {
                { item = "Weird Heart", achievement = "WEIRD_HEART",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "True Love", achievement = "TRUE_LOVE", pos = Vector(114, 220), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/queen_of_hearts.png", size = 32, achievement = "HOUSE_QUEEN_OF_HEARTS",   pos = Vector(145, 215), scale = 0.8 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofmaggy.png", size = 64, achievement = "ESSENCE_OF_MAGDALENE",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "Mom's Grief", achievement = "MOMS_GRIEF",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Warm Coat", achievement = "WARM_COAT",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/converterbeggar.png", achievement = "CONVERTER_BEGGAR", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Cardiac Arrest", achievement = "CARDIAC_ARREST", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        {
            mod = "Epiphany",
            character = ZWSP .. "Cain",
            tainted = false,
            entries = {
                { item = "Dimensional Key", achievement = "DIMENSIONAL_KEY",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Final Wishes", achievement = "FINAL_WISHES", pos = Vector(116, 218), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/go_to_jail_card.png", size = 32, achievement = "GO_TO_JAIL",   pos = Vector(145, 215), scale = 0.8 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofcain.png", size = 64, achievement = "ESSENCE_OF_CAIN",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "Black Powder Key", achievement = "BLACK_POWDER_KEY",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Surprise Box", achievement = "SURPRISE_BOX",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/multitool.png", achievement = "MULTITOOL", size = 32,  pos = Vector(140.0, 232.0), scale = 1 },--mega satan

                shared.GENERIC_FULL,
                { item = "Throwing Bag", achievement = "THROWING_BAG", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        {
            mod = "Epiphany",
            character = ZWSP .. "Judas",
            tainted = false,
            entries = {
                { item = "Old Knife", achievement = "OLD_KNIFE",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Broken Halo", achievement = "BROKEN_HALO", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/2ofsuits.png", size = 64, achievement = "HOUSE_2_OF_SUITS",   pos = Vector(142, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofjudas.png", size = 64, achievement = "ESSENCE_OF_JUDAS",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "Hell's Eye", achievement = "HELLS_EYE",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Kin's Curse", achievement = "KINS_CURSE",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/twistedrock.png", achievement = "TWISTED_ROCK", size = 32,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Descent", achievement = "DESCENT", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        {
            mod = "Epiphany",
            character = ZWSP .. "???",
            tainted = false,
            entries = {
                { item = "Cardboard Cutout", achievement = "CARDBOARD_CUTOUT",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Rotten Core", achievement = "ROTTEN_CORE",  pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/reverse_cardagainsthumanity.png", size = 32, achievement = "CARD_AGAINST_HUMANITY",   pos = Vector(145, 215), scale = 0.8 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofbb.png", size = 64, achievement = "ESSENCE_OF_BLUEBABY",   pos = Vector(93.0, 237.0), scale = 0.2 },--bossrush,hush
                { trinket = "IED", achievement = "IED",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Anal Fissure", achievement = "ANAL_FISSURE",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/soiledkeepers.png", achievement = "SOILED_KEEPER", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Mix", achievement = "MIX", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Eve",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
        {
            mod = "Epiphany",
            character = ZWSP .. "Samson",
            tainted = false,
            entries = {
                { item = "Crimson Bandana", achievement = "CRIMSON_BANDANA",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Savage Chains", achievement = "SAVAGE_CHAINS", pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/reverse_inverse_card.png", size = 64, achievement = "REVERSE_CARDS",   pos = Vector(139, 211), scale = 0.35 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofsamson.png", size = 64, achievement = "ESSENCE_OF_SAMSON",   pos = Vector(93.0, 237.0), scale = 0.2 },--bossrush,hush
                { trinket = "New Ropes", achievement = "NEW_ROPES",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Broken Pillar", achievement = "BROKEN_PILLAR",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/pain-o-matic.png", achievement = "PAIN_O_MATIC", size = 64,  pos = Vector(136.0, 235.0), scale = 0.4 },--mega satan

                shared.GENERIC_FULL,
                { item = "Killer Instinct", achievement = "KILLER_INSTINCT", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Azazel",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Lazarus",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
        {
            mod = "Epiphany",
            character = ZWSP .. "Eden",
            tainted = false,
            entries = {
                { item = "Zip Bombs", achievement = "ZIP_BOMBS",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Segmentation Fault", achievement = "SEGMENTATION_FAULT", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/one_card.png", size = 64, achievement = "ONE_CARDS",   pos = Vector(139, 211), scale = 0.35 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofeden.png", size = 64, achievement = "ESSENCE_OF_EDEN",   pos = Vector(93.0, 237.0), scale = 0.25 },--bossrush,hush
                { trinket = "Paper Airplane", achievement = "PAPER_AIRPLANE",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Printer", achievement = "PRINTER",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/glitch_slot.png", achievement = "GLITCHED_MACHINE", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Debug", achievement = "DEBUG", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        {
            mod = "Epiphany",
            character = ZWSP .. "Lost",
            tainted = false,
            entries = {
                { item = "Bottled Spirits", achievement = "BOTTLED_SPIRITS",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Linen Shroud", achievement = "LINEN_SHROUD", pos = Vector(114, 218), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/offering_card.png", size = 64, achievement = "OFFERING_CARD",   pos = Vector(138, 212), scale = 0.3 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceoflost.png", size = 64, achievement = "ESSENCE_OF_LOST",   pos = Vector(95.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "Ectoplasm", achievement = "ECTOPLASM",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Lil Guppy", achievement = "LIL_GUPPY",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/dustychest.png", achievement = "DUSTY_CHEST", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Divine Remnants", achievement = "DIVINE_REMNANTS", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Lilith",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
        {
            mod = "Epiphany",
            character = ZWSP .. "Keeper",
            tainted = false,
            entries = {
                { item = "Bad Company", achievement = "BAD_COMPANY",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Stock Fluctuation", achievement = "STOCK_FLUCTUATION",  pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/debit_card.png", size = 32, achievement = "DEBIT_CARD",   pos = Vector(145, 215), scale = 0.8 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofkeeper.png", size = 64, achievement = "ESSENCE_OF_KEEPER",   pos = Vector(95.0, 237.0), scale = 0.2 },--bossrush,hush
                { trinket = "Lucky Cat", achievement = "LUCKY_CAT",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Golden Cobweb", achievement = "GOLDEN_COBWEB",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/golden_item.png", achievement = "GOLDEN_COLLECTIBLE", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Turnover", achievement = "TURNOVER", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Apollyon",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Forgotten",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "",  pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
        {
            mod = "Epiphany",
            character = ZWSP .. "Bethany",
            tainted = false,
            entries = {
                { item = "Throbbing Crown", achievement = "THROBBING_CROWN",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "Remembrance", achievement = "REMEMBRANCE", pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/rulescardr.png", size = 64, achievement = "HOUSE_RULES_CARD",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/essenceofbethany.png", size = 64, achievement = "ESSENCE_OF_BETHANY",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "Beth's Ordeal", achievement = "BETHS_ORDEAL",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "Ferryman's Oar", achievement = "FERRYMANS_OAR",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/wisp_hive.png", achievement = "WISP_HIVE", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "Corpus Vocandi", achievement = "CORPUS_VOCANDI", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },
        --[[{
            mod = "Epiphany",
            character = ZWSP .. "Jacob",
            tainted = false,
            entries = {
                { item = "", achievement = "",  pos = Vector(122, 202), scale = 0.7 },--delirium
                { item = "", achievement = "",  pos = Vector(114, 219), scale = 0.6 }, --isaac,bb,satan,lamb
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(138, 213), scale = 0.4 },--greedier
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", size = 64, achievement = "",   pos = Vector(93.0, 237.0), scale = 0.3 },--bossrush,hush
                { trinket = "", achievement = "",  pos = Vector(106.0, 246.0), scale = 0.6 },--mother
                { item = "", achievement = "",  pos = Vector(120.0, 250.0), scale = 0.6 },--beast
                { gfx = "gfx/ui/unlocks reminder/icons/mods/epiphany/.png", achievement = "", size = 64,  pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan

                shared.GENERIC_FULL,
                { item = "", achievement = "", pos = Vector(148.0, 237.0), scale = 0.6 },--all

                shared.GENERIC_MARKS_TAINTED
                },
        },--]]
    }

    for _, pack in ipairs(CHARS) do
        ModSupport.addPack(pack)
    end
end