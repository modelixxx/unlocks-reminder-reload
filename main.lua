local mod = RegisterMod("Unlocks Reminder Reload", 1)
local VERSION = "1.11"
if not REPENTOGON then
    Isaac.DebugString("No REPENTOGON. Please install it to use Unlocks Reminder Reload!")
    print("No REPENTOGON. Please install it to use Unlocks Reminder Reload!")
    return
end

local Data = include("scripts.data")
local Icons = include("scripts.icons")
local Overlay = include("scripts.overlay")
local Tuner = include("scripts.tuner")
local Settings = include("scripts.settings")
local Menu = include("scripts.config")
local Counters = include("scripts.counters")
local ModSupport = include("scripts.modsupport")

local LAYERS = {
    {        id = 22, setting = "showGreedUnlocks" },
    {        id = 21, setting = "showUnlocks", alpha = "unlocksAlpha",    },
    {        id = 24, setting = "showMarks", alpha = "marksAlpha",    },
    {        id = 25, setting = "showNames", alpha = "namesAlpha",    }
}
local HIDE_FOR_MODDED = { [24] = true, [25] = true }
local SPRITE_GETTERS = { "GetBigCharPageSprite", "GetGreedDecoSprite" }
local COUNTER_ITEMS = {
     { key = "megablast",         pos = Vector(178, 256) },
     { key = "megamush",          pos = Vector(223, 256) },
     { key = "deathcertificate",   pos = Vector(272, 256) },
    }
local COUNTER_DAILYS = {
    { key = "dailysWon", pos = Vector(23, -208) },
    { key = "dailysStreak", pos = Vector(48, -208) },
    { key = "dailysPlayed", pos = Vector(72, -208) },
}
local COUNTER_GREED = {
    { key = "greedMachine", pos = Vector(406, 10) }
}

local countersDirty = true
local lastMenu = nil

local settings = Settings.load(mod)
local saveTimer = 0
local function requestSave() saveTimer = 60 end
local function tickSave()
    if saveTimer > 0 then
        saveTimer = saveTimer - 1
        if saveTimer == 0 then
            Settings.save(mod, settings)
         end
    end
end
mod:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, tickSave)
mod:AddCallback(ModCallbacks.MC_POST_RENDER, tickSave)
Menu.init(settings, requestSave)

mod:AddCallback(ModCallbacks.MC_POST_RENDER_CHARACTER_SELECT_PAGE, function(_, _, pos)
    if CharacterMenu.GetActiveStatus() ~= CharacterMenuStatus.DEFAULT then return end
    local playerType = CharacterMenu.GetSelectedCharacterPlayerType()
    local list = Data.unlocks[CharacterMenu.GetSelectedCharacterPlayerType()]
    local diff = CharacterMenu.GetDifficulty()

    Icons.draw(Data.paper, pos, false)
    
    if countersDirty then
        Counters.refresh()
        countersDirty = false
    end

    --Tuner.update(list) --debug tool for unlocks aligning

    if settings.showCounters then 
        Icons.counters(COUNTER_ITEMS, pos, Counters.get)
        Icons.draw(Data.shared, pos, settings.showCheckmarks, settings)
    end

    if settings.showDailys then
        Icons.draw(Data.dailys, pos, settings.showCheckmarks, settings)
        Icons.counters(COUNTER_DAILYS, pos, Counters.get)
    end

    if settings.showGreedUnlocks and (diff == 2 or diff == 3) then
        Icons.counters(COUNTER_GREED, pos, Counters.get)
    end

    if list then
        Icons.draw(list, pos, settings.showCheckmarks, settings, playerType)
    end
    
    local hiddenLayers = ModSupport.shouldHideMarks(playerType) and HIDE_FOR_MODDED or nil
    Overlay.draw(CharacterMenu.GetBigCharPageSprite(), pos, LAYERS, settings, hiddenLayers)
end)

local function applyLayers(getterName, activeMenu)
    if activeMenu == MainMenuType.CHARACTER then
        local spr = CharacterMenu[getterName]()
        if not spr then return end

        local isModded = ModSupport.shouldHideMarks(CharacterMenu.GetSelectedCharacterPlayerType())

        for _, layer in ipairs(LAYERS) do
            local l = spr:GetLayer(layer.id)
            if l then
                local a = 0
                if not (isModded and HIDE_FOR_MODDED[layer.id]) and settings[layer.setting] then
                    a = layer.alpha and tonumber(settings[layer.alpha]) or 1
                end
                l:SetColor(Overlay.getAlphaColor(a))
            end
        end
    end
end

local function applyMenuShadow(activeMenu)
    local spr = MenuManager.GetShadowSprite()
    if not spr then return end

    local l = spr:GetLayer(0)
    if not l then return end

    local a = 1
    if activeMenu == MainMenuType.CHARACTER and settings.showMenuShadow == false then
        a = 0
    end
    l:SetColor(Overlay.getAlphaColor(a))
end

mod:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, function()
    local activeMenu = MenuManager.GetActiveMenu()
    if activeMenu ~= lastMenu then
        if lastMenu == MainMenuType.SAVES then
            Icons.invalidate()
            countersDirty = true
        end
        if activeMenu == MainMenuType.CHARACTER then
            Icons.invalidate()
            countersDirty = true
        end
        lastMenu = activeMenu
    end

    for _, name in ipairs(SPRITE_GETTERS) do
        applyLayers(name, activeMenu)
    end
    applyMenuShadow(activeMenu)
end)

print("Unlocks Reminder Reload v" .. VERSION .. " loaded!")
-- refreshing block aka optimize your shit
mod:AddCallback(ModCallbacks.MC_POST_ACHIEVEMENT_UNLOCK, function(_)
    countersDirty = true
    Icons.invalidate()
end)
mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function()
    countersDirty = true
end)
mod:AddCallback(ModCallbacks.MC_PRE_GAME_EXIT, function()
    countersDirty = true
    Icons.invalidate()
end)
mod:AddCallback(ModCallbacks.MC_POST_MODS_LOADED, function(_)
    _G.URR_MODS_LOADED = true
    ModSupport.resolve(Data.unlocks)
end)

if _G.URR_MODS_LOADED then
    ModSupport.resolve(Data.unlocks)
end

UnlocksReminderAPI = {
    VERSION = 1,
    Shared = ModSupport.SHARED,
    AddPack = function(pack)
        if type(pack) == "table" and pack.entries then
            ModSupport.addPack(pack)
        end
    end
}
