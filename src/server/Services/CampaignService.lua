--!strict
-- Minimal authoritative campaign clock. Persistence and elections are later phases.

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.Config.GameConfig)

local CampaignService = {}
CampaignService.__index = CampaignService

local PHASES = {
	{ Id = "Mobilisation", Duration = 10 * 60 },
	{ Id = "InitialExpansion", Duration = 15 * 60 },
	{ Id = "MainCampaign", Duration = 25 * 60 },
	{ Id = "Escalation", Duration = 15 * 60 },
	{ Id = "FinalPhase", Duration = 15 * 60 },
	{ Id = "Results", Duration = 10 * 60 },
}

local currentCampaign = nil
local started = false

local function createCampaign()
	return {
		Id = HttpService:GenerateGUID(false),
		StartedAt = os.time(),
		DurationSeconds = GameConfig.CampaignDurationSeconds,
		PhaseId = PHASES[1].Id,
		PhaseEndsAt = os.time() + PHASES[1].Duration,
		Status = "Active",
	}
end

local function updatePhase(campaign)
	local elapsed = os.time() - campaign.StartedAt
	local phaseElapsed = 0

	for _, phase in PHASES do
		phaseElapsed += phase.Duration
		if elapsed < phaseElapsed then
			campaign.PhaseId = phase.Id
			campaign.PhaseEndsAt = campaign.StartedAt + phaseElapsed
			return
		end
	end

	campaign.Status = "Complete"
end

function CampaignService:GetSnapshot()
	if not currentCampaign then
		return nil
	end

	updatePhase(currentCampaign)

	return {
		Id = currentCampaign.Id,
		StartedAt = currentCampaign.StartedAt,
		DurationSeconds = currentCampaign.DurationSeconds,
		PhaseId = currentCampaign.PhaseId,
		PhaseEndsAt = currentCampaign.PhaseEndsAt,
		Status = currentCampaign.Status,
	}
end

function CampaignService:Start()
	if started then
		return
	end
	started = true
	currentCampaign = createCampaign()

	task.spawn(function()
		while true do
			task.wait(5)
			if currentCampaign then
				updatePhase(currentCampaign)
				if currentCampaign.Status == "Complete" then
					currentCampaign = createCampaign()
				end
			end
		end
	end)
end

return setmetatable({}, CampaignService)
