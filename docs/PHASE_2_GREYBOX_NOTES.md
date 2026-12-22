# WILDLANDS: DIVIDED — Phase 2 Greybox Notes

**Status:** Planning document; no world geometry implemented by this document.
**Branch:** `integration/phase-2-docs-on-foundation`
**Scope:** Read-only audit findings and proposed acceptance plan.

## 1. Verified baseline

The following files were fetched from `dev/phase-1-foundation` during the audit:

- `docs/WORLD_BLUEPRINT.md` — SHA `1a427a09bd9c162b5b7a00f025a8cec42737e5ef`
- `default.project.json` — SHA `881bb15d0bf83a2aa59971180815b1d4f40be158`
- `src/shared/Config/GameConfig.lua` — SHA `bcc0434ad096ba62a42d9704b765a2bc9662577b`
- `src/shared/Config/FactionConfig.lua` — SHA `b7c2725ad1ce7ef64130e9c12bed37f84314e4ba`
- `src/server/Services/TerritoryService.lua` — SHA `40e3a212a706ebbd8511b0a1cf3300cec4663170`
- `src/server/Services/CampaignService.lua` — SHA `81e81fac9d697417e7c99d1dc69b23451fd905fe`
- `tests/headless/foundation.test.luau` — SHA `e858afdff2e1d07afa6ce9b332ab554ad54b3a0a`

The repository blueprint states that terrain implementation is pending. TerritoryService currently registers five neutral territory records; capture mechanics are intentionally not enabled. CampaignService currently provides a minimal authoritative campaign clock and phase progression; persistence and elections are later work.

The project mapping mounts `src/shared` into ReplicatedStorage.Shared and `src/server` into ServerScriptService.Server. Existing configuration identifies a 90-minute campaign and a 30–50 player target, but this population target has not been performance-validated.

## 2. Spatial baseline — proposed, not validated

The existing blueprint proposes a connected 7,200 × 5,400-stud world:

| Location | X | Z |
|---|---:|---:|
| Frosthold | 3,600 | 700 |
| Glacier Pass | 3,600 | 1,700 |
| Ironvale | 2,300 | 2,600 |
| Echo Research | 4,800 | 2,600 |
| The Crossroads | 3,600 | 3,300 |
| Riverbend | 2,500 | 4,000 |
| Pinewatch (landmark proposal) | 4,800 | 4,000 |
| Evergreen | 3,600 | 4,900 |

Proposed north-to-south bands are Arctic Z=0–1,600; Frontier Z=1,600–3,900; Forest Z=3,900–5,400. The origin and coordinate convention are described in `docs/WORLD_BLUEPRINT.md`.

**Recommendation:** retain these as the first greybox hypothesis. Do not resize or recenter the world based only on intuition. Measure actual routes and revise only when traversal, faction access or device performance tests show a concrete issue.

## 3. Route and balance audit

Straight-line distances between proposed points are not equivalent to playable travel times. Terrain elevation, roads, rivers, visibility, collision, and safe alternate routes all affect traversal.

Measure at minimum:

- Headquarters to nearest contested territory for each faction.
- Headquarters to central Crossroads.
- Glacier Pass to Ironvale and Crossroads.
- Riverbend to Ironvale, Crossroads and Evergreen.
- Main route and at least one viable flank for every contested territory.
- Time from spawn protection boundary to first meaningful objective interaction.

Use identical movement assumptions and repeat each route in both directions. Record walking-only time first; do not assume future vehicles to justify excessive launch-map travel distances.

**Competitive parity:** Frosthold and Evergreen should provide equivalent core functions, protected deployment, route choice and strategic access. Their architecture, silhouettes and room arrangements may differ. Equivalent service availability does not require identical building shapes.

## 4. Proposed world organisation

Suggested hierarchy for the eventual Roblox world (subject to Studio and Rojo validation):

- Workspace
  - World
    - Regions
      - Arctic
      - Frontier
      - Forest
    - Headquarters
      - Frosthold
      - Evergreen
    - Territories
      - TheCrossroads
      - Ironvale
      - EchoResearch
      - Riverbend
      - GlacierPass
    - Routes
    - SpawnPoints
    - Landmarks

Use CollectionService tags or explicit server-owned metadata for territory bounds, spawn markers, protected areas and route landmarks. Keep gameplay authority in server services; map geometry must not become a client-trusted source of ownership or spawn eligibility.

Do not add this hierarchy to the live place until the actual Studio/Rojo workflow is confirmed.

## 5. Greyboxing sequence

### M1 — Blueprint and branch audit
- Confirm current branch head and latest Actions run.
- Re-read the world blueprint and relevant configuration at that exact commit.
- Record any branch drift before editing.

### M2 — Route spine and region volumes
- Create simple terrain/parts for the Arctic, Frontier and Forest.
- Establish roads, trails, river crossings, elevation changes and flank paths.
- Keep geometry simple and collision predictable.

### M3 — Headquarters shells
- Greybox Frosthold and Evergreen with equivalent gameplay services.
- Mark protected deployment boundaries and exits.
- Check that neither headquarters has a shorter or safer route that creates an unintended advantage.

### M4 — Territory shells
- Block all five territories with readable perimeter, objective centre, cover volumes and multiple approach lanes.
- Do not implement capture logic as part of geometry work.
- Ensure territory markers can later map cleanly to TerritoryService IDs.

### M5 — Traversal and device validation
- Measure walking times with the same avatar speed.
- Test all routes for blocked paths, spawn camping exposure and collision defects.
- Use Roblox Studio device emulation and real supported mobile devices when available.
- Record memory, frame stability, streaming gaps and load time; do not claim 30–50 player capacity without a representative multiplayer test.

## 6. Proposed acceptance checklist

- [ ] All three regions connect without hard invisible barriers.
- [ ] Both headquarters are reachable and have equivalent core services.
- [ ] All five territory IDs map to one clearly marked physical zone.
- [ ] Every territory has at least two meaningful approach options where terrain permits.
- [ ] No headquarters spawn exposes players to immediate unavoidable combat.
- [ ] Travel times are measured and recorded, not estimated from map coordinates.
- [ ] Mobile traversal does not reveal severe streaming gaps or collision failures.
- [ ] Terrain and prop density are profiled before decorative expansion.
- [ ] Existing foundation tests remain passing after any implementation.
- [ ] Roblox Studio runtime and target-device tests are recorded separately from headless results.

## 7. Proposed files and boundaries

The next implementation may add a world-layout data module only after deciding whether territory geometry metadata belongs in shared configuration or a dedicated world module. Avoid duplicating territory IDs or ownership state already held by TerritoryService.

Do not modify `TerritoryService.lua`, `CampaignService.lua`, faction balancing or campaign rules merely to support a visual greybox. A geometry-only milestone should not silently activate gameplay mechanics.

## 8. Known limitations

- Coordinates and dimensions remain proposals.
- 1–3 minutes between neighbouring strategic points is an unvalidated target.
- 30–50 player performance is unverified.
- Studio traversal, streaming, physics and device profiling have not been performed by this planning document.
- Historical headless CI evidence is not a substitute for current branch CI or Studio testing.
