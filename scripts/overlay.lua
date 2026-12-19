local Overlay = {}

-- Тот же anm2, из которого игра делает спрайт страницы (путь из твоего лога, без "resources").
local PAGE_ANM2 = "gfx/ui/main menu/CharacterMenu.anm2"

-- Копии спрайта: по одной на слой. Ключ = номер слоя, значение = Sprite.
local copies = {}

-- Достаём копию для слоя; если её ещё нет, создаём (один раз, дальше берём из кеша).
local function getCopy(layerId)
    local c = copies[layerId]
    if not c then
        c = Sprite()
        c:Load(PAGE_ANM2, true) -- грузим anm2 вместе с картинками
        copies[layerId] = c
    end
    return c
end

-- pageSpr  - настоящий спрайт страницы от игры (из него берём ТЕКУЩУЮ анимацию персонажа)
-- pos      - позиция, куда рисовать (та, что игра передаёт в колбэк)
-- layers   - твой список LAYERS: { { id = 23, setting = "showMarks", alpha = "marksAlpha" }, ... }
-- settings - таблица настроек (чекбоксы и ползунки из ImGui)
function Overlay.draw(pageSpr, pos, layers, settings)
    local anim = pageSpr:GetAnimation() -- имя анимации, например "01_Isaac"
    local frame = pageSpr:GetFrame()    -- номер кадра

    for _, L in ipairs(layers) do
        local c = getCopy(L.id)

        -- 1) Повторяем то же, что показывает игра: та же анимация и кадр.
        c:SetFrame(anim, frame)

        -- 2) SetFrame включает слои по данным кадра, поэтому ПОСЛЕ него оставляем видимым
        --    только нужный слой (i == L.id), остальные гасим.
        for i = 0, c:GetLayerCount() - 1 do
            c:GetLayer(i):SetVisible(i == L.id)
        end

        -- 3) Альфа из настроек: чекбокс выключен = 0, иначе значение ползунка.
        local a = settings[L.setting] and tonumber(settings[L.alpha]) or 0
        c.Color = Color(1, 1, 1, a)

        -- 4) Рисуем в той же позиции, что и страницу.
        c:Render(pos)
    end
end

return Overlay