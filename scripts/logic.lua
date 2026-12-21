function canBreakOrb()
	local hasEarthOrb = Tracker:FindObjectForCode("earthorb").CurrentStage > 0
	local hasFireOrb = Tracker:FindObjectForCode("fireorb").CurrentStage > 0
	local hasWaterOrb = Tracker:FindObjectForCode("waterorb").CurrentStage > 0
	local hasAirOrb = Tracker:FindObjectForCode("airorb").CurrentStage > 0
	if IS_SHARD_HUNT then
		return hasEnoughShards()
	else
		return hasEarthOrb and hasFireOrb and hasWaterOrb and hasAirOrb
	end
end

function hasEnoughShards()
		local shardCountItem = Tracker:FindObjectForCode("shards")
		local shardCountMax = Tracker:FindObjectForCode("shardsRequired")
		local goalShardCount = shardCountMax.CurrentStage + 16
		if shardCountItem.CurrentStage >= goalShardCount then
			return 1
		else
			return 0
		end
end