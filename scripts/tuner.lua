--[[ debug tool for changing the unlocks position (does not save on reload! so only used for faster aligning for data.lua or modded)
F10         turn the mode on/off
N           next unlock
J I K L     move the unlock (+1px or +5px w/leftshift)
U O         change the scale (can look messy)
P           write the coordinates for the character into log.txt    
]]

local Tuner = {}

local enabled = false
local sel = 1

-- log
local function describe(e)
    if e.id then return "id=" .. e.id end
    if e.trinket then return "trinket=" .. e.trinket end
    if e.gfx then return "gfx=" .. e.gfx end
    return "?"
end

local function round2(x)
    return math.floor(x * 100 + 0.5) / 100
end

function Tuner.update(list)
    if Input.IsButtonTriggered(Keyboard.KEY_F10, 0) then
        enabled = not enabled
        for _, e in ipairs(list) do e.hidden = false end
        Isaac.DebugString("[UR TUNE] enabled = " .. tostring(enabled))
    end
    if not enabled or #list == 0 then return end

    if sel > #list then sel = 1 end
    local e = list[sel]

    local step = Input.IsButtonPressed(Keyboard.KEY_LEFT_SHIFT, 0) and 5 or 1

    if Input.IsButtonTriggered(Keyboard.KEY_N, 0) then
        e.hidden = false
        sel = sel % #list + 1
        e = list[sel]
    end

    if Input.IsButtonTriggered(Keyboard.KEY_J, 0) then e.pos = e.pos + Vector(-step, 0) end
    if Input.IsButtonTriggered(Keyboard.KEY_L, 0) then e.pos = e.pos + Vector(step, 0) end
    if Input.IsButtonTriggered(Keyboard.KEY_I, 0) then e.pos = e.pos + Vector(0, -step) end
    if Input.IsButtonTriggered(Keyboard.KEY_K, 0) then e.pos = e.pos + Vector(0, step) end

    local s = e.scale or 1
    if Input.IsButtonTriggered(Keyboard.KEY_U, 0) then s = math.max(0.1, s - 0.05) end
    if Input.IsButtonTriggered(Keyboard.KEY_O, 0) then s = s + 0.05 end
    e.scale = round2(s)

    if Input.IsButtonTriggered(Keyboard.KEY_P, 0) then
        for i, x in ipairs(list) do
            Isaac.DebugString("[UR TUNE] #" .. i .. " (" .. describe(x) .. ") pos = Vector("
                .. x.pos.X .. ", " .. x.pos.Y .. "), scale = " .. (x.scale or 1))
        end
    end

    e.hidden = (Isaac.GetFrameCount() % 30) < 10
end

return Tuner