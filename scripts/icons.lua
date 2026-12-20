local Icons = {}
local TEMPLATES = {
    [32] = "gfx/ui/unlocks reminder/icon.anm2",
    [64] = "gfx/ui/unlocks reminder/icon_64.anm2",
}
local cache = {}
local check
local CHECK_COLOR = Color(1,1,1,0.7)

local function makeFromPng(gfxPath, size)
    local spr = Sprite()
    spr:Load(TEMPLATES[size or 32], true)
    spr:ReplaceSpritesheet(0, gfxPath)
    spr:LoadGraphics()
    spr:SetFrame("Idle", 0)
    return spr
end

local function makeFromAnm2(anm2Path, anim, frame)
    local spr = Sprite()
    spr:Load(anm2Path, true)
    spr:SetFrame(anim or "Idle", frame or 0)
    return spr
end

local function build(e)
    if e.anm2 then
        return { spr = makeFromAnm2(e.anm2, e.anim, e.frame) }
    end
    if e.gfx then
        return { spr = makeFromPng(e.gfx, e.size) }
    end
    if e.trinket then
        local cfg = Isaac.GetItemConfig():GetTrinket(e.trinket)
        if not cfg then return nil end
        return { spr = makeFromPng(cfg.GfxFileName), cfg = cfg }
    end
    if e.id then
        local cfg = Isaac.GetItemConfig():GetCollectible(e.id)
        if not cfg then return nil end
        return { spr = makeFromPng(cfg.GfxFileName), cfg = cfg }
    end
    return nil
end

local function keyOf(e)
    if e.anm2 then return "a:" .. e.anm2 .. ":" .. (e.anim or "") .. ":" .. (e.frame or 0) end
    if e.gfx then return "g:" .. e.gfx .. ":" .. (e.size or 32) end
    if e.trinket then return "t:" .. e.trinket end
    if e.id then return "c:" .. e.id end
    return nil
end

function Icons.draw(entries, origin, showCheckmarks)
    for _, e in ipairs(entries) do
        local key = keyOf(e)
        if key then
            local icon = cache[key]
            if icon == nil then
                icon = build(e) or false
                cache[key] = icon
            end

            if icon and not e.hidden then
                local unlocked = false
                if icon.cfg then
                    unlocked = icon.cfg:IsAvailable()
                elseif e.achievement then
                    unlocked = Isaac.GetPersistentGameData():Unlocked(e.achievement)
                elseif e.isUnlocked then
                    unlocked = e.isUnlocked()
                end
 
                local s = e.scale or 1
                local pos = origin + e.pos
                icon.spr.Scale = Vector(s, s)
                icon.spr.Rotation = e.rot or 0
                
                -- shadow
                icon.spr.Color = Color(0, 0, 0, 0.35)
                icon.spr:Render(pos + Vector(1, 1.5))

                --outline
                local outline = Color(1, 1, 1, 0.2)
                outline:SetColorize(1, 1, 1, 1)
                icon.spr.Color = outline

                local o = 0.5 --outline thicc
                icon.spr:Render(pos + Vector(-o, 0))
                icon.spr:Render(pos + Vector( o, 0))
                icon.spr:Render(pos + Vector( 0, -o))
                icon.spr:Render(pos + Vector( 0,  o))

                --fading out
                if unlocked then
                    local c = Color(0.7, 0.7, 0.7, 0.5)
                    c:SetColorize(0.6, 0.6, 0.6, 1)
                    icon.spr.Color = c
                else
                    icon.spr.Color = Color(1, 1, 1, 1)
                end
                icon.spr:Render(pos)

                if unlocked and showCheckmarks then
                    check = check or makeFromPng("gfx/ui/unlocks reminder/icons/urdoneit.png")
                    check.Scale = Vector(0.3, 0.3)
                    check.Color = CHECK_COLOR
                    check:Render(pos)
                end
            end
        end
    end
end
 
return Icons