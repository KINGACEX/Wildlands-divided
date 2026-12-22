--!strict

export type FactionDefinition = {
	Id: string,
	DisplayName: string,
	HeadquartersName: string,
	Motto: string,
	TeamColorName: string,
}

local FactionConfig: { [string]: FactionDefinition } = {
	Frostguard = {
		Id = "Frostguard",
		DisplayName = "Frostguard",
		HeadquartersName = "Frosthold",
		Motto = "The cold never conquers us.",
		TeamColorName = "White",
	},
	Verdant = {
		Id = "Verdant",
		DisplayName = "Verdant",
		HeadquartersName = "Evergreen",
		Motto = "From the wild, we rise.",
		TeamColorName = "Forest green",
	},
}

return table.freeze(FactionConfig)
