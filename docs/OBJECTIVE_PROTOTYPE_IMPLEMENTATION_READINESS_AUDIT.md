# Objective Prototype Implementation Readiness Audit

**Status:** AUDIT FINDINGS — source inspection of `dev/phase-1-foundation`  
**Scope:** Proposed neutral Crossroads Relay Service interaction  
**Implementation status:** Documentation only; no source or place files changed.

## 1. Executive finding

**NOT READY FOR IMPLEMENTATION.** The Phase 1 foundation provides faction assignment, a minimal campaign clock and a neutral territory registry. The inspected source does not provide a world/place hierarchy, objective UI, interaction networking, task state, server-side interaction validation or a concurrent-request test harness.

This matches the intentionally narrow Phase 1 scope. Do not patch around the missing place workflow before G0/G1. Complete environment and route gates first.

## 2. Source inspected

Fetched from `dev/phase-1-foundation`:
- `src/shared/Config/GameConfig.lua`
- `src/server/Services/TerritoryService.lua`
- `src/server/Bootstrap.server.lua`
- `tests/headless/foundation.test.luau`

This is a targeted readiness audit, not a complete repository-wide security or runtime audit.

## 3. Verified gaps

### 3.1 World and place mapping
The current Rojo project maps shared and server code only, not Workspace, StarterGui, StarterPlayer, ServerStorage or a place file. A relay terminal and objective panel will not appear from the current mapping.

**Consequence:** G0 must settle place ownership, Studio/Rojo boundaries, backup and streaming policy before geometry or UI work.

### 3.2 Territory service
TerritoryService registers five records with Neutral ownership/state and returns copied snapshots. It has no task registry, objective state machine, capture transitions, event history or interaction methods.

**Consequence:** keep the prototype task separate from territory ownership. Completing the relay task must not capture a territory.

### 3.3 Bootstrap lifecycle
Bootstrap loads and initialises FactionService, CampaignService and TerritoryService. No objective service is registered.

**Consequence:** any future ObjectiveService needs an explicit lifecycle and dependency contract, and must not assume Workspace/UI is ready before place setup.

### 3.4 Networking and validation
The inspected files contain no objective remotes, request schema, rate limits, distance checks, duplicate handling or task-state replication.

**Consequence:** a separately reviewed server-authoritative interaction contract is required. The client must never set task state or assert completion.

### 3.5 UI and accessibility
No objective UI or touch interaction is present. The current project mapping excludes StarterGui and StarterPlayer.

**Consequence:** mobile prompts, safe-area layout and state feedback need implementation and Studio/device testing after G0/G1.

### 3.6 Test coverage
The headless smoke test checks faction assignment, configuration, neutral territories and campaign startup. It does not test objective interactions, concurrency, stale requests, disconnects, rate limiting, touch UI or side-effect isolation.

**Consequence:** add targeted tests when an objective service is introduced. Preserve the existing foundation smoke tests.

## 4. Safe architecture boundary

Proposed separation for the first prototype:
- TerritoryService remains a neutral territory registry.
- A future ObjectiveService owns one disposable in-session task state.
- A future interaction adapter validates player requests and forwards accepted actions.
- A future UI displays server-confirmed state and submits requests only.
- A test harness resets task state between test sessions.
- No persistent writes, currency, rewards, campaign score or capture transitions are connected.

These are proposed responsibilities, not an instruction to create modules now.

## 5. Proposed module responsibilities

| Module | Future responsibility | Must not own |
|---|---|---|
| ObjectiveService | Task state, legal transitions, idempotent completion | Territory ownership, campaign score, currency |
| ObjectiveInteractionController | Validate request, distance, rate and player context | Client-authoritative state |
| ObjectiveConfig | Static task definitions and safe limits | Secrets or player state |
| ObjectiveUI | Render server state and send requests | Authoritative completion |
| ObjectiveTestHarness | Reset and inspect test-only state | Production player permissions |

Exact names and folder placement depend on the G0 architecture decision and code review.

## 6. Required pre-implementation gates

1. **G0:** record disposable place, Studio/Rojo versions, geometry ownership, backup method, StreamingEnabled policy and available Android test device.
2. **G1:** complete route-spine greybox and evidence-based route-parity checks.
3. **Architecture review:** approve service boundaries, request schema, state transitions, rate limiting and diagnostic policy.
4. **Test plan:** approve solo, multi-client, both-faction, stale/duplicate, disconnect and mobile coverage.
5. **Implementation authorisation:** only then add one neutral task in a controlled branch and disposable place.

## 7. Future acceptance checks

- Relay completion does not change TerritoryService ownership/state.
- Relay completion does not change campaign phase, score, rewards or duration.
- No client-authored completion is accepted.
- Invalid, stale, duplicate and concurrent requests are handled deterministically.
- Leaving mid-task does not permanently lock it.
- Both factions have identical requirements and interaction timing.
- A solo player can complete the task.
- UI uses text and icons, not colour alone.
- Task can be reset between disposable test sessions.
- Existing foundation smoke tests continue to pass.
- Studio and Android evidence are separate from headless output.

## 8. Explicit non-findings

This audit does not establish that the full codebase is defect-free, that Studio has been tested, that the project builds a complete place, or that an objective prototype exists. No live place, paid service, purchase or publishing action was used.

## 9. Disposition

The foundation is appropriate as a narrow Phase 1 scaffold, but the proposed objective interaction is not ready as a verified feature. Keep implementation blocked until G0 and G1 pass and the architecture/test contract is approved.

**Recommended next action:** complete G0 in a disposable Studio place, then proceed with G1 geometry-only route-spine validation. Do not implement objective code to work around missing place ownership or unverified geometry.
