---@meta

---@class (exact) URRUnlockEntry
---@field item? string Exact item name from items.xml (passive or active)
---@field trinket? string Exact trinket name from items.xml
---@field gfx? string Sprite path starting from resources/
---@field size? 32|64|128 PNG template size (default: 32)
---@field achievement? string Achievement name from achievements.xml
---@field mark? CompletionType|CompletionType[]|"all"|"tainted_four"|"tainted_duo" Fallback mark check when no achievement is tied
---@field isUnlocked? fun(): boolean Custom unlock check callback
---@field pos Vector Offset relative to the character sheet
---@field scale? number Icon scale (0.5 / 1.0 look sharpest)
---@field rot? number Rotation in degrees (default: 0)

---@class (exact) URRCharacterPack
---@field mod? string Optional global variable name check
---@field playerType? PlayerType|integer Direct PlayerType (alternative to character)
---@field character? string Exact character name from players.xml
---@field tainted? boolean True for tainted character
---@field append? boolean Append entries instead of replacing existing ones
---@field entries URRUnlockEntry[]

---@class UnlocksReminderShared
---@field GENERIC_MARKS URRUnlockEntry
---@field GENERIC_MARKS_TAINTED URRUnlockEntry
---@field GENERIC_FULL URRUnlockEntry

---@class UnlocksReminderAPI
---@field VERSION integer
---@field Shared UnlocksReminderShared
UnlocksReminderAPI = {}

---@param pack URRCharacterPack
function UnlocksReminderAPI.AddPack(pack) end