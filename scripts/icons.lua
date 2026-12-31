local Icons = {}
local TEMPLATES = {
    [32] = "gfx/ui/unlocks reminder/icon.anm2",
    [64] = "gfx/ui/unlocks reminder/icon_64.anm2",
    [128] = "gfx/ui/unlocks reminder/icon_128.anm2",
}
local cache = {}
local state = {}
local version = 1
local check
local font = Font()
font:Load("font/luaminioutlined.fnt")

local O = 0.5
local SHADOW_OFFSET = Vector(1, 1.5)
local OUTLINE_OFFSETS = {
    Vector(-O, 0),
    Vector( O, 0),
    Vector( 0, -O),
    Vector( 0,  O),
}
local CHECK_SCALE = Vector(0.3, 0.3)

local CHECK_COLOR = Color(1,1,1,0.7)

local COUNTER_COLOR = KColor(1,1,1,1)
local COUNTER_SCALE = 1

local SHADOW_COLOR = Color(0, 0, 0, 0.35)
local OUTLINE_COLOR = Color(1, 1, 1, 0.2); OUTLINE_COLOR:SetColorize(1, 1, 1, 1)
local UNLOCKED_STYLES = {
    black = {
        r = 0.7, g = 0.7, b = 0.7, a = 1,
        colorize = { 0.5, 0.5, 0.5, 1 }
    },
    ghost = {
        r = 1, g = 1, b = 1, a = 0.1,
        colorize = { 0.1, 0.1, 0.1, 1 }
    },
    green = {
        r = 0, g = 1, b = 0, a = 0.85,
        colorize = { 0.2, 1, 0.2, 1 },
    },
    sepia = {
        r = 1, g = 0.95, b = 0.75, a = 1,
        colorize = { 0.55, 0.4, 0.4, 1 },
    },
    hidden = {
        hide = true,
    },
    none = {
        r = 1, g = 1, b = 1, a = 1,
    }
}
for _, s in pairs(UNLOCKED_STYLES) do
    if not s.hide then
        local c = Color(s.r, s.g, s.b, s.a)
        if s.colorize then
            c:SetColorize(s.colorize[1], s.colorize[2], s.colorize[3], s.colorize[4])
        end
        s.color = c
    end
end
local LOCKED_COLOR = Color(1, 1, 1, 1)

-- refresh the state of the unlocks
function Icons.invalidate()
    version = version + 1
    state = {}
end

function Icons.counters(slots, origin, getValue)
    for _, slot in ipairs(slots) do
        local text = getValue(slot.key)
        font:DrawStringScaled(tostring(text), origin.X + slot.pos.X, origin.Y + slot.pos.Y, COUNTER_SCALE, COUNTER_SCALE, COUNTER_COLOR, 0, true)
    end
end

local function makeFromPng(gfxPath, size)
    local spr = Sprite()
    spr:Load(TEMPLATES[size] or TEMPLATES[32], true)
    spr:ReplaceSpritesheet(0, gfxPath)
    spr:LoadGraphics()
    spr:SetFrame("Idle", 0)
    return spr
end

-- currently unused
local function makeFromAnm2(anm2Path, anim, frame)
    local spr = Sprite()
    spr:Load(anm2Path, true)
    spr:SetFrame(anim or "Idle", frame or 0)
    return spr
end

local function build(entry)
    if entry.anm2 then
        return { spr = makeFromAnm2(entry.anm2, entry.anim, entry.frame) }
    end
    if entry.gfx then
        return { spr = makeFromPng(entry.gfx, entry.size) }
    end
    if entry.trinket then
        local cfg = Isaac.GetItemConfig():GetTrinket(entry.trinket)
        if not cfg then return nil end
        return { spr = makeFromPng(cfg.GfxFileName), cfg = cfg }
    end
    if entry.id then
        local cfg = Isaac.GetItemConfig():GetCollectible(entry.id)
        if not cfg then return nil end
        return { spr = makeFromPng(cfg.GfxFileName), cfg = cfg }
    end
    return nil
end

local function keyOf(entry)
    if entry.anm2 then return "a:" .. entry.anm2 .. ":" .. (entry.anim or "") .. ":" .. (entry.frame or 0) end
    if entry.gfx then return "g:" .. entry.gfx .. ":" .. (entry.size or 32) end
    if entry.trinket then return "markType:" .. entry.trinket end
    if entry.id then return "c:" .. entry.id end
    return nil
end

local MARK_GROUPS = {
    all = {
        CompletionType.MOMS_HEART,
        CompletionType.ISAAC,
        CompletionType.SATAN,
        CompletionType.BOSS_RUSH,
        CompletionType.BLUE_BABY,
        CompletionType.LAMB,
        CompletionType.MEGA_SATAN,
        CompletionType.ULTRA_GREED,
        CompletionType.HUSH,
        CompletionType.ULTRA_GREEDIER,
        CompletionType.DELIRIUM,
        CompletionType.MOTHER,
        CompletionType.BEAST,
    },
    tainted_four = {
        CompletionType.ISAAC,
        CompletionType.SATAN,
        CompletionType.BLUE_BABY,
        CompletionType.LAMB,
    },
    tainted_duo = {
        CompletionType.BOSS_RUSH,
        CompletionType.HUSH,
    },
}

local function checkMark(playerType, mark)
    local markType = type(mark)
    if markType == "number" then
        return (Isaac.GetCompletionMark(playerType, mark) or 0) >= 1
    end

    local group = (markType == "string" and MARK_GROUPS[mark]) or (markType == "table" and mark)
    if not group or #group == 0 then
        Isaac.DebugString("[URR] unknown mark: " .. tostring(mark))
        return false
    end

    for _, m in ipairs(group) do
        if type(m) ~= "number" or (Isaac.GetCompletionMark(playerType, m) or 0) < 1 then
            return false
        end
    end
    return true
end

function Icons.draw(entries, origin, showCheckmarks, settings, playerType)
    for _, entry in ipairs(entries) do
        local key = keyOf(entry)
        if key then
            local icon = cache[key]
            if icon == nil then
                icon = build(entry) or false
                cache[key] = icon
            end

            local visible = not entry.hidden
            if visible and entry.setting and settings then
                visible = settings[entry.setting] == true
            end

            if icon and visible then
                
                local n = state[entry]
                local unlocked = false
                if n == nil or n.ver ~= version then
                    if entry.achievement then
                        unlocked = Isaac.GetPersistentGameData():Unlocked(entry.achievement) --via achievements.xml
                    elseif icon.cfg and icon.cfg.AchievementID and icon.cfg.AchievementID > 0 then
                        unlocked = Isaac.GetPersistentGameData():Unlocked(icon.cfg.AchievementID) --check if item is available to spawn
                    elseif entry.isUnlocked then
                        unlocked = entry.isUnlocked() --custom unlocked, currently unused
                    end
                    if not unlocked and entry.mark and playerType then
                        unlocked = checkMark(playerType, entry.mark) --fallback to marks if all of the above return false
                    end

                    state[entry] = { value = unlocked, ver = version }
                    else unlocked = n.value end

                local style = UNLOCKED_STYLES[settings and settings.fadeStyle] or UNLOCKED_STYLES.black
                if not (unlocked and style.hide) then

                local a = (entry.alpha and settings and tonumber(settings[entry.alpha])) or 1
                if a > 0 then
                local s = entry.scale or 1
                local pos = origin + entry.pos
                icon.spr.Scale = Vector(s, s)
                icon.spr.Rotation = entry.rot or 0
                
                -- shadow
                if not entry.noShadow then
                    icon.spr.Color = (a < 1) and Color(0, 0, 0, 0.35 * a) or SHADOW_COLOR
                    icon.spr:Render(pos + SHADOW_OFFSET)
                end

                --outline
                if a < 1 then
                    local out = Color(1, 1, 1, 0.2 * a)
                    out:SetColorize(1, 1, 1, 1)
                    icon.spr.Color = out
                else
                    icon.spr.Color = OUTLINE_COLOR
                end
                local o = 0.5 -- outline thickness
                for _, off in ipairs(OUTLINE_OFFSETS) do icon.spr:Render(pos + off) end

                --fading out
                local c
                if unlocked then
                    if a < 1 then
                        c = Color(style.r, style.g, style.b, style.a * a)
                        if style.colorize then
                            c:SetColorize(style.colorize[1], style.colorize[2], style.colorize[3], style.colorize[4])
                        end
                    else
                        c = style.color
                    end
                else
                    c = (a < 1) and Color(LOCKED_COLOR.R, LOCKED_COLOR.G, LOCKED_COLOR.B, LOCKED_COLOR.A * a) or LOCKED_COLOR
                end
                icon.spr.Color = c
                icon.spr:Render(pos)

                --checkmarks
                if unlocked and showCheckmarks then
                    check = check or makeFromPng("gfx/ui/unlocks reminder/icons/urdoneit.png")
                    check.Scale = CHECK_SCALE
                    check.Color = (a < 1) and Color(1, 1, 1, 0.7 * a) or CHECK_COLOR
                    check:Render(pos)
                end
            end
            end
            end
        end
    end
end
 
return Icons