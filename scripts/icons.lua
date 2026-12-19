local Icons = {}
local ANM2 = "gfx/ui/unlocks reminder/icon.anm2"
local cache = {}

local function makeFromPng(gfxPath)
    local spr = Sprite()
    spr:Load(ANM2, true)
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
        return { spr = makeFromPng(e.gfx) }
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
    if e.gfx then return "g:" .. e.gfx end
    if e.trinket then return "t:" .. e.trinket end
    if e.id then return "c:" .. e.id end
    return nil
end

function Icons.draw(entries, origin)
    for _, e in ipairs(entries) do
        local key = keyOf(e)
        if key then
            local icon = cache[key]
            if icon == nil then
                icon = build(e) or false
                cache[key] = icon
            end
 
            if icon then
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

                local outline = Color(1, 1, 1, 0.2)
                outline:SetColorize(1, 1, 1, 0.2)
                icon.spr.Color = outline

                local o = 1 --outline thicc
                icon.spr:Render(pos + Vector(-o, 0))
                icon.spr:Render(pos + Vector( o, 0))
                icon.spr:Render(pos + Vector( 0, -o))
                icon.spr:Render(pos + Vector( 0,  o))

                if unlocked then
                    local c = Color(0.7, 0.7, 0.7, 0.55)
                    c:SetColorize(0.35, 0.3, 0.28, 0.5)
                    icon.spr.Color = c
                else
                    icon.spr.Color = Color(1, 1, 1, 1)
                end
                icon.spr:Render(pos)
            end
        end
    end
end
 
return Icons