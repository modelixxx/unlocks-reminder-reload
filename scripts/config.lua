local Menu = {}

local MENU_ID = "URRMenu"
local ELEM_ID = "URRElem"
local TAB_ID = "URRWindow"

local CHECKBOX_CHECKMARKS_ID = "showCheckmarks"
local CHECKBOX_GREEDUNLOCKS_ID = "showGreedUnlocks"
local CHECKBOX_UNLOCKS_ID = "showUnlocks" --debug
local CHECKBOX_MARKS_ID = "showMarks"
local CHECKBOX_NAMES_ID = "showNames"
local CHECKBOX_SHAREDUNLOCKS_ID = "showCounters"
local CHECKBOX_DAILYSUNLOCKS_ID = "showDailys"
local SLIDER_MARKS_ALPHA = "marksOpacity"
local SLIDER_NAMES_ALPHA = "namesOpacity"

function Menu.init(settings, onChange)
    if ImGui.ElementExists(MENU_ID) then
        ImGui.RemoveMenu(MENU_ID)
     end

    ImGui.CreateMenu(MENU_ID, "Unlocks Reminder Reload")
    ImGui.AddElement(MENU_ID, ELEM_ID, ImGuiElement.MenuItem, "Config")
    ImGui.CreateWindow(TAB_ID, "Unlocks Reminder Reload Config")
    ImGui.LinkWindowToElement(TAB_ID, ELEM_ID)

    ImGui.AddCheckbox(TAB_ID, CHECKBOX_MARKS_ID, "Show marks hint", function (newVal)
        settings.showMarks = newVal
        onChange()
    end, settings.showMarks)
    ImGui.SetHelpmarker(CHECKBOX_MARKS_ID, "Toggle the visibility of destination marks hints.")
    ImGui.AddCheckbox(TAB_ID, CHECKBOX_NAMES_ID, "Show unlock names", function (newVal)
        settings.showNames = newVal
        onChange()
    end, settings.showNames)
    ImGui.SetHelpmarker(CHECKBOX_NAMES_ID, "Toggle the visibility of some unlocks names (cards and other misc).")

    ImGui.AddSliderFloat(TAB_ID, SLIDER_MARKS_ALPHA, "Marks opacity", function(newVal)
        settings.marksAlpha = newVal
        onChange()
    end, settings.marksAlpha, 0, 1, "%.2f")
    ImGui.SetHelpmarker(SLIDER_MARKS_ALPHA, "Opacity of destination marks hints")
    ImGui.AddSliderFloat(TAB_ID, SLIDER_NAMES_ALPHA, "Unlock names opacity", function(newVal)
        settings.namesAlpha = newVal
        onChange()
    end, settings.namesAlpha, 0, 1, "%.2f")
    ImGui.SetHelpmarker(SLIDER_NAMES_ALPHA, "Opacity of unlock names (cards and other misc)")


    ImGui.AddCheckbox(TAB_ID, CHECKBOX_GREEDUNLOCKS_ID, "Show Greed mode machine unlocks", function (newVal)
        settings.showGreedUnlocks = newVal
        onChange()
    end, settings.showGreedUnlocks)
    ImGui.SetHelpmarker(CHECKBOX_GREEDUNLOCKS_ID, "Toggle the visibility of greed machine unlocks when it's chosen as difficulty.")

    ImGui.AddCheckbox(TAB_ID, CHECKBOX_CHECKMARKS_ID, "Show checkmark on completed unlocks", function (newVal)
        settings.showCheckmarks = newVal
        onChange()
    end, settings.showCheckmarks)
    ImGui.SetHelpmarker(CHECKBOX_CHECKMARKS_ID, "Toggle the visibility of checkmarks on obtained unlocks.")

    ImGui.AddCheckbox(TAB_ID, CHECKBOX_SHAREDUNLOCKS_ID, "Show counters for global unlocks", function (newVal)
        settings.showCounters = newVal
        onChange()
    end, settings.showCounters)
    ImGui.SetHelpmarker(CHECKBOX_SHAREDUNLOCKS_ID, "Toggle the visibility of Mega Blast, Mega Mush, and Death Certificate counters.")

    ImGui.AddCheckbox(TAB_ID, CHECKBOX_DAILYSUNLOCKS_ID, "Show counters for daily run unlocks", function (newVal)
        settings.showDailys = newVal
        onChange()
    end, settings.showDailys)
    ImGui.SetHelpmarker(CHECKBOX_DAILYSUNLOCKS_ID, "Toggle the visibility of daily run counters on main menu.")

    --[[ImGui.AddCheckbox(TAB_ID, CHECKBOX_UNLOCKS_ID, "Show unlocks (legacy, debug)", function (newVal)
        settings.showUnlocks = newVal
        onChange()  
    end, settings.showUnlocks) ]]
end

return Menu
