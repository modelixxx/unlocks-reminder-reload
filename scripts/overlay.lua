local Overlay = {}

local copies = {}

local function getCopy(file, layerId)
    local key = file .. ":" .. layerId
    local c = copies[key]
    if not c then
        c = Sprite()
        c:Load(file, true)
        for i = 0, c:GetLayerCount() - 1 do
            c:GetLayer(i):SetVisible(i == layerId)
        end
        copies[key] = c
    end
    return c
end

function Overlay.draw(pageSpr, pos, layers, settings)
    local anim = pageSpr:GetAnimation()
    local frame = pageSpr:GetFrame()
    local file = pageSpr:GetFilename()

    for _, L in ipairs(layers) do
        local a = settings[L.setting] and (L.alpha and tonumber(settings[L.alpha]) or 1) or 0
        if a > 0 then
            local c = getCopy(file, L.id)
            c:SetFrame(anim, frame)
            c.Color = Color(1, 1, 1, a)
            c:Render(pos)
        end
    end
end

return Overlay