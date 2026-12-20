local Overlay = {}

local copies = {}

local function getCopy(file, layerId)
    local key = file .. ":" .. layerId
    local c = copies[key]
    if not c then
        c = Sprite()
        c:Load(file, true)
        copies[key] = c
    end
    return c
end

function Overlay.draw(pageSpr, pos, layers, settings)
    local anim = pageSpr:GetAnimation()
    local frame = pageSpr:GetFrame()
    local file = pageSpr:GetFilename()

    for _, L in ipairs(layers) do
        local c = getCopy(file, L.id)

        c:SetFrame(anim, frame)

        for i = 0, c:GetLayerCount() - 1 do
            c:GetLayer(i):SetVisible(i == L.id)
        end

        local a = settings[L.setting] and tonumber(settings[L.alpha]) or 0
        c.Color = Color(1, 1, 1, a)

        c:Render(pos)
    end
end

return Overlay