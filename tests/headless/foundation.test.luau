--!strict
-- Integration smoke test for rbx-headless 0.6.1.
-- Run with: rbx-headless --play -p . --players 4 --strict --json tests/headless/foundation.test.luau

task.wait(0.25)

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local players = Players:GetPlayers()
assert(#players == 4, "Expected four simulated players; got " .. tostring(#players))

local frostguard = Teams:FindFirstChild("Frostguard")
local verdant = Teams:FindFirstChild("Verdant")
assert(frostguard and frostguard:IsA("Team"), "Frostguard team was not created")
assert(verdant and verdant:IsA("Team"), "Verdant team was not created")
assert(not frostguard.AutoAssignable, "Frostguard must not use Roblox automatic assignment")
assert(not verdant.AutoAssignable, "Verdant must not use Roblox automatic assignment")

local counts = { Frostguard = 0, Verdant = 0 }
for _, player in players do
	assert(player.Team ~= nil, player.Name .. " has no faction team")
	local factionId = player:GetAttribute("FactionId")
	assert(factionId == "Frostguard" or factionId == "Verdant", player.Name .. " has an invalid FactionId")
	assert(player.Team.Name == factionId, player.Name .. " Team and FactionId disagree")
	counts[factionId] += 1
end

assert(math.abs(counts.Frostguard - counts.Verdant) <= 1, "Faction populations are not balanced")

-- A valid preassigned Team must also receive its matching replicated attribute.
local factionService = require(ServerScriptService.Server.Services.FactionService)
local existingPlayer = players[1]
existingPlayer:SetAttribute("FactionId", nil)
local existingFaction = factionService:AssignPlayer(existingPlayer)
assert(existingPlayer.Team and existingPlayer.Team.Name == existingFaction, "Existing faction assignment changed unexpectedly")
assert(existingPlayer:GetAttribute("FactionId") == existingFaction, "Preassigned Team did not restore FactionId attribute")

local gameConfig = require(ReplicatedStorage.Shared.Config.GameConfig)
assert(gameConfig.GameTitle == "WILDLANDS: DIVIDED", "Incorrect game title")
assert(gameConfig.CampaignDurationSeconds == 90 * 60, "Default campaign duration must be 90 minutes")
assert(gameConfig.TargetMinimumPlayers == 30 and gameConfig.TargetMaximumPlayers == 50, "Incorrect target server population")

local factionConfig = require(ReplicatedStorage.Shared.Config.FactionConfig)
assert(factionConfig.Frostguard.HeadquartersName == "Frosthold", "Frostguard HQ configuration mismatch")
assert(factionConfig.Verdant.HeadquartersName == "Evergreen", "Verdant HQ configuration mismatch")

local server = ServerScriptService:WaitForChild("Server")
local territoryService = require(server.Services.TerritoryService)
local territories = territoryService:GetTerritories()
local expectedTerritories = {
	"TheCrossroads",
	"Ironvale",
	"EchoResearch",
	"Riverbend",
	"GlacierPass",
}
for _, territoryId in expectedTerritories do
	local territory = territories[territoryId]
	assert(territory ~= nil, "Missing territory: " .. territoryId)
	assert(territory.Owner == "Neutral" and territory.State == "Neutral", "Initial territory must be neutral: " .. territoryId)
end

local campaignService = require(server.Services.CampaignService)
local campaign = campaignService:GetSnapshot()
assert(campaign ~= nil, "Campaign did not start")
assert(campaign.Status == "Active", "New campaign should be active")
assert(campaign.DurationSeconds == 90 * 60, "Campaign snapshot duration mismatch")
assert(campaign.PhaseId == "Mobilisation", "Campaign should begin in Mobilisation")

for _, player in players do
	local clientState = headless.client(player, [[
		local player = game:GetService("Players").LocalPlayer
		assert(player ~= nil, "LocalPlayer is unavailable")
		assert(player.Team ~= nil, "Faction team did not replicate to client")
		assert(player:GetAttribute("FactionId") == player.Team.Name, "Faction attribute did not replicate")
		return true
	]])
	assert(clientState == true, "Client faction state failed for " .. player.Name)
end

print("[WILDLANDS: DIVIDED] Headless foundation smoke test passed.")
