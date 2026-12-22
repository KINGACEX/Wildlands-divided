--!strict
-- Server entry point. Services initialise before any service starts.

local ServicesFolder = script.Parent:WaitForChild("Services")

local serviceNames = {
	"FactionService",
	"CampaignService",
	"TerritoryService",
}

local services = {}

for _, serviceName in serviceNames do
	local serviceModule = ServicesFolder:WaitForChild(serviceName)
	local service = require(serviceModule)
	table.insert(services, service)
end

for _, service in services do
	if service.Init then
		service:Init()
	end
end

for _, service in services do
	if service.Start then
		service:Start()
	end
end

print("[WILDLANDS: DIVIDED] Server foundation initialised.")
