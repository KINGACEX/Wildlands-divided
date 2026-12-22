# WILDLANDS: DIVIDED

An open-world multiplayer faction-warfare, survival and strategy game for Roblox.

**Status:** Pre-production and foundation scaffold  
**Platform:** Roblox Studio / Luau  
**Target devices:** Mobile, PC, tablet and supported consoles  
**Target server population:** 30–50 players

## Vision
Two rival factions compete across a connected wilderness of Arctic mountains, a contested frontier and dense forest. Players contribute through territory control, squads, engineering, support roles, reconnaissance and campaign objectives. Each server hosts an independent campaign.

## Factions

| Faction | Homeland | Palette | Motto |
|---|---|---|---|
| Frostguard | Arctic | White, navy, silver | The cold never conquers us. |
| Verdant | Forest | Green, brown, black | From the wild, we rise. |

Neither faction is inherently villainous.

## Documentation
- [Game Design Document](docs/GAME_DESIGN_DOCUMENT.md)
- [World Blueprint](docs/WORLD_BLUEPRINT.md)
- [World Blueprint v5 — Map and Navigation UI](docs/WORLD_BLUEPRINT_V5_MAP_UI.md)
- [Headless Testing with rbx-headless](docs/HEADLESS_TESTING.md)
- [Roblox Studio and Rojo G0 Validation Runbook](docs/STUDIO_ROJO_VALIDATION_RUNBOOK.md)
- [Campaign System](docs/CAMPAIGN_SYSTEM.md)
- [Economy and Monetisation](docs/ECONOMY_MONETIZATION.md)
- [Technical Architecture](docs/TECHNICAL_ARCHITECTURE.md)
- [Phase 1 Foundation](docs/PHASE_1_FOUNDATION.md)
- [Development Roadmap](docs/ROADMAP.md)
- [Decisions and Status Register](docs/DECISIONS_AND_STATUS.md)

## Status language
- **ESTABLISHED:** Explicitly selected foundational direction.
- **APPROVED IN PRINCIPLE:** Direction accepted; details remain open.
- **PROPOSED:** Awaiting approval or validation.
- **UNKNOWN:** Not decided or validated.
- **BLOCKED:** Dependency unresolved.
- **COMPLETED:** Implemented and verified with evidence.

## Development principles
1. Server-authoritative gameplay and campaign outcomes.
2. Fair strategic opportunities for both factions.
3. Mobile-first performance with PC support.
4. Teamwork without forced player behaviour.
5. Permanent progression separate from campaign resources.
6. Transparent, non-pay-to-win monetisation.
7. Validate greybox gameplay before visual production.
8. Never mark a feature complete without implementation evidence.

## Current implementation status
The dev/phase-1-foundation branch contains the initial Rojo/Luau scaffold and a documented Studio/Rojo validation procedure. On the latest verified foundation commit `4675305767d634aebd16f398910b3b4ab038c914`, both the project-structure workflow (run `51123342502`) and four-client headless foundation workflow (run `51123342518`) completed successfully. These are repository/simulator checks only, not Roblox Studio or live-device validation. Studio sync, runtime behaviour in Studio, live multiplayer faction assignment, campaign transitions, terrain, streaming and real-device performance still require validation. The project remains a pre-production foundation scaffold, not a playable game.
