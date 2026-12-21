function updateDrydock()
	local drydockFlag = Tracker:FindObjectForCode("drydock")
	local airBoatFlag = Tracker:FindObjectForCode("airBoat")

	local freeAirshipFlag = Tracker:FindObjectForCode("freeAirship")
	local removeFloaterFlag = Tracker:FindObjectForCode("removeFloater")

	local gaiaMountainFlag = Tracker:FindObjectForCode("gaiaMountain")
	local lefeinBridgeFlag = Tracker:FindObjectForCode("lefeinBridge")
	local openProgressionFlag = Tracker:FindObjectForCode("openProgression")
	local melmondRiverFlag = Tracker:FindObjectForCode("melmondRiver")
	local hwyOrdealsFlag = Tracker:FindObjectForCode("hwyOrdeals")
	local landBridgeFlag = Tracker:FindObjectForCode("landBridge")


		if (airBoatFlag.CurrentStage == 1) and (lefeinBridgeFlag.CurrentStage == 1) and (gaiaMountainFlag.CurrentStage == 1) then
			drydockFlag.IgnoreUserInput = false
			debugLog("Condition 1 for Drydock met")
		elseif (airBoatFlag.CurrentStage == 0) and ((removeFloaterFlag.CurrentStage > 0) or (freeAirshipFlag.CurrentStage == 1)) then
			drydockFlag.IgnoreUserInput = false
			debugLog("Condition 2 for Drydock met")
		elseif (openProgressionFlag.CurrentStage > 0) and (melmondRiverFlag.CurrentStage == 1) and (hwyOrdealsFlag.CurrentStage == 1) 
				and (landBridgeFlag.CurrentStage == 1) and (gaiaMountainFlag.CurrentStage == 1) then
			drydockFlag.IgnoreUserInput = false
			debugLog("Condition 3 for Drydock met")
		else
			drydockFlag.CurrentStage = 0
			drydockFlag.IgnoreUserInput = true
			debugLog("No Drydock conditions met")
		end
end


ScriptHost:AddWatchForCode("drydockWatch", "drydock", updateDrydock)
ScriptHost:AddWatchForCode("airBoatWatch", "airBoat", updateDrydock)

ScriptHost:AddWatchForCode("freeAirshipWatch", "freeAirship", updateDrydock)
ScriptHost:AddWatchForCode("removeFloaterWatch", "removeFloater", updateDrydock)

ScriptHost:AddWatchForCode("gaiaMountainWatch", "gaiaMountain", updateDrydock)
ScriptHost:AddWatchForCode("lefeinBridgeWatch", "lefeinBridge", updateDrydock)
ScriptHost:AddWatchForCode("openProgressionWatch", "openProgression", updateDrydock)
ScriptHost:AddWatchForCode("melmondRiverWatch", "melmondRiver", updateDrydock)
ScriptHost:AddWatchForCode("hwyOrdealsWatch", "hwyOrdeals", updateDrydock)
ScriptHost:AddWatchForCode("landBridgeWatch", "landBridge", updateDrydock)

updateDrydock()