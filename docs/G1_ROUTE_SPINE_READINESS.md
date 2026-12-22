# WILDLANDS: DIVIDED — G1 Route-Spine Readiness and Acceptance

**Status:** PROPOSED acceptance specification. No G0 decision, Studio test, geometry implementation or G1 approval is implied.
**Prerequisite:** G0 must be explicitly passed and recorded using `docs/G0_DECISION_RECORD_TEMPLATE.md`.
**Related specifications:** `docs/PHASE_2_GREYBOX_BUILD_SPEC.md`, `docs/PHASE_2_GREYBOX_NOTES.md`, `docs/STUDIO_ROJO_VALIDATION_RUNBOOK.md`.

## 1. Purpose and boundary

G1 establishes the navigable spatial skeleton of the connected Arctic, Frontier and Forest world. It is a geometry-only milestone intended to validate scale, route choice, elevation, crossings, visibility and mobile streaming before headquarters and territory shells receive detail.

G1 does **not** make a playable campaign and must not introduce combat, damage, capture, scoring, construction, destruction, vehicles, resource production, elections, persistence, economy, purchases or monetisation.

Do not begin G1 until the project owner has explicitly accepted the completed G0 record. Do not edit a published/live place. Use the agreed disposable place and controlled branch.

## 2. Fixed design hypotheses versus implementation facts

The current design hypothesis is a 7,200 × 5,400 stud world, with X west/east, Z north/south and Y elevation:

| Region | Proposed Z band | Intended character |
|---|---:|---|
| Arctic | 0–1,600 | Snowfield, mountain walls and frozen valley |
| Frontier | 1,600–3,900 | Mixed hills, open routes and river corridor |
| Forest | 3,900–5,400 | Woodland, streams and rolling valleys |

The following anchors are proposals, not validated placements:

| Landmark | X | Z |
|---|---:|---:|
| Frosthold | 3,600 | 700 |
| Glacier Pass | 3,600 | 1,700 |
| Ironvale | 2,300 | 2,600 |
| Echo Research | 4,800 | 2,600 |
| The Crossroads | 3,600 | 3,300 |
| Riverbend | 2,500 | 4,000 |
| Pinewatch | 4,800 | 4,000 |
| Evergreen | 3,600 | 4,900 |

Preserve these hypotheses for the first blockout unless a measured defect justifies a change. Any coordinate change must record the original value, revised value, reason and evidence. Do not silently recenter or resize the map.

## 3. G1 deliverables

1. Three visually and spatially distinct but connected region volumes.
2. A continuous primary north–south route from the Arctic through the Frontier into the Forest.
3. At least one meaningful alternate route through the Frontier where terrain permits.
4. A river corridor with multiple viable crossing options; crossings must be traversable by the standard avatar.
5. Mountain and woodland trail segments that reconnect to the primary route network rather than becoming dead ends.
6. Clear placeholder markers for the proposed Frosthold and Evergreen locations, without building HQ interiors.
7. Stable route, region and landmark naming suitable for later mapping.
8. A short route-measurement and device-profiling evidence record.

Keep terrain and parts simple. Use broad terrain forms and large anchored greybox pieces. No decorative foliage, dense props, complex effects or detailed building kits in G1.

## 4. Route topology and traversal acceptance

The route network must be connected. Every region must be reachable from the other two without jumping exploits, unintended collisions, out-of-bounds travel or relying on future vehicles.

| Check | Acceptance condition | Evidence |
|---|---|---|
| Region connectivity | Arctic, Frontier and Forest connect through intended routes | Studio traversal recording or annotated screenshots |
| Primary spine | One continuous north–south route crosses both region boundaries | Route map and traversal record |
| Alternate routes | Frontier has a meaningful alternate route; no required route is a single fragile choke | Annotated route map |
| River crossings | At least two viable crossings are present and traversable | Crossing test notes |
| Terrain collision | No invisible walls, stuck points, unintended fall-through or collision traps | Repeated traversal log |
| HQ approach markers | Frosthold and Evergreen locations each have at least two viable route exits | Route map and route-time table |
| Region readability | Players can distinguish region transitions through geometry and landmarks, not colour alone | Mobile-scale screenshots |
| Route recovery | A player who takes an alternate route can reconnect to the main network | Traversal test |

A route is not meaningful merely because a narrow path technically exists. It must be wide and legible enough for the standard avatar, avoid unavoidable collision traps, and reconnect to a useful destination.

Do not add territory capture volumes or spawn protection scripts. G1 route markers are spatial references only.

## 5. Measurement protocol

Measure walking-only traversal before considering future vehicles or movement abilities.

For every required route:

1. Use the same avatar configuration, movement settings and test place version.
2. Start and stop at recorded, repeatable marker positions.
3. Record the route direction and any elevation, crossing or collision condition.
4. Run at least three trials in each direction.
5. Record each duration and report the median; retain outliers with notes rather than silently deleting them.
6. Repeat after any geometry change that affects route length, slope, crossing or collision.

Minimum route set:

- Frosthold marker to Glacier Pass and the nearest Frontier objective marker.
- Evergreen marker to Riverbend and the nearest Frontier objective marker.
- Frosthold marker to The Crossroads.
- Evergreen marker to The Crossroads.
- Glacier Pass to Ironvale and The Crossroads.
- Riverbend to Ironvale, The Crossroads and Evergreen.
- Each territory marker to its primary approach and alternate approach, once territory shells exist in a later milestone.

The first G1 build may use placeholder destination markers for future territories. Do not invent travel-time pass thresholds. Compare faction routes for equivalent access and record any difference for review.

## 6. Streaming and mobile performance protocol

Do not set numerical FPS, memory or load-time acceptance limits until G0 identifies real test hardware and the initial StreamingEnabled policy.

For each available test device, record:

- Device model, OS version, Roblox client version and graphics setting.
- Network type and observed connection conditions.
- Place version / exact source commit.
- Initial load time and time until the route is traversable.
- Frame stability during spawn, region transition, river crossing and return travel.
- Memory readings available from Roblox developer tools.
- Missing, late or visibly popping geometry during streaming transitions.
- Collision availability when entering newly streamed areas.
- Camera obstruction and route-marker readability on the device screen.
- Player count and whether the test was solo, multi-client Studio or a real server.

Test at least one lower-end supported Android device and one representative mid-range Android device if available. PC is useful as a comparison but does not replace Android validation.

**Do not claim 30–50 player capacity from a solo device test, a local two/four-client Studio test or headless CI.** Capacity requires representative multiplayer load testing on the actual map and server configuration.

### Performance regression rule

Capture a simple baseline before adding any detail beyond G1 geometry. After each significant geometry change, repeat the same route and device checks. If a change materially worsens load, frame stability, memory or streaming, identify the responsible geometry before proceeding to G2. Do not hide a regression by changing device settings between comparison runs.

## 7. G1 hierarchy and ownership

Use the geometry ownership method selected during G0. Do not mix Studio-authored and Rojo-managed geometry without a written boundary.

Suggested logical grouping:

```text
Workspace
└── World
    ├── Regions
    │   ├── Arctic
    │   ├── Frontier
    │   └── Forest
    ├── Routes
    │   ├── PrimarySpine
    │   ├── FrontierAlternates
    │   ├── RiverCrossings
    │   └── RegionalTrails
    └── LandmarkMarkers
        ├── Frosthold
        ├── Evergreen
        ├── GlacierPass
        ├── Ironvale
        ├── EchoResearch
        ├── TheCrossroads
        └── Riverbend
```

This is a logical organisation proposal, not a requirement to add folders through code. Use stable names and avoid duplicating territory IDs or gameplay state. Geometry must never become authoritative for faction ownership, campaign phase or player permissions.

## 8. Required evidence package

A G1 review is incomplete without:

- Exact implementation branch and commit SHA.
- Place artifact identifier/version and backup reference.
- G0 decision record reference and explicit G1 approval.
- Region and route overview screenshots.
- Route table with start/end markers, direction, three-or-more trial durations and median.
- Collision/traversal defect list with resolution status.
- Device test matrix with missing measurements clearly marked.
- Streaming observations at each region boundary and river crossing.
- Foundation regression test result, tied to the exact code commit.
- List of known defects and deferred work.

Use `PASS`, `FAIL`, `BLOCKED` or `NOT RUN` for each check. Never mark a check as passed because a screenshot looks correct; route, collision and streaming checks need actual traversal evidence.

## 9. G1 exit gate

G1 may be marked **COMPLETED** only when all applicable checks pass:

- [ ] G0 is explicitly PASSED and signed off.
- [ ] The three regions are connected by the intended route spine.
- [ ] Alternate routes and river crossings are traversable.
- [ ] No critical collision, stuck, fall-through or out-of-bounds defect remains.
- [ ] Both HQ markers have viable route exits and comparable access.
- [ ] Walking route measurements are recorded in both directions.
- [ ] Mobile streaming and readability are checked on the identified device baseline.
- [ ] Performance measurements are recorded without inventing unsupported targets.
- [ ] Phase 1 foundation behaviour has no regression.
- [ ] The place artifact and geometry changes are backed up and reviewable.
- [ ] The project owner reviews the evidence and explicitly accepts G1 completion.

If the required Studio environment or device is unavailable, mark the affected check BLOCKED and keep G1 incomplete.

## 10. Explicitly deferred work

The following remain outside G1:

- G2 headquarters shells and service-room placeholders.
- G3 five territory shells and objective-centre geometry.
- Territory ownership, capture, recapture and scoring.
- Combat, weapons, damage, respawns and squad systems.
- Vehicles, bots, construction, destruction and supply simulation.
- Economy, WDC, fundraisers, Robux products and personal power-ups.
- Leadership elections, permissions and persistence.
- Detailed art, effects, audio, final UI and release optimisation.

**Next step after G1:** proceed to G2 headquarters shells only after G1 evidence is reviewed and accepted. Do not skip the gate because the route spine appears visually complete.
