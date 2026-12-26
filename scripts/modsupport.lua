local ModSupport = {}
local ZWSP = string.char(226, 128, 139) --epiphany tarnished check


local MODS = {
    FiendFolio = function()
        return Isaac.GetPlayerTypeByName("Fiend", false) ~= -1
    end,
    Samael = function()
        return Isaac.GetPlayerTypeByName("Samael", false) ~= -1
    end,
    Epiphany = function()
        return Isaac.GetPlayerTypeByName(ZWSP .. "Isaac", false) ~= -1
    end,
}

local function isModLoaded(modName)
    local check = MODS[modName]
    if check then
        return check()
    end
    return _G[modName] ~= nil
end

local SHARED = {
    GENERIC_MARKS = { gfx = "gfx/ui/unlocks reminder/icons/other/marks_generic.png", size = 128, pos = Vector(115, 227), scale = 0.5, setting = "showMarks", alpha = "marksAlpha" },
    GENERIC_MARKS_TAINTED = { gfx = "gfx/ui/unlocks reminder/icons/other/marks_generic_tainted.png", size = 128, pos = Vector(115, 227), scale = 0.5, setting = "showMarks", alpha = "marksAlpha" },
    GENERIC_FULL = { gfx = "gfx/ui/unlocks reminder/icons/other/fullcompletepaper.png", size = 128, pos = Vector(148.0, 237.0), scale = 0.3 },
}
ModSupport.SHARED = SHARED
local PACKS = {}

local resolved = false
local resolvedUnlocks = nil

local function resolvePack(pack, unlocks)
    if pack.mod and not isModLoaded(pack.mod) then return end

    local playerType = pack.playerType
    if not playerType and type(pack.character) == "string" then
        playerType = Isaac.GetPlayerTypeByName(pack.character, pack.tainted == true)
    end
    if not playerType or playerType == -1 then
        Isaac.DebugString("[URR API] character not found: " .. tostring(pack.character or pack.playerType))
        return
    end

    local list = (pack.append and unlocks[playerType]) or {}

    for _, e in ipairs(pack.entries) do
        local entry = {}
        for k, v in pairs(e) do entry[k] = v end
        entry.item, entry.trinket, entry.achievement = nil, nil, nil

        local ok = false
        if e.item then
            local id = Isaac.GetItemIdByName(e.item)
            if id ~= -1 then entry.id = id; ok = true 
            else Isaac.DebugString("[URR API] " .. tostring(pack.character or playerType) .. ": 'item' named '" .. tostring(e.item) .. "' not found.")
            end
        elseif e.trinket then
            local id = Isaac.GetTrinketIdByName(e.trinket)
            if id ~= -1 then entry.trinket = id; ok = true
            else Isaac.DebugString("[URR API] " .. tostring(pack.character or playerType) .. ": 'trinket' named '" .. tostring(e.trinket) .. "' not found.")
            end
        elseif e.gfx then
            ok = true
        end

        if ok and e.achievement then
            local aid = Isaac.GetAchievementIdByName(e.achievement)
            if aid and aid > 0 then
                entry.achievement = aid
            else
                Isaac.DebugString("[URR API] achievement not found: " .. tostring(e.achievement))
            end
        end

        if ok then
            list[#list + 1] = entry
        end
    end
    unlocks[playerType] = list
end

function ModSupport.addPack(pack)
    if type(pack) ~= "table" or type(pack.entries) ~= "table" then
        Isaac.DebugString("[URR API] invalid pack (expected table with entries)")
        return
    end

    PACKS[#PACKS + 1] = pack
    if resolved and resolvedUnlocks then
        local ok, err = pcall(resolvePack, pack, resolvedUnlocks)
        if not ok then
            Isaac.DebugString("[URR API] pack failed (" .. tostring(pack.character or pack.playerType) .. "): " .. tostring(err))
        end
    end
end

local BUILTIN_MODS = {
    FiendFolio = include("scripts.mods.fiendfolio"),
    Samael     = include("scripts.mods.samael"),
    Epiphany   = include("scripts.mods.epiphany"),
}

function ModSupport.resolve(unlocks)
    if resolved then return end

    -- built in support
    for modName, loader in pairs(BUILTIN_MODS) do
        if MODS[modName]() then
            if type(loader) ~= "function" then
                Isaac.DebugString("[URR] " .. modName .. " not loaded: " .. tostring(loader))
            else
                local ok, err = pcall(loader, ModSupport, SHARED)
                if ok then
                    print("[URR] " .. modName .. " compatible, loaded")
                else
                    print("[URR] " .. modName .. " failed: " .. tostring(err))
                end
            end
        end
    end

    resolved = true
    resolvedUnlocks = unlocks

    -- api
    for _, pack in ipairs(PACKS) do
        local ok, err = pcall(resolvePack, pack, unlocks)
        if not ok then
            Isaac.DebugString("[URR API] pack failed (" .. tostring(pack.character or pack.playerType) .. "): " .. tostring(err))
        end
    end
end

function ModSupport.isModded(playerType)
    if not playerType then return false end
    return playerType >= PlayerType.NUM_PLAYER_TYPES
end



return ModSupport
