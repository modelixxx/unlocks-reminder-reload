local json = require("json")

local Settings = {}

local DEFAULTS = {
    fadeStyle = "black",
    showCheckmarks = true,
    showGreedUnlocks = true,
    showUnlocks = false,
    showMarks = true,
    showNames = true,
    showCounters = true,
    showDailys = true,
    unlocksAlpha = 1.0,
    marksAlpha = 1.0,
    namesAlpha = 1.0,
    showMenuShadow = true
}

function Settings.load(mod)
    local s = {}
    for k, v in pairs(DEFAULTS) do
        s[k] = v
    end

    if mod:HasData() then
        local ok, data = pcall(json.decode, mod:LoadData())
        if ok and type(data) == "table" then
            for k, default in pairs(DEFAULTS) do
                if type(data[k]) == type(default) then
                    s[k] = data[k]
                end
            end
        end
    end
    return s
end

function Settings.save(mod, settings)
    mod:SaveData(json.encode(settings))
end

return Settings