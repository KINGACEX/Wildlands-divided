# WILDLANDS: DIVIDED — Phase 2 Greybox Build Specification

**Status:** PROPOSED implementation specification. No world geometry is created by this document.
**Target branch:** `dev/phase-1-foundation` (implementation only after branch and Studio workflow are confirmed).
**Design source:** `docs/WORLD_BLUEPRINT.md` and `docs/PHASE_2_GREYBOX_NOTES.md`.

## 1. Phase 2 objective

Create a navigable, connected, low-detail Roblox world that establishes the Arctic, Frontier and Forest regions, both faction headquarters, five contested territory shells and their connecting routes.

The greybox is a spatial validation build, not a playable campaign. It must not activate territory capture, combat, construction, vehicles, resource production, elections or economy systems.

### Phase 2 exit criteria

- The full map can be traversed without unintended barriers.
- Frosthold and Evergreen have equivalent core service capacity and protected deployment.
- All five territory shells are identifiable and reachable.
- Route times and route alternatives are measured.
- The map streams and renders acceptably on representative mobile hardware.
- Existing Phase 1 tests still pass.
- Roblox Studio checks are recorded separately from headless checks.

## 2. Coordinate and scale convention

Use the existing blueprint convention:

- X: west/east.
- Z: north/south.
- Y: elevation.
- Origin: north-west.
- Proposed bounds: 7,200 × 5,400 studs.

| Region | Proposed Z range | Greybox intent |
|---|---:|---|
| Arctic | 0–1,600 | Snowfield, mountain walls, frozen valley |
| Frontier | 1,600–3,900 | Mixed hills, open routes, river system |
| Forest | 3,900–5,400 | Woodland, streams, rolling valleys |

Keep the existing coordinate hypotheses until measured traversal or balance tests justify a change. Do not silently recenter the map or move landmarks.

### Landmark anchors

| Landmark | X | Z |
|---|---:|---:|
| Frosthold | 3,600 | 700 |
| Glacier Pass | 3,600 | 1,700 |
| Ironvale | 2,300 | 2,600 |
| Echo Research | 4,800 | 2,600 |
| The Crossroads | 3,600 | 3,300 |
| Riverbend | 2,500 | 4,000 |
| Pinewatch (proposed) | 4,800 | 4,000 |
| Evergreen | 3,600 | 4,900 |

All coordinates remain proposals until tested in Studio.

## 3. Build order

### G0 — Studio and Rojo readiness
- Confirm the exact Rojo project sync workflow and the authoritative place file.
- Confirm whether the world will be built in Studio, generated from Rojo-managed scripts, or split between both.
- Create a disposable test place or branch checkpoint before geometry work.
- Confirm Terrain and StreamingEnabled settings in the actual place.
- Do not edit the live published place as part of this milestone.

**Gate:** no geometry work until the Studio/Rojo ownership boundary is known.

### G1 — Region volumes and route spine
- Block out three broad region volumes using simple terrain and large anchored parts.
- Establish the main north-south connection and east-west Frontier routes.
- Add a river corridor with multiple crossing options.
- Add mountain and woodland trails.
- Ensure every headquarters has at least two viable exits.
- Avoid single-route dependencies between a homeland and the Frontier.

### G2 — Headquarters shells
Build Frosthold and Evergreen as low-detail modular shells. Each must contain equivalent service placeholders:

- Protected deployment plaza.
- Command and briefing room.
- Election hall.
- Intelligence centre.
- Equipment and specialisation area.
- Medical facility.
- Workshop.
- Training area.

These are spatial placeholders only. Do not imply that the associated systems are implemented.

### G3 — Territory shells
Create one readable spatial shell for each existing territory ID:

- `TheCrossroads`
- `Ironvale`
- `EchoResearch`
- `Riverbend`
- `GlacierPass`

Each shell should have a clear perimeter, recognisable centre, simple cover volumes and multiple approach lanes where geography permits. Use neutral visual markers in the greybox. Do not add ownership-changing scripts.

### G4 — Traversal and parity
Measure walking-only routes using the same avatar speed and test conditions.

Record:
- Headquarters to nearest contested territory for both factions.
- Headquarters to The Crossroads.
- Glacier Pass to Ironvale and The Crossroads.
- Riverbend to Ironvale, The Crossroads and Evergreen.
- Main route and at least one viable alternate route for every territory.
- Spawn boundary to first meaningful objective interaction point.

Repeat routes in both directions. Record median of at least three runs and note terrain, elevation, collision or visibility differences. Do not use future vehicle speed to justify walking distances.

### G5 — Mobile and multiplayer validation
- Test a lower-end supported Android device, a representative mid-range Android device and PC where available.
- Check loading, streaming gaps, collision, camera obstruction and route legibility.
- Check that large terrain regions do not load as one unnecessary dense cluster.
- Profile instance count, memory, frame stability and load time.
- Test with multiple clients for spawn and route behaviour.
- Treat 30–50 players as a target only; do not claim capacity without representative multiplayer evidence.

## 4. Suggested hierarchy and naming

The following is a proposed organisation, not a command to create folders in the live place:

```text
Workspace
└── World
    ├── Regions
    │   ├── Arctic
    │   ├── Frontier
    │   └── Forest
    ├── Headquarters
    │   ├── Frosthold
    │   └── Evergreen
    ├── Territories
    │   ├── TheCrossroads
    │   ├── Ironvale
    │   ├── EchoResearch
    │   ├── Riverbend
    │   └── GlacierPass
    ├── Routes
    ├── SpawnPoints
    └── Landmarks
```

Naming rules:
- Keep territory IDs exactly aligned with TerritoryService.
- Use descriptive, stable names for route and spawn markers.
- Avoid duplicate scripts on individual map parts.
- Keep geometry separate from gameplay state.
- Use tags or attributes only as metadata; server services remain authoritative.

## 5. Geometry and performance rules

**PROPOSED greybox rules:**
- Prefer Roblox Terrain for broad natural landforms and reusable modular parts for buildings.
- Anchor static map geometry.
- Avoid per-part scripts for decorative geometry.
- Use simple collision for large decorative structures where appropriate.
- Keep placeholder materials and colours restrained so navigation is easy to read.
- Avoid detailed foliage, particles, complex lighting and decorative clutter until route geometry is approved.
- Use streaming deliberately and test boundaries; do not assume streaming fixes poor world organisation.
- Do not set numerical frame-rate or memory targets until a device baseline is recorded.

## 6. Visual language

- Arctic: cold, open silhouettes, snow and rock; Frosthold uses fortified stone/metal language.
- Frontier: mixed terrain, readable routes, river crossings and contested settlements.
- Forest: dense woodland, layered hills and streams; Evergreen uses timber/stone language.
- Headquarters must be visually distinct while retaining equivalent gameplay function.
- Use faction colours as supporting cues, not the only means of navigation or recognition.
- Keep objective markers, territory boundaries and safe deployment areas readable on small screens.

## 7. Test record template

Record each test with build commit, place version, device, graphics setting, player count and date.

| Test | Result to record | Pass condition |
|---|---|---|
| Full traversal | Blocked paths and missing connections | No unintended hard barriers |
| HQ parity | Exits, service access and route times | Equivalent core access |
| Territory access | Routes and alternate approaches | All five reachable |
| Spawn safety | Exposure and collision | No unavoidable immediate combat |
| Mobile streaming | Gaps, pop-in and loading | No critical missing geometry |
| Collision | Stuck points and invisible blockers | No critical navigation defects |
| Performance | Memory, frame stability, load time | Within measured device budget |
| Regression | Existing foundation smoke test | No regressions |

Do not mark a test passed without recording evidence. A headless pass does not validate terrain, streaming, physics or real-device performance.

## 8. Explicit non-goals

Phase 2 does not implement:
- Territory capture or recapture.
- Combat, weapons or damage.
- Vehicles or their operation.
- Construction or destruction.
- Supply simulation or resource economy.
- Faction elections, squads or leadership permissions.
- Monetisation, purchases, WDC or power-ups.
- DataStore persistence or cross-server coordination.

These systems belong to later milestones and must not be smuggled into a geometry-only change.

## 9. Risks and open dependencies

| Dependency | Status |
|---|---|
| Roblox Studio place and sync workflow | UNKNOWN |
| Terrain ownership: Studio vs generated source | UNKNOWN |
| Streaming configuration | UNKNOWN |
| Target Android device baseline | UNKNOWN |
| Final world dimensions and coordinates | PROPOSED |
| Walking travel-time targets | PROPOSED |
| Actual 30–50 player capacity | UNVERIFIED |

**Next action:** resolve G0, then create the geometry-only greybox in a controlled branch/place. Preserve Phase 1 service behaviour and run regression checks after each milestone.
