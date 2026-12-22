# WILDLANDS: DIVIDED — Development Roadmap

**Status:** Active staged plan. Implementation status is evidence-based.

## Phase 0 — Repository and design foundation
- [x] Repository exists.
- [x] Title and faction identities established.
- [x] Core design, world, campaign, economy and technical proposals documented.
- [ ] Review unresolved proposals.

## Phase 1 — Roblox project foundation
- [x] Initial Rojo project mapping committed on dev/phase-1-foundation.
- [x] Shared configuration and faction definitions committed.
- [x] Server bootstrap and initial services committed.
- [x] Repository structure validation workflow added.
- [x] Repository validation workflow passed on commit 9ebd8e2c29b932f655803493a30292471e7a01f7.
- [x] Document the safe Studio/Rojo G0 procedure in `docs/STUDIO_ROJO_VALIDATION_RUNBOOK.md`.
- [ ] Execute and record Rojo sync in Roblox Studio.
- [ ] Validate Luau runtime and service lifecycle in Studio.
- [ ] Validate faction balancing with multiple real Roblox clients.
- [ ] Validate campaign phase transitions with shortened test durations in Studio.
- [x] Add first four-client Luau foundation smoke test using pinned rbx-headless.
- [x] Add CI workflow to build the pinned runner from source and execute the smoke test.
- [x] Confirm initial headless CI run passed on commit 9ebd8e2c29b932f655803493a30292471e7a01f7; review job-step results.
- [x] Re-run both CI workflows on foundation commit `78dd5b69f15ddc588ebf682ecd66f1f221c9c92a`; both completed successfully.
- [ ] Expand automated coverage for player joins/leaves, faction assignment edge cases, campaign transitions and failure handling.
- [ ] Confirm no runtime errors in Studio Output.

**Verified CI evidence (22 December 2026):**
- Latest headless Roblox foundation tests: [run 51117927353](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51117927353) — completed successfully, including runner build, Rojo installation and four-client assertions.
- Latest project structure checks: [run 51117927496](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51117927496) — completed successfully.
- Both latest runs target foundation commit `78dd5b69f15ddc588ebf682ecd66f1f221c9c92a`.
- Previous successful headless run [51117776872](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51117776872) also completed on the preceding docs update.
- Earlier baseline runs: [headless 51099471868](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51099471868) and [structure 51099471963](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51099471963), both successful on `9ebd8e2c29b932f655803493a30292471e7a01f7`.

**Current code-audit limitations (not defects in the narrow smoke-test scope):**
- Campaign phase lengths are currently fixed to a 90-minute schedule; the documented 60–120-minute configuration range is not implemented as a variable phase schedule.
- The campaign service currently creates a fresh campaign after completion; durable results, campaign handover and recovery are not implemented.
- TerritoryService is a neutral registry only. It has no capture, ownership transition or scoring mechanics.
- These items belong to later campaign/territory and persistence phases. Do not treat the foundation smoke-test pass as evidence that they are implemented.

**Exit criterion:** reliable launch, validated service lifecycle and faction assignment, and passing repository checks. Phase 1 is not complete until Studio checks pass.

## Phase 2 — World greybox
Build connected terrain, Arctic/Frontier/forest regions, Frosthold, Evergreen, five territories, river, mountain passages and routes. Validate scale, visibility and traversal.

## Phase 3 — Core multiplayer
Automatic faction balancing, deployment, movement/camera, squads and respawn foundation.

## Phase 4 — Campaign and territory
Campaign lifecycle, territory state machine, capture objectives, recapture, scoring and end results.

## Phase 5 — Leadership and roles
Captain nominations/elections, permissions, squad leaders and specialisations.

## Phase 6 — Infrastructure and survival
Resources, supply network, construction, repairs, medical support, weather and environmental exposure.

## Phase 7 — Persistence and Chronicle
Persistent profiles, campaign history, rewards, server interruption recovery and duplicate-save/reward protection.

## Phase 8 — UI and polish
Tactical map, minimap, dashboard, election/squad interfaces, mobile touch controls, accessibility, settings and audio/visual feedback.

## Phase 9 — Balance and release readiness
30–50 player target testing, faction balance, mobile performance, exploit/remote validation, economy review and platform compliance.

Do not mark a phase complete until implementation and evidence exist. The current source scaffold is not a playable game.
