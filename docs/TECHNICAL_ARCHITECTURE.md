# WILDLANDS: DIVIDED — Technical Architecture

**Status:** Proposed; not implemented. Engine: Roblox Studio; language: Luau.

## Principles
Server-authoritative campaign and gameplay; client for input/presentation; validate remotes; separate persistent profile from temporary campaign state; idempotent rewards and receipts; small testable modules; mobile-first profiling.

## Proposed project hierarchy
```text
ReplicatedStorage/
  Shared/Config/
  Shared/Types/
  Shared/Constants/
  Shared/Utility/
  Remotes/Campaign/
  Remotes/Territory/
  Remotes/Squad/
  Remotes/Player/
  Remotes/UI/
ServerScriptService/
  Server/Bootstrap.server.lua
  Server/Services/
    CampaignService.lua
    FactionService.lua
    TerritoryService.lua
    ElectionService.lua
    SquadService.lua
    ResourceService.lua
    InfrastructureService.lua
    IntelligenceService.lua
    SpawnService.lua
    LifeService.lua
    ScoringService.lua
    ChronicleService.lua
    PersistenceService.lua
    MonetizationService.lua
    WeatherService.lua
ServerStorage/Assets/{Maps,Buildings,NPCs,Equipment}
StarterPlayer/StarterPlayerScripts/Client/Controllers/
  InputController.lua
  HUDController.lua
  MapController.lua
  CampaignController.lua
  SquadController.lua
  SettingsController.lua
StarterGui/{MainMenu,HUD,TacticalMap,CampaignDashboard,ElectionUI,SquadUI,SettingsUI}
Workspace/World/{Terrain,Regions,Headquarters,Territories,Routes,Landmarks}
```

## Service responsibilities
- CampaignService: lifecycle, timestamps and IDs.
- FactionService: assignment and population balance.
- TerritoryService: objectives, ownership and capture.
- ElectionService: nominations, eligibility, voting and ties.
- SquadService: squads, leaders and membership.
- ResourceService: campaign resources and spending.
- InfrastructureService: facility state, construction and upgrades.
- IntelligenceService: mission visibility and permissions.
- SpawnService/LifeService: deployment, lives and reserve state.
- ScoringService: server-calculated scores.
- ChronicleService: campaign history.
- PersistenceService: durable data, retries and recovery.
- MonetizationService: receipt validation and once-only entitlements.

## Data separation
Persistent profile: user ID, rank/XP, achievements, cosmetics, specialisation experience, lifetime statistics and Chronicle references.
Campaign: campaign ID, faction, captain/squad state, territory ownership, objectives, resources, lives and score.
Do not persist high-frequency transient combat state without a justified need.

## Roblox services
Potential use: DataStoreService for durable profiles/history; MemoryStoreService for temporary coordination; MessagingService for cross-server announcements; CollectionService for tags; PhysicsService for collision groups; MarketplaceService for purchase prompts/receipt processing; Workspace streaming for large-world loading. Check current Roblox docs before implementation.

## Security
Never trust client-supplied territory ownership, resources, score, campaign lives or purchase claims. Validate squad permissions, election eligibility, objectives, spawn conditions and product IDs on the server. Rate-limit sensitive remotes, reject malformed payloads and avoid sending restricted intelligence to clients.

## Performance
Tune instance streaming; reuse assets; limit physics and scripts; avoid excessive per-frame server loops; use event-driven updates; profile memory, network and frame time; test lower-end Android and PC; budget NPCs.

## Testing
Test faction balancing, elections, squad membership, territory capture, resource spending, spawn/lives, campaign transitions, persistence recovery and receipt idempotency. Include late joining, departures, server shutdown and high activity.

No Roblox implementation has been created by this documentation setup.