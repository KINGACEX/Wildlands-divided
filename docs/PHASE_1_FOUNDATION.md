# Phase 1 — Roblox Foundation

**Branch:** `dev/phase-1-foundation`  
**Status:** Initial source scaffold committed; Studio runtime validation pending.

## Included
- Rojo project mapping in `default.project.json`.
- Shared game configuration.
- Shared faction definitions.
- Server bootstrap with two-stage service initialisation.
- Automatic smaller-team faction assignment.
- Basic authoritative campaign clock and phase transitions.
- Initial neutral registry for five contested territories.

## Important limitations
This is a foundation scaffold, not a playable game. It does not yet implement:
- Player character spawn locations or protected deployment.
- Elections, squads, combat, campaign scoring or capture objectives.
- DataStore persistence or server recovery.
- Client UI, minimap or mobile controls.
- Construction, resource economy, weather or NPCs.
- Purchase handling.

The campaign clock currently restarts a new in-memory campaign after the results phase. Campaign persistence and controlled server recovery are not implemented.

## Setup
1. Install Roblox Studio.
2. Install Rojo using its official documentation if using the included project mapping.
3. From the repository root, run `rojo serve`.
4. Connect the Rojo Studio plugin and sync the project.
5. Run a local server test with multiple clients.
6. Check Output for the foundation initialisation message and verify team assignment.

## Validation checklist
- [ ] Rojo project syncs without errors.
- [ ] Server bootstrap loads all service modules.
- [ ] Frostguard and Verdant teams are created.
- [ ] New players are assigned to the smaller faction.
- [ ] Existing players are assigned on service start.
- [ ] Campaign phase transitions follow configured durations.
- [ ] Five territories initialise as neutral.
- [ ] No errors appear in Studio Output.

Do not mark Phase 1 complete until these checks pass in Roblox Studio.