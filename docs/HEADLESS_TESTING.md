# Headless testing with rbx-headless

**Status:** Four-client foundation smoke test and repository structure checks passed in GitHub Actions on 22 December 2026. These validate the listed Luau assertions in the pinned simulator and repository structure only, not the full Roblox engine or a playable release.

## Purpose

Use [KINGACEX/rbx-headless](https://github.com/KINGACEX/rbx-headless) to run fast Luau logic and simulated multiplayer checks for the WILDLANDS: DIVIDED Rojo project without launching Roblox Studio.

The runner can build a Rojo project, start server scripts, join simulated clients, execute assertions, and provide isolated in-memory DataStore tests. Its Roblox APIs are approximations, not the full Roblox engine.

## Pinned runner source

The CI workflow checks out the runner at commit:

`470a253bf226623ec117d0e656e607ced7329f7d`

This pins a reviewed source snapshot rather than tracking a moving branch. The runner's Cargo package metadata identifies the upstream project as `Intelfy-Co/rbx-headless`; the KINGACEX repository is the project copy used by this workflow. Review upstream changes and update the pin deliberately.

License declared by the runner: MIT. Retain its license and attribution when redistributing or modifying its source.

## First integration test

`tests/headless/foundation.test.luau` checks:

- Four simulated players join.
- Frostguard and Verdant Teams are created.
- Team AutoAssignable is disabled.
- Players receive valid, matching Team and FactionId values.
- Faction populations differ by no more than one.
- Shared game and faction configuration loads.
- All five initial territories exist and begin neutral.
- Campaign starts in Mobilisation with the configured 90-minute duration.
- Faction assignments and attributes are visible to each simulated client.

## CI evidence

The latest completed verification is on foundation commit `78dd5b69f15ddc588ebf682ecd66f1f221c9c92a`:

- [Headless Roblox foundation tests — run 51117927353](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51117927353): runner build, Rojo installation and four-client foundation assertions passed.
- [Project structure checks — run 51117927496](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51117927496): Rojo project JSON and required project-file/configuration checks passed.

The previous verification on commit `707c011cdd358fd7a715d1fb35bdb7cc26b1c3ba` also passed: [headless run 51107113512](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51107113512) and [structure run 51107113385](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51107113385). The intervening run [51117776872](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51117776872) also completed successfully.

Earlier baseline runs completed successfully on 22 December 2026 for commit `9ebd8e2c29b932f655803493a30292471e7a01f7`:

- [Headless Roblox foundation tests — run 51099471868](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51099471868).
- [Project structure checks — run 51099471963](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51099471963).

An earlier successful headless run is [run 51064511376](https://github.com/KINGACEX/Wildlands-divided/actions/runs/51064511376), on commit `52208d4b509faac7c60f877f6289d88a290576cf`.

Run from the WILDLANDS repository root after installing the pinned runner:

```sh
rbx-headless --play -p . --players 4 --strict --json tests/headless/foundation.test.luau
```

A pass is evidence for these assertions in the simulator only. It is not proof of exact Roblox replication, terrain, streaming, physics, real DataStore behaviour or live network timing.

## Local setup

Requirements and installation instructions are maintained in the runner's README. Use a trusted checkout, stable Rust and the platform's documented C++ build tools. Build/install the pinned revision, then run the command above.

The CI workflow builds from the pinned source checkout, installs the Rojo CLI with Cargo, and then runs the test. It does not download an unpinned prebuilt runner executable.

## What must still be tested in Roblox Studio

- Real Team and attribute replication under Roblox networking.
- Spawn behaviour and character lifecycle.
- StreamingEnabled and map loading.
- Terrain and exact collision/physics.
- Mobile touch controls and camera behaviour.
- Live DataStore budgets, retries and server shutdown.
- Real 30–50 player performance.
- All visual, audio and asset-dependent behaviour.

## Test policy

- Run only this trusted project and reviewed test files.
- Keep replay/video capture off unless explicitly requested for a visual debugging task.
- Do not use the simulator's startup success as a substitute for assertions.
- Review logs, warnings, waiting children, simulation limits and missing assets.
- Never change game logic merely to make the test pass; fix the underlying defect or document a genuine simulator limitation.
- Start a fresh session after source edits.
