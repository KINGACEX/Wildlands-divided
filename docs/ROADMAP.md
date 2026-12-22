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
- [ ] Run the repository validation workflow successfully.
- [ ] Validate Rojo sync in Roblox Studio.
- [ ] Validate Luau runtime and service lifecycle in Studio.
- [ ] Validate faction balancing with multiple clients.
- [ ] Validate campaign phase transitions with shortened test durations.
- [x] Add first four-client Luau foundation smoke test using pinned rbx-headless.
- [x] Add CI workflow to build the pinned runner from source and execute the smoke test.
- [ ] Confirm headless CI run passes and review its full simulation report.
- [ ] Expand automated coverage for player joins/leaves, faction assignment edge cases, campaign transitions and failure handling.
- [ ] Confirm no runtime errors in Studio Output.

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
