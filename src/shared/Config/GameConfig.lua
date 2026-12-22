--!strict
-- Shared, non-secret game configuration.

local GameConfig = {
	GameTitle = "WILDLANDS: DIVIDED",
	CampaignDurationSeconds = 90 * 60,
	MinimumCampaignDurationSeconds = 60 * 60,
	MaximumCampaignDurationSeconds = 120 * 60,
	TargetMinimumPlayers = 30,
	TargetMaximumPlayers = 50,
}

return table.freeze(GameConfig)
