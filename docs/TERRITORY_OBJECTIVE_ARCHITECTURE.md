# Territory Objective Architecture

**Status:** PROPOSED — documentation only  
**Scope:** Five-territory objective design for WILDLANDS: DIVIDED  
**Dependencies:** G0 Studio/Rojo validation; approved territory ownership, campaign scoring and event policies  
**Implementation status:** No capture, scoring, interaction, geometry, reward or persistence code is introduced by this document.

## 1. Design goals and non-goals

Each territory should provide a distinct, legible team activity that remains useful from early campaign mobilisation through the closing phase. Objectives should reward coordination and role diversity without requiring every player to fight or making one faction's home region inherently easier to defend or approach.

Objectives are fictional game systems. Their interactions are described as player-facing tasks and game-state transitions, not real-world tactical procedures.

This document does not approve score weights, capture thresholds, timers, rewards, asset costs, map coordinates, travel times, or permanent territory bonuses. Those remain separate decisions.

## 2. Shared objective loop

A territory objective uses the following conceptual loop:

1. **Discover:** players identify the active objective and its current state from the map and territory panel.
2. **Prepare:** the squad chooses roles and gathers the required in-game support.
3. **Contribute:** players complete one or more visible tasks that advance the territory's objective state.
4. **Respond:** the opposing faction receives clear notice and can contest, interrupt, recover, or complete a parallel task.
5. **Resolve:** the server validates the outcome and records a single authoritative state transition.
6. **Reassess:** the territory presents a new useful task, a recovery task, or a cooldown/maintenance state rather than becoming a permanent source of repeatable points.

Suggested territory states: **Neutral → Contested → Controlled**. A controlled territory can later become contested through a clearly signalled opposing objective. Exact state rules and thresholds are not yet approved.

## 3. Five territory identities and objective loops

### 3.1 The Crossroads — regional coordination

**Identity:** central campaign coordination and route access.

**Primary loop:** restore and maintain a fictional regional relay network; coordinate linked route-status boards; complete a sequence of public service tasks that make the territory's route information reliable.

**Example task families:**
- Restore a disabled relay terminal through a cooperative interaction.
- Validate route-status markers at multiple map locations.
- Deliver a non-combat supply packet to a neutral service point.
- During a contest, complete a recovery checklist or interrupt the opponent's relay restoration through a clearly visible game interaction.

**Late-campaign value:** the relay can provide current objective status and route availability to all eligible faction members, subject to balanced information rules. It must not reveal hidden enemy positions or provide privileged live tracking.

### 3.2 Ironvale — engineering and infrastructure

**Identity:** repair, construction support and infrastructure readiness.

**Primary loop:** diagnose a fictional infrastructure fault, collect standardised parts from marked supply points, and complete cooperative repair stages.

**Example task families:**
- Inspect a marked facility component.
- Deliver a defined set of generic repair supplies.
- Complete a timed cooperative calibration interaction.
- Restore a neutral service structure after a contest.

**Late-campaign value:** repair requests and infrastructure maintenance remain relevant even after initial control. The territory should not generate unlimited passive resources or permanent combat-stat bonuses.

### 3.3 Echo Research — intelligence and communications

**Identity:** information quality, communications reliability and research support.

**Primary loop:** recover fictional data fragments, verify their integrity at a terminal, and publish a short-lived campaign briefing.

**Example task families:**
- Locate marked data caches within the territory.
- Escort a data package to a neutral verification terminal.
- Complete a pattern/sequence puzzle to validate the data.
- Clear a corrupted terminal through a repeatable but capped maintenance task.

**Information limits:** briefings may describe public objective status, available services or broad map conditions. They must not expose individual player locations, private player data, hidden enemy movement, or information that bypasses normal scouting gameplay.

**Late-campaign value:** updated objective status and communications repair keep the territory relevant without creating a permanent intelligence advantage.

### 3.4 Riverbend — transport and supply continuity

**Identity:** safe, fictional transport routes and supply-chain continuity.

**Primary loop:** coordinate marked supply deliveries between neutral depots, keep route markers functional, and recover delayed supply packages.

**Example task families:**
- Move a standardised supply crate between marked points.
- Restore a route marker or bridge-service console through an interaction.
- Recover a delayed package from a publicly marked location.
- Complete a delivery handoff with another role or squad member.

**Late-campaign value:** the territory can support repair and service tasks across the map. It must not create an uncapped resource stream or give the controlling faction exclusive access to essential baseline equipment.

### 3.5 Glacier Pass — mountain passage and route services

**Identity:** route availability, environmental access and passage maintenance.

**Primary loop:** inspect route beacons, restore passage indicators, and keep a neutral route-service station operational.

**Example task families:**
- Activate a sequence of public route beacons.
- Deliver maintenance supplies to a route-service station.
- Complete a cooperative environmental-control puzzle.
- Reopen a route after a clearly announced service interruption.

**Late-campaign value:** route-status services and maintenance remain useful during final objectives. Route access must have equivalent alternatives for both factions; control must not create a spawn trap or mandatory single chokepoint.

## 4. Role contribution matrix

Roles contribute complementary tasks. These are interaction permissions and task affordances, not exclusive ownership of a territory or guaranteed score.

| Role | Crossroads | Ironvale | Echo Research | Riverbend | Glacier Pass |
|---|---|---|---|---|---|
| Scout | Identify public route markers and task locations | Find marked repair caches | Locate public data fragments | Identify delayed delivery markers | Survey route beacons |
| Engineer | Restore relay hardware | Lead repair/calibration interactions | Repair verification terminals | Restore depot/route equipment | Maintain route-service systems |
| Medic | Support and revive teammates within normal game rules | Support repair teams during objective events | Support data recovery teams | Support delivery squads | Support passage-maintenance teams |
| Intelligence | Validate public route reports | Verify infrastructure status | Lead data verification and briefing publication | Track public supply status | Verify public route availability |
| Defender | Protect objective interaction areas | Protect repair teams and service points | Protect verification terminals | Protect depot handoffs | Protect route-service stations |
| Commander | Assign squads and coordinate public tasks | Prioritise repair requests | Coordinate briefing tasks | Coordinate delivery coverage | Coordinate route-service coverage |

No role should be mandatory to start or finish every objective. Role-specific contributions should have alternate paths so small squads and uneven role populations can still participate.

## 5. Faction and map parity

Parity must be measured, not assumed from mirrored art.

- Both factions need comparable travel effort to each contested territory from their normal staging areas.
- Each territory needs at least two viable approach options where the map layout permits, and no objective should depend on one unavoidable narrow route.
- Interaction points, task count, objective exposure, cover quality, recovery distance and route readability should be compared across faction approaches.
- The same objective rules, interaction durations and task requirements apply regardless of faction.
- Neutral service points must not be placed so one faction can repeatedly reach them first due to spawn distance alone.
- If terrain is asymmetric for visual identity, compensate with measured route alternatives and objective placement, not hidden faction-specific bonuses.
- Do not create a permanent territory bonus that compounds as one faction gains more territory.

**Parity evidence required:** route-distance and traversal-time measurements from both faction staging areas; screenshots from both approaches; objective interaction timing; mobile performance/streaming checks; and a reviewer checklist confirming no one-sided spawn or route advantage.

## 6. Repeatability, anti-farming and comeback integrity

- Each objective completion should create one server-authoritative event with a unique event identifier.
- Duplicate requests, reconnects and repeated interaction triggers must not award duplicate progress or rewards.
- Repeating the same task should provide maintenance value, not unlimited campaign score or currency.
- Use task rotation and meaningful recovery states rather than arbitrary hidden multipliers.
- Do not reward idle presence, raw damage, or repeated ownership toggles as objective completion.
- A faction behind in campaign progress should retain accessible recovery objectives and alternate routes; do not use hidden rubber-banding.
- Avoid objectives that can be locked indefinitely by one player remaining in an interaction zone.
- Define contest resolution and abandonment handling before implementing capture logic.

## 7. Information, UI and accessibility requirements

Every territory panel should display:
- Territory name and short purpose.
- Current state and last validated state change.
- Active task, next task and completion requirements.
- Eligible roles and alternate contribution paths.
- Public contest/recovery status.
- Clear interaction prompts, progress feedback and failure reasons.
- Whether the task is available, in progress, contested, on cooldown or unavailable.

UI must use concise labels, icons plus text, colour-independent state indicators, readable contrast, large touch targets, safe-area spacing and scalable layouts. A player must be able to understand the next action without relying on colour alone or reading a long paragraph mid-session.

The UI must not expose private contribution histories or named donation/treasury records. Aggregate public objective status is sufficient.

## 8. Server-authority and data integrity requirements

When implementation is approved:
- The server owns territory state, objective eligibility, task completion and campaign event creation.
- The client may request an interaction but cannot assert completion, progress, faction ownership or rewards.
- Validate faction membership, role eligibility, distance to the interaction, task state, cooldown and request rate on the server.
- Use idempotent event identifiers and reject stale or duplicated requests.
- Persist only the minimum durable state needed for campaign continuity; define recovery and failure handling before any DataStore writes.
- Do not assume transactions spanning player and faction DataStore keys are atomic.
- Do not enable WDC contributions or objective-linked treasury transfers until the separately documented debit/credit recovery protocol is implemented and tested.
- Keep campaign score, player rewards and faction treasury as separate ledgers.
- Purchased WDC and paid power-ups must not influence public objective progress, territory control, information access, score or rewards.

## 9. Acceptance test matrix

| Test area | Required evidence / pass condition |
|---|---|
| Objective identity | Each territory has a distinct task loop and clear UI purpose. |
| Role flexibility | Every role has meaningful contributions; no single role is required for all progress. |
| Small squads | A small group can make useful progress without needing a full role roster. |
| Faction parity | Both faction approaches have comparable measured traversal and interaction conditions. |
| Contest handling | Players can understand how a territory becomes contested and how to respond. |
| Anti-duplication | Duplicate/stale requests cannot create duplicate progress or rewards. |
| Anti-farming | Repeated tasks do not create unlimited score or currency. |
| Late-campaign value | Each territory retains a maintenance, recovery or coordination use after initial control. |
| Mobile usability | Touch targets, safe areas, readability and streaming behaviour pass on the agreed Android baseline. |
| Failure recovery | Disconnects, server restarts and interrupted tasks do not corrupt territory state. |
| Fair information | No hidden enemy tracking or private player data is exposed. |
| Monetisation separation | Paid purchases do not affect public objective outcomes or competitive access. |

## 10. Approval gates and implementation sequence

**Gate A — Design review:** approve or revise the five territory identities, task families, role contribution matrix and parity principles.

**Gate B — G0 environment validation:** complete the Studio/Rojo validation runbook in a disposable place. Record place identity, client version, device/OS, network conditions and evidence. No geometry or gameplay implementation should be treated as validated before this gate.

**Gate C — G1 route spine:** build and measure only the connected greybox route network and territory access. Do not add capture, scoring, combat, economy, elections or purchases in G1.

**Gate D — Objective interaction prototype:** after G1 acceptance, prototype one neutral interaction loop in a test environment. Verify server authority, UI, role flexibility and anti-duplication before expanding to all five territories.

**Gate E — Capture/scoring policy:** separately approve territory state transitions, contest resolution, scoring categories, exact weights, event limits and campaign-end handling. Existing proposed score weights remain unapproved and are not interpreted here.

**Gate F — Persistence and rewards:** define durable campaign finalisation, idempotent reward settlement, reconnect behaviour and failure recovery. Keep WDC treasury transactions disabled until the cross-key recovery protocol is implemented and tested.

**Gate G — Full five-territory validation:** test both factions, role combinations, small squads, reconnects, mobile performance, accessibility and anti-farming.

**Gate H — Release review:** only after evidence is complete should a release candidate be considered. This document itself does not authorise publishing.

## Open decisions

1. Exact territory state transition rules and contest resolution.
2. Whether task progress is faction-wide, squad-scoped, or a hybrid.
3. Task rotation frequency and cooldown policy.
4. Exact objective contribution scoring categories and caps.
5. Campaign-end handling for an unresolved territory contest.
6. Minimum Android baseline and target performance budget.
7. Final map geometry, coordinates and measured route parity.
8. Persistence schema and recovery protocol.

Until these decisions are approved, this document is a design proposal and must not be interpreted as implemented gameplay.
