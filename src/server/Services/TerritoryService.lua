--!strict
-- Initial territory registry. Capture mechanics are intentionally not enabled yet.

local TerritoryService = {}
TerritoryService.__index = TerritoryService

local TERRITORY_IDS = {
	"TheCrossroads",
	"Ironvale",
	"EchoResearch",
	"Riverbend",
	"GlacierPass",
}

local territories: { [string]: { Id: string, Owner: string, State: string } } = {}

function TerritoryService:Init()
	for _, territoryId in TERRITORY_IDS do
		territories[territoryId] = {
			Id = territoryId,
			Owner = "Neutral",
			State = "Neutral",
		}
	end
end

function TerritoryService:GetTerritories()
	local snapshot = {}
	for territoryId, territory in territories do
		snapshot[territoryId] = {
			Id = territory.Id,
			Owner = territory.Owner,
			State = territory.State,
		}
	end
	return snapshot
end

return setmetatable({}, TerritoryService)
