local Tests = {}

-- layers id
function Tests.dumpLayers(mod)
    local dumped2 = false
mod:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, function()
    if dumped2 then return end
    dumped2 = true
    local spr = CharacterMenu.GetBigCharPageSprite()
    for i = 0, spr:GetLayerCount() - 1 do
        local l = spr:GetLayer(i)
        Isaac.DebugString("[UR DEV] i=" .. i .. (l and (" name=" .. tostring(l:GetName()) .. " id="
            .. tostring(l:GetLayerID()) .. " sheet=" .. tostring(l:GetSpritesheetPath())) or " nil"))
    end
end)
    end

return Tests