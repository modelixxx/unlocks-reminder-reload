local mod = RegisterMod("Unlocks Reminder Reload", 1)

if not REPENTOGON then
    Isaac.DebugString("No REPENTOGON :(")
    return
end

local LAYERS = {
    {        id = 22, setting = "showGreedUnlocks" },
    {        id = 21, setting = "showUnlocks", alpha = "unlocksAlpha",    },
    {        id = 24, setting = "showMarks", alpha = "marksAlpha",    },
    {        id = 25, setting = "showNames", alpha = "namesAlpha",    }
}
local SPRITE_GETTERS = { "GetBigCharPageSprite", "GetGreedDecoSprite" }

local Tuner = include("scripts.tuner")
local Settings = include("scripts.settings")
local settings = Settings.load(mod)
local saveTimer = 0
local function requestSave() saveTimer = 60 end
local function tickSave()
    if saveTimer > 0 then
        saveTimer = saveTimer - 1
        if saveTimer == 0 then Settings.save(mod, settings) end
    end
end
mod:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, tickSave)
mod:AddCallback(ModCallbacks.MC_POST_RENDER, tickSave)

local Menu = include("scripts.config")
Menu.init(settings, requestSave)

local Data = include("scripts.data")
local Icons = include("scripts.icons")
local Overlay = include("scripts.overlay")

mod:AddCallback(ModCallbacks.MC_POST_RENDER_CHARACTER_SELECT_PAGE, function(_, _, pos)
    if CharacterMenu.GetActiveStatus() ~= CharacterMenuStatus.DEFAULT then return end
    local list = Data.unlocks[CharacterMenu.GetSelectedCharacterPlayerType()]
    if not list then return end
    Tuner.update(list)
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
    for _, name in ipairs(SPRITE_GETTERS) do
        applyLayers(name)
    end
end)