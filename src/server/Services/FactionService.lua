--!strict
-- Assigns players to the currently smaller faction.
-- Assignment is server-authoritative; clients cannot choose their own faction.

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FactionConfig = require(ReplicatedStorage.Shared.Config.FactionConfig)

local FactionService = {}
FactionService.__index = FactionService

local teamByFaction: { [string]: Team } = {}
local started = false

local function ensureTeam(factionId: string, definition)
	local existing = Teams:FindFirstChild(factionId)
	if existing and existing:IsA("Team") then
		teamByFaction[factionId] = existing
		existing.AutoAssignable = false
		return existing
	end

	local team = Instance.new("Team")
	team.Name = factionId
	team.TeamColor = BrickColor.new(definition.TeamColorName)
	team.AutoAssignable = false
	team.Parent = Teams
	teamByFaction[factionId] = team
	return team
end

local function getCounts(): { [string]: number }
	local counts = {
		Frostguard = 0,
		Verdant = 0,
	}

	for _, player in Players:GetPlayers() do
		if player.Team and counts[player.Team.Name] ~= nil then
			counts[player.Team.Name] += 1
		end
	end

	return counts
end

local function chooseFaction(player: Player): string
	local counts = getCounts()

	if counts.Frostguard < counts.Verdant then
		return "Frostguard"
	elseif counts.Verdant < counts.Frostguard then
		return "Verdant"
	end

	-- Stable tie-breaker avoids repeatedly favouring one faction.
	return if player.UserId % 2 == 0 then "Frostguard" else "Verdant"
end

function FactionService:AssignPlayer(player: Player): string
	if player.Team and teamByFaction[player.Team.Name] then
		-- Keep the replicated attribute consistent with an already-valid Team.
		player:SetAttribute("FactionId", player.Team.Name)
		return player.Team.Name
	end

	local factionId = chooseFaction(player)
	local team = teamByFaction[factionId]
	assert(team, "Faction team was not initialised")
	player.Team = team
	player:SetAttribute("FactionId", factionId)
	return factionId
end

function FactionService:GetCounts()
	return getCounts()
end

function FactionService:Init()
	for factionId, definition in FactionConfig do
		ensureTeam(factionId, definition)
	end
end

function FactionService:Start()
	if started then
		return
	end
	started = true

	Players.PlayerAdded:Connect(function(player)
		self:AssignPlayer(player)
	end)

	for _, player in Players:GetPlayers() do
		self:AssignPlayer(player)
	end
end

return setmetatable({}, FactionService)
