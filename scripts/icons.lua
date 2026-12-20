local Icons = {}
local TEMPLATES = {
    [32] = "gfx/ui/unlocks reminder/icon.anm2",
    [64] = "gfx/ui/unlocks reminder/icon_64.anm2",
    [128] = "gfx/ui/unlocks reminder/icon_128.anm2",
}
local cache = {}
local check
local font = Font()
font:Load("font/luaminioutlined.fnt")

local CHECK_COLOR = Color(1,1,1,0.7)

local COUNTER_COLOR = KColor(1,1,1,1)
local COUNTER_SCALE = 1

local SHADOW_COLOR = Color(0, 0, 0, 0.35)
local OUTLINE_COLOR = Color(1, 1, 1, 0.2); OUTLINE_COLOR:SetColorize(1, 1, 1, 1)
local UNLOCKED_COLOR = Color(0.7, 0.7, 0.7, 0.5); UNLOCKED_COLOR:SetColorize(0.6, 0.6, 0.6, 1)
local LOCKED_COLOR = Color(1, 1, 1, 1)


function Icons.counters(slots, origin, getValue)
    for _, slot in ipairs(slots) do
        local text = getValue(slot.key)
        font:DrawStringScaled(tostring(text), origin.X + slot.pos.X, origin.Y + slot.pos.Y, COUNTER_SCALE, COUNTER_SCALE, COUNTER_COLOR, 0, true)
        font:DrawStringScaled(tostring(text), origin.X + slot.pos.X, origin.Y + slot.pos.Y, COUNTER_SCALE, COUNTER_SCALE, COUNTER_COLOR, 0, true)
    end
end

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
                if not e.noShadow then
                    icon.spr.Color = SHADOW_COLOR
                    icon.spr:Render(pos + Vector(1, 1.5))
                end

                --outline
                icon.spr.Color = OUTLINE_COLOR
                local o = 0.5 --outline thiccness
                icon.spr:Render(pos + Vector(-o, 0))
                icon.spr:Render(pos + Vector( o, 0))
                icon.spr:Render(pos + Vector( 0, -o))
                icon.spr:Render(pos + Vector( 0,  o))

                --fading out
                icon.spr.Color = unlocked and UNLOCKED_COLOR or LOCKED_COLOR
                icon.spr:Render(pos)
                
                --checkmarks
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