local mod = RegisterMod("Unlocks Reminder Reload", 1)

if not REPENTOGON then
    Isaac.DebugString("No REPENTOGON :steamsad:")
    return
end

local Data = include("scripts.data")
local Icons = include("scripts.icons")
local Overlay = include("scripts.overlay")
local Tuner = include("scripts.tuner")
local Settings = include("scripts.settings")
local Menu = include("scripts.config")
local Counters = include("scripts.counters")

local LAYERS = {
    {        id = 22, setting = "showGreedUnlocks" },
    {        id = 21, setting = "showUnlocks", alpha = "unlocksAlpha",    },
    {        id = 24, setting = "showMarks", alpha = "marksAlpha",    },
    {        id = 25, setting = "showNames", alpha = "namesAlpha",    }
}
local SPRITE_GETTERS = { "GetBigCharPageSprite", "GetGreedDecoSprite" }
local COUNTER_ITEMS = {
     { key = "megablast",         pos = Vector(178, 258) },
     { key = "megamush",          pos = Vector(223, 258) },
     { key = "deathcertificate",   pos = Vector(272, 258) },
    }

local countersDirty = true
local lastMenu = nil

mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function()
    countersDirty = true
end)
mod:AddCallback(ModCallbacks.MC_PRE_GAME_EXIT, function()
    countersDirty = true
end)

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
    local list = Data.unlocks[CharacterMenu.GetSelectedCharacterPlayerType()]
    if not list then return end

    --Tuner.update(list) --debug tool for unlocks aligning

    if settings.showCounters then
        if countersDirty then
            Counters.refresh()
            countersDirty = false
        end
        Icons.counters(COUNTER_ITEMS, pos, Counters.get)
        Icons.draw(Data.shared, pos, settings.showCheckmarks)
    end
    Icons.draw(list, pos, settings.showCheckmarks)
    Overlay.draw(CharacterMenu.GetBigCharPageSprite(), pos, LAYERS, settings)
end)

--local Tests = include("scripts.tests")
--Tests.dumpLayers(mod)

local function applyLayers(getterName)
    local spr = CharacterMenu[getterName]()
    if not spr then return end

    for _, layer in ipairs(LAYERS) do
        local l = spr:GetLayer(layer.id)
        if l then
            local a = 0
            if settings[layer.setting] then
                a = layer.alpha and tonumber(settings[layer.alpha]) or 1
            end
            l:SetColor(Color(1, 1, 1, a))
        end
    end
end

mod:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, function()
    --update counter on save swap
    local activeMenu = MenuManager.GetActiveMenu()
    if activeMenu == MainMenuType.SAVES then
        countersDirty = true
    end
    lastMenu = activeMenu
    
    for _, name in ipairs(SPRITE_GETTERS) do
        applyLayers(name)
    end
end)