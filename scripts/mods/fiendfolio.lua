return function(ModSupport, shared)
    local FF_NEWMARK = { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/wownewmark.png", size = 32, pos = Vector(138.0, 256.0), scale = 1.1 }
    local FF_DEFAULT_POS = Vector(138.0, 254.0)
    local FF_DEFAULT_SCALE = 0.5

local CHARS = {
    {
        mod = "FiendFolio",
        character = "Fiend",
        tainted = false,
        entries = {
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/immoralheart.png", size = 64, achievement = "FF_IMMORAL_HEART",   pos = Vector(92, 199), scale = 0.35 },--mom
            { item = "Fiend's Horn",   pos = Vector(122, 202), scale = 0.6 },--delirium
            { item = "Imp Soda",   pos = Vector(112, 214), scale = 0.6 }, --isaac
            { item = "Heart of China",   pos = Vector(126, 221), scale = 0.6 },--blue babyw
            { item = "Fiend Mix",   pos = Vector(104, 223), scale = 0.6 },--satan
            { item = "Prank Cookie",   pos = Vector(116, 232), scale = 0.6 },--lamb
            { item = "GMO Corn",   pos = Vector(95, 234), scale = 0.6 },--bossrush
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/3fireballs.png", size = 32, achievement = "FF_PLUS_3_FIREBALLS", pos = Vector(92, 248), scale = 0.6 },--hush
            { trinket = "Longtime Fiend",   pos = Vector(107, 246), scale = 0.6 }, --mother
            { item = "Fetal Fiend",   pos = Vector(120, 250), scale = 0.6 },--beast
            { item = "Lil Fiend",   pos = Vector(99, 208), scale = 0.6 },--moms heart
            { item = "Pyromancy",   pos = Vector(131, 237), scale = 0.6 },--mega satan
            { trinket = "Flaming Penny",   pos = Vector(134, 206), scale = 0.6 }, --greed
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/jack.png", size = 32, achievement = "FF_JACK_CARDS", pos = Vector(140, 217), scale = 0.6 },--greedier
            shared.GENERIC_FULL,
            { item = "The Fiend Folio", pos = Vector(148.0, 237.0), scale = 0.5 },--all
            FF_NEWMARK,
            { trinket = "Fiend's Lost Friend", pos = Vector(138.0, 254.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS
        },
    },
    {
        mod = "FiendFolio",
        character = "Golem",
        tainted = false,
        entries = {
            { item = "Pet Rock",   pos = Vector(92, 199), scale = 0.5 },--mom
            { item = "Perfectly Generic Object",   pos = Vector(122, 202), scale = 0.6 },--delirium
            { item = "Golem's Rock",   pos = Vector(112, 214), scale = 0.6 }, --isaac
            { item = "Golem's Orb",   pos = Vector(126, 221), scale = 0.6 },--blue baby
            { item = "Cherry Bomb",   pos = Vector(104, 223), scale = 0.6 },--satan
            { item = "Bridge Bombs",   pos = Vector(116, 232), scale = 0.6 },--lamb
            { trinket = "Solemn Vow",   pos = Vector(95, 234), scale = 0.6 },--bossrush
            { item = "Dice Goblin", pos = Vector(92, 248), scale = 0.6 },--hush
            { item = "Eternal D12",   pos = Vector(107, 246), scale = 0.6 }, --mother
            { item = "Astropulvis",   pos = Vector(120, 250), scale = 0.6 },--beast
            { item = "Lil Golem",   pos = Vector(99, 208), scale = 0.6 },--moms heart
            { trinket = "Massive Amethyst",   pos = Vector(131, 237), scale = 0.6 },--mega satan
            { trinket = "Molten Penny",   pos = Vector(134, 206), scale = 0.6 }, --greed
            { item = "Golden Spikes", pos = Vector(140, 217), scale = 0.6 },--greedier
            shared.GENERIC_FULL,
            { item = "Snow Globe", pos = Vector(148.0, 237.0), scale = 0.6 },--all
            FF_NEWMARK,
            { item = "Asteroid Belt", pos = Vector(138.0, 254.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS
        },
    },
    {
        mod = "FiendFolio",
        character = "Friend",
        tainted = false,
        entries = {
            { item = "Strange Eye",   pos = Vector(92, 199), scale = 0.5 },--mom
            { item = "Friend's Fireball Formula",   pos = Vector(122, 202), scale = 0.6 },--delirium
            { item = "Imp Soda: Tricky Cherry",   pos = Vector(112, 214), scale = 0.6 }, --isaac
            { item = "Rubber Bullets",   pos = Vector(126, 221), scale = 0.6 },--blue baby
            { trinket = "Contra Band",   pos = Vector(104, 223), scale = 0.6 },--satan
            { trinket = "Swallowed M90",   pos = Vector(116, 232), scale = 0.6 },--lamb
            { item = "How to Roll",   pos = Vector(95, 237), scale = 0.6 },--bossrush
            { trinket = "Old Shell", pos = Vector(92, 248), scale = 0.6 },--hush
            { item = "Raildriver",   pos = Vector(107, 246), scale = 0.6 }, --mother
            { item = "Fetal Friend",   pos = Vector(120, 250), scale = 0.6 },--beast
            { item = "Lil Friend",   pos = Vector(99, 208), scale = 0.6 },--moms heart
            { item = "Bullet Hell",   pos = Vector(131, 235), scale = 0.6 },--mega satan
            { item = "Snags",   pos = Vector(134, 206), scale = 0.6 }, --greed
            { item = "Dynamite Pack", pos = Vector(140, 217), scale = 0.6 },--greedier
            shared.GENERIC_FULL,
            { item = "Grandpa's Gatling Gun", pos = Vector(148.0, 237.0), scale = 0.6 },--all
            FF_NEWMARK,
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/friendly_fire.png", size = 64, achievement = "FF_FRIENDLY_FIRE", pos = Vector(138.0, 254.0), scale = 0.2 },--ff any final boss
            shared.GENERIC_MARKS
        },
    },
    {
        mod = "FiendFolio",
        character = "Inaba",
        tainted = false,
        entries = {
            { item = "Ice IX",   pos = Vector(92, 199), scale = 0.5 },--mom
            { item = "Isolated",   pos = Vector(122, 202), scale = 0.6 },--delirium
            { item = "Acupuncture Needles",   pos = Vector(112, 214), scale = 0.6 }, --isaac
            { item = "Crushing Anxiety",   pos = Vector(126, 221), scale = 0.6 },--blue baby
            { item = "Paranoia",   pos = Vector(104, 223), scale = 0.6 },--satan
            { item = "Phoenix Elixir",   pos = Vector(116, 232), scale = 0.6 },--lamb
            { trinket = "Sanguine Salivation",   pos = Vector(95, 237), scale = 0.6 },--bossrush
            { item = "Hyperfixation", pos = Vector(92, 248), scale = 0.6 },--hush
            { item = "Boundless Parasol",   pos = Vector(107, 246), scale = 0.6 }, --mother
            { item = "Dumb Bunny",   pos = Vector(120, 250), scale = 0.6 },--beast
            { item = "Lil Inaba",   pos = Vector(99, 208), scale = 0.6 },--moms heart
            { item = "Bullet Hell",   pos = Vector(131, 235), scale = 0.6 },--mega satan
            { item = "Sertraline Pack",   pos = Vector(134, 206), scale = 0.6 }, --greed
            { item = "Repression", pos = Vector(140, 217), scale = 0.6 },--greedier
            shared.GENERIC_FULL,
            { item = "Rabbit's Foot", pos = Vector(148.0, 237.0), scale = 0.6 },--all
            FF_NEWMARK,
            { item = "Hare-Trigger", pos = Vector(138.0, 254.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS
        },
    },
    -------------------- tainteds -------------------- 
    {
        mod = "FiendFolio",
        character = "Fiend",
        tainted = true,
        entries = {
            { item = "Malice",   pos = Vector(122, 202), scale = 0.6 },--delirium
            { trinket = "Imp Finger",   pos = Vector(114, 217), scale = 0.6 }, --isaac,bb,satan,lamb
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/3fireballsr.png", size = 64, achievement = "FF_REVERSE_3_FIREBALLS",   pos = Vector(137, 211), scale = 0.3 },--greedier
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/souloffiend.png", size = 64, achievement = "FF_SOUL_OF_FIEND",   pos = Vector(93.0, 238.0), scale = 0.2 },--bossrush,hush
            { trinket = "Hatred",   pos = Vector(106.0, 246.0), scale = 0.6 },--mother
            { item = "Imp Curse",   pos = Vector(120.0, 250.0), scale = 0.6 },--beast
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/goldenmachine.png", size = 128, achievement = "FF_GOLDEN_SLOT_MACHINE",   pos = Vector(133.0, 232.0), scale = 0.15 },--mega satan
            FF_NEWMARK,
            { item = "Huitlacoche", pos = Vector(138.0, 254.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS_TAINTED
        },
    },
    {
        mod = "FiendFolio",
        character = "Golem",
        tainted = true,
        entries = {
            { item = "Mammonite Codex",   pos = Vector(122, 202), scale = 0.6 },--delirium
            { trinket = "Wavebreaker",   pos = Vector(114, 220), scale = 0.6 }, --isaac,bb,satan,lamb
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/kingofpentacles.png", size = 64, achievement = "FF_REVERSE_KING_OF_PENTACLES",   pos = Vector(137, 211), scale = 0.3 },--greedier
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/soulofgolem.png", size = 64, achievement = "FF_SOUL_OF_GOLEM",   pos = Vector(93.0, 238.0), scale = 0.2 },--bossrush,hush
            { trinket = "Sisyphean Boulder",   pos = Vector(106.0, 246.0), scale = 0.6 },--mother
            { item = "Azurite Spindown",   pos = Vector(120.0, 250.0), scale = 0.6 },--beast
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/blasphemoustrinkets.png", size = 64, achievement = "FF_BLASPHEMOUS_TRINKETS",   pos = Vector(133.0, 234.0), scale = 0.35 },--mega satan
            FF_NEWMARK,
            { item = "Copper Bar", pos = Vector(138.0, 255.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS_TAINTED
        },
    },
    {
        mod = "FiendFolio",
        character = "Friend",
        tainted = true,
        entries = {
            { item = "Gunslinger's Grit",   pos = Vector(122, 202), scale = 0.8 },--delirium
            { trinket = "Ammo Clip",   pos = Vector(115, 217), scale = 0.6 }, --isaac,bb,satan,lamb
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/misprintedjoker.png", size = 64, achievement = "FF_MISPRINTED_JOKER",   pos = Vector(137, 211), scale = 0.3 },--greedier
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/souloffriend.png", size = 64, achievement = "FF_SOUL_OF_FRIEND",   pos = Vector(93.0, 238.0), scale = 0.2 },--bossrush,hush
            { trinket = "Dad's USB",   pos = Vector(106.0, 246.0), scale = 0.6 },--mother
            { item = "Mysterious Fedora",   pos = Vector(120.0, 250.0), scale = 0.6 },--beast
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/saloons.png", size = 64, achievement = "FF_SALOON",   pos = Vector(133.0, 232.0), scale = 0.3 },--mega satan
            FF_NEWMARK,
            { item = "Magic Bullet", pos = Vector(138.0, 254.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS_TAINTED
        },
    },
    {
        mod = "FiendFolio",
        character = "Inaba",
        tainted = true,
        entries = {
            { item = "Ocular Spectrum",   pos = Vector(122, 202), scale = 0.8 },--delirium
            { trinket = "Lunatic Eye",   pos = Vector(115, 219), scale = 0.6 }, --isaac,bb,satan,lamb
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/invisible_moon.png", size = 64, achievement = "FF_THE_INVISIBLE_MOON",   pos = Vector(137, 211), scale = 0.3 },--greedier
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/soulofinaba.png", achievement = "FF_SOUL_OF_INABA",   pos = Vector(93.0, 238.0), scale = 0.5 },--bossrush,hush
            { trinket = "Dad's USB",   pos = Vector(106.0, 246.0), scale = 0.6 },--mother
            { item = "Mysterious Fedora",   pos = Vector(120.0, 250.0), scale = 0.6 },--beast
            { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/heart_shard.png", size = 64, achievement = "FF_SOUL_SHARD",   pos = Vector(133.0, 232.0), scale = 0.4 },--mega satan
            FF_NEWMARK,
            { item = "Shadow Rabbits", pos = Vector(138.0, 254.0), scale = 0.5 },--ff any final boss
            shared.GENERIC_MARKS_TAINTED
        },
    },  
}

for _, pack in ipairs(CHARS) do
        ModSupport.addPack(pack)
end

local FF_VANILLA_UNLOCKS = {
    [PlayerType.PLAYER_ISAAC]        = "Loaded D6",
    [PlayerType.PLAYER_MAGDALENE]    = "Queen's Fruit",
    [PlayerType.PLAYER_CAIN]         = { gfx = "gfx/ui/unlocks reminder/icons/mods/fiendfolio/happysquirrel.png", size = 32, achievement = "FF_HAPPY_SQUIRREL", pos = Vector(138.0, 254.0), scale = 0.5 },
    [PlayerType.PLAYER_JUDAS]        = "  Book of Leviathan  ",
    [PlayerType.PLAYER_BLUEBABY]     = "Nugget Bombs",
    [PlayerType.PLAYER_EVE]          = "Torture Cookie",
    [PlayerType.PLAYER_SAMSON]       = "Warfarin",
    [PlayerType.PLAYER_AZAZEL]       = "Shadow Cluster",
    [PlayerType.PLAYER_LAZARUS]      = "Deadly Dose",
    [PlayerType.PLAYER_EDEN]         = "Eden's Head",
    [PlayerType.PLAYER_THELOST]      = { trinket = "Godhead Jr." },
    [PlayerType.PLAYER_LILITH]       = "Earth of Adam",
    [PlayerType.PLAYER_KEEPER]       = "Golden Watch",
    [PlayerType.PLAYER_APOLLYON]     = { trinket = "Owl Feather" },
    [PlayerType.PLAYER_THEFORGOTTEN] = { trinket = "Bone Lord's Tablet" },
    [PlayerType.PLAYER_BETHANY]      = "Page of Virtues",
    [PlayerType.PLAYER_JACOB]        = "Doubles!",
    [PlayerType.PLAYER_ISAAC_B]        = "Isaac'D's Eulogy",
    [PlayerType.PLAYER_MAGDALENE_B]    = "Appendix",
    [PlayerType.PLAYER_CAIN_B]         = "Gaper in a Jar",
    [PlayerType.PLAYER_JUDAS_B]        = "Executioner",
    [PlayerType.PLAYER_BLUEBABY_B]     = "The Brown Horn",
    [PlayerType.PLAYER_EVE_B]          = "Bad Blood",
    [PlayerType.PLAYER_SAMSON_B]       = "Lil Minx",
    [PlayerType.PLAYER_AZAZEL_B]       = "Hellfire",
    [PlayerType.PLAYER_LAZARUS_B]      = "Lourdes Water",
    [PlayerType.PLAYER_EDEN_B]         = "Nil Pasta",
    [PlayerType.PLAYER_THELOST_B]      = "Cross Necklace",
    [PlayerType.PLAYER_LILITH_B]       = "Blastulation",
    [PlayerType.PLAYER_KEEPER_B]       = "D2",
    [PlayerType.PLAYER_APOLLYON_B]     = "Musca",
    [PlayerType.PLAYER_THEFORGOTTEN_B] = "Double Dog",
    [PlayerType.PLAYER_BETHANY_B]      = "Acheron",
    [PlayerType.PLAYER_JACOB_B]        = "Monster Domestication Guide",
}
for playerType, def in pairs(FF_VANILLA_UNLOCKS) do
    local entry = {}
    if type(def) == "string" then
        entry.item = def
    else
        for k, v in pairs(def) do entry[k] = v end
    end
    entry.pos = entry.pos or FF_DEFAULT_POS
    entry.scale = entry.scale or FF_DEFAULT_SCALE

    ModSupport.addPack({
        mod = "FiendFolio",
        playerType = playerType,
        append = true,
        entries = {
            FF_NEWMARK,
            entry,
        },
    })
end
end