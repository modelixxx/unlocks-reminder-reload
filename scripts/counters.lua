local Counters = {}


local CHARS = {
    PlayerType.PLAYER_ISAAC, PlayerType.PLAYER_MAGDALENE, PlayerType.PLAYER_CAIN, PlayerType.PLAYER_JUDAS, PlayerType.PLAYER_BLUEBABY, PlayerType.PLAYER_EVE, PlayerType.PLAYER_SAMSON, PlayerType.PLAYER_AZAZEL, PlayerType.PLAYER_LAZARUS, PlayerType.PLAYER_EDEN, PlayerType.PLAYER_THELOST, PlayerType.PLAYER_LILITH, PlayerType.PLAYER_KEEPER, PlayerType.PLAYER_THEFORGOTTEN, PlayerType.PLAYER_APOLLYON, PlayerType.PLAYER_BETHANY, PlayerType.PLAYER_JACOB   
}
local TAINTED_CHARS = {
    PlayerType.PLAYER_ISAAC_B, PlayerType.PLAYER_MAGDALENE_B, PlayerType.PLAYER_CAIN_B, PlayerType.PLAYER_JUDAS_B, PlayerType.PLAYER_BLUEBABY_B, PlayerType.PLAYER_EVE_B, PlayerType.PLAYER_SAMSON_B, PlayerType.PLAYER_AZAZEL_B, PlayerType.PLAYER_LAZARUS_B, PlayerType.PLAYER_EDEN_B, PlayerType.PLAYER_THELOST_B, PlayerType.PLAYER_LILITH_B, PlayerType.PLAYER_KEEPER_B, PlayerType.PLAYER_THEFORGOTTEN_B, PlayerType.PLAYER_APOLLYON_B, PlayerType.PLAYER_BETHANY_B, PlayerType.PLAYER_JACOB_B   
}
local ALL_CHARS = {}
for _, c in ipairs(CHARS) do ALL_CHARS[#ALL_CHARS + 1] = c end
for _, c in ipairs(TAINTED_CHARS) do ALL_CHARS[#ALL_CHARS + 1] = c end
local MARKS = {
    CompletionType.MOMS_HEART, CompletionType.ISAAC, CompletionType.SATAN, CompletionType.BOSS_RUSH, CompletionType.BLUE_BABY, CompletionType.LAMB, CompletionType.MEGA_SATAN, CompletionType.HUSH, CompletionType.ULTRA_GREEDIER, CompletionType.DELIRIUM, CompletionType.MOTHER, CompletionType.BEAST
}

local RESULTS = {}

local function counter(def)
    local count = 0
    for _, char in ipairs(def.chars) do
        for _, mark in ipairs(def.marks) do
            if (Isaac.GetCompletionMark(char, mark) or 0) >= def.minDiff then count = count + 1 end
        end
    end
    local req = #def.chars * #def.marks
    return count, req
end

function Counters.refresh()
    --global unlocks counter
    local COUNTERS = {
    megablast = { chars = CHARS, marks = { CompletionType.MEGA_SATAN }, minDiff = 1 },
    megamush = { chars = CHARS, marks = MARKS, minDiff = 2},
    deathcertificate = { chars = ALL_CHARS, marks = MARKS, minDiff = 2 }
}
    for name, def in pairs(COUNTERS) do
        local done, need = counter(def)
        RESULTS[name] = done .. "/" .. need
    end

    --dailys counter
    local DAILYS = {
    dailysWon = { done = Isaac.GetPersistentGameData():GetEventCounter(EventCounter.DAILYS_WON), need = 7 },
    dailysStreak = { done = Isaac.GetPersistentGameData():GetEventCounter(EventCounter.DAILYS_STREAK), need = 5 },
    dailysPlayed = { done = Isaac.GetPersistentGameData():GetEventCounter(EventCounter.DAILYS_PLAYED), need = 31 },
}
    for name, def in pairs(DAILYS) do
        RESULTS[name] = def.done .. "/" .. def.need
    end

    --greed machine counter
    RESULTS["greedMachine"] = "Machine: " .. Isaac.GetPersistentGameData():GetEventCounter(EventCounter.GREED_DONATION_MACHINE_COUNTER)
end
function Counters.get(name)
    return RESULTS[name] or "?"
end

return Counters