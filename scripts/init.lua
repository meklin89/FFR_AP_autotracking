function debugLog(message)
	print(string.format("[DEBUG] %s", message))
end

--  Load configuration options up front
ScriptHost:LoadScript("scripts/settings.lua")
print("Starting up scipts")

-- Get the variant and set some flags for use later
local variant = Tracker.ActiveVariantUID
IS_ITEMS_ONLY = variant:find("NoMap")
IS_SHARD_HUNT = variant:find("shardHunt")

print("Tracker Variant: ", variant)

-- Add Logic
ScriptHost:LoadScript("scripts/logic.lua")

-- Add Items
Tracker:AddItems("items/items.json")
Tracker:AddItems("items/hosted_items.json")
Tracker:AddItems("items/flags.json")

-- Shard Hunt Variants
if IS_SHARD_HUNT then
	Tracker:AddItems("items/shards.json")
	local shardsRequired = Tracker:FindObjectForCode("shardsRequired")
	shardsRequired.CurrentStage = 8
	ScriptHost:LoadScript("scripts/misc/update_shards_via_orbs.lua")
end

-- Items Only Variants
if not IS_ITEMS_ONLY then
	-- Add Maps
	Tracker:AddMaps("maps/maps.json")
	-- Add Locations
	ScriptHost:LoadScript("scripts/loadLocations.lua")
	-- Add Misc Scripts
	ScriptHost:LoadScript("scripts/misc/update_cardia_boxes.lua")
	ScriptHost:LoadScript("scripts/misc/shop_item_locations_clear.lua")
	ScriptHost:LoadScript("scripts/misc/drydock.lua")
end

-- Add Layouts
Tracker:AddLayouts("layouts/items.json")
Tracker:AddLayouts("layouts/tracker.json")
Tracker:AddLayouts("layouts/broadcast.json")

ScriptHost:LoadScript("scripts/misc/defaultFlags.lua")

-- AutoTracking for Poptracker
if PopVersion and PopVersion>="0.18.0" then
	ScriptHost:LoadScript("scripts/autotracking.lua")
end
