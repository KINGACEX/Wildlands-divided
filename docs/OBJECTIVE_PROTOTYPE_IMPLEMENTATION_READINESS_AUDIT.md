# Objective Prototype Implementation Readiness Audit

**Status:** AUDIT FINDINGS — based on source inspection of `dev/phase-1-foundation`  
**Scope:** Readiness for the proposed neutral Crossroads Relay Service interaction  
**Implementation status:** Documentation only. No source code or place files changed.

## 1. Executive finding

**Decision: NOT READY FOR IMPLEMENTATION.**

The current foundation provides faction assignment, a minimal campaign clock and a neutral territory registry. It does not provide the world/place hierarchy, player-facing objective UI, interaction networking, objective task state, server-side interaction validation, or a test harness for concurrent objective requests.

This is consistent with the intentionally narrow Phase 1 foundation. It is not a reason to patch the foundation before G0/G1. The correct next step is to complete the environment and route gates, then design the smallest controlled objective-service implementation.

## 2. Source inspected

The following files were fetched from `dev/phase-1-foundation`:

| File | Observed responsibility |
|---|---|
| `src/shared/Config/GameConfig.lua` | Shared game title, campaign duration bounds and target player population. |
| `src/server/Services/TerritoryService.lua` | Initial five-territory neutral registry and snapshot getter. |
| `src/server/Bootstrap.server.lua` | Loads and initialises FactionService, CampaignService and TerritoryService. |
| `tests/headless/foundation.test.luau` | Four-player faction assignment, configuration, neutral territory and campaign-start smoke checks. |

This audit is limited to the files above and does not claim a complete repository-wide security or runtime audit.

## 3. Verified readiness gaps

### 3.1 World and place mapping

The current Rojo project maps shared and server code only. It does not map Workspace, StarterGui, StarterPlayer, ServerStorage or a place file. A relay terminal or objective panel will not appear from the current mapping.

**Consequence:** G0 must settle place ownership, Studio/Rojo boundaries, backup and streaming policy before geometry or UI implementation.

### 3.2 Territory service

The current TerritoryService registers five records with `Owner = "Neutral"` and `State = "Neutral"`, and returns copied snapshots. It has no task registry, objective state machine, capture transitions, event history or interaction methods.

**Consequence:** do not add prototype task state directly to territory ownership records. Keep the first objective task separate from territory control so completing the relay task cannot accidentally capture a territory.

### 3.3 Bootstrap lifecycle

Bootstrap requires and initialises three services: FactionService, CampaignService and TerritoryService. No objective service is registered.

**Consequence:** any future ObjectiveService must have a clear lifecycle and dependency contract. It must not assume that Workspace objects or UI are available before the relevant place setup has completed.

### 3.4 Networking and validation

The inspected files do not define objective RemoteEvents/RemoteFunctions, request schemas, rate limits, distance checks, duplicate-request handling or client/server task-state replication.

**Consequence:** the prototype requires a separately reviewed server-authoritative interaction contract. Do not let a client set task state or report successful completion.

### 3.5 User interface and accessibility

No objective UI or touch interaction is present in the inspected files. The current project mapping also excludes StarterGui and StarterPlayer.

**Consequence:** mobile prompts, safe-area layout, state feedback and accessible input need their own implementation and Studio/device tests after G0/G1.

### 3.6 Test coverage

The current headless smoke test checks faction assignment, configuration, initial neutral territories and campaign startup. It does not test objective interactions, concurrency, stale requests, disconnects, rate limiting, touch UI or territory/campaign side-effect isolation.

**Consequence:** extend tests only when an objective service is actually introduced. Preserve the existing foundation tests and add targeted tests for each new responsibility.

## 4. Safe architecture boundary

For the first prototype, use a task state machine that is independent of territory ownership:

- TerritoryService remains a neutral registry.
- A future ObjectiveService owns one disposable, in-session task state.
- A future interaction adapter validates player requests and forwards accepted actions to ObjectiveService.
- A future UI displays server-confirmed state and submits requests only.
- The test harness resets task state between test runs.
- No persistent writes, currency, rewards, campaign score or capture transitions are connected.

This is a proposed separation, not an instruction to create these modules now.

## 5. Proposed future module responsibilities

| Module | Future responsibility | Must not own |
|---|---|---|
| ObjectiveService | Task state, legal transitions, completion idempotency | Territory ownership, campaign score, currency |
| ObjectiveInteractionController | Validate requests, distance, rate and player context | Client-authoritative state |
| ObjectiveConfig | Static task definitions and safe limits | Secrets or player state |
| ObjectiveUI | Render server state and send user requests | Authoritative completion |
| ObjectiveTestHarness | Reset, simulate and inspect test-only task state | Production player permissions |

Exact names and folder placement remain subject to the G0 architecture decision and code review.

## 6. Required pre-implementation gates

1. **G0:** record the disposable place, Studio/Rojo versions, geometry ownership, backup method, StreamingEnabled policy and available Android test device.
2. **G1:** complete the route-spine greybox and evidence-based route parity checks.
3. **Architecture review:** approve service boundaries, remote request schema, task state transitions, rate limiting and diagnostic policy.
4. **Test plan:** approve solo, multi-client, both-faction, stale/duplicate, disconnect and mobile test coverage.
5. **Implementation authorisation:** only then add the one neutral task in a controlled branch and disposable place.

## 7. Acceptance checks for the future implementation

- Completing the relay task does not change TerritoryService ownership or state.
- Completing the relay task does not change campaign phase, score, rewards or duration.
- No player can submit a client-authored completion state.
- Invalid, stale, duplicate and concurrent requests are handled deterministically.
- Leaving mid-task does not permanently lock the task.
- Faction identity does not change task requirements or interaction timing.
- A solo player can complete the task.
- UI communicates state with text and icons, not colour alone.
- The task can be reset between disposable test sessions.
- Existing foundation smoke tests continue to pass.
- Studio and Android evidence are recorded separately from headless test output.

## 8. Explicit non-findings

This audit does not establish that the full codebase is defect-free, that Roblox Studio has been tested, that the project can currently build a complete place, or that an objective prototype is implemented. No live Roblox place, account, paid service, purchase or publishing action was used.

## 9. Audit disposition

The foundation is appropriate as a narrow Phase 1 scaffold, but the proposed objective interaction is not yet implementable as a verified feature. Keep implementation blocked until G0 and G1 are passed and the architecture/test contract is approved.

**Recommended next action:** complete G0 in a disposable Studio place, then proceed with G1 geometry-only route-spine validation. Do not implement objective code to work around missing place ownership or unverified geometry.
