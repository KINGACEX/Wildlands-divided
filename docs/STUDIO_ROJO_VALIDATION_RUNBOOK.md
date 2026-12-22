# WILDLANDS: DIVIDED — Roblox Studio and Rojo G0 Validation Runbook

**Status:** Operational checklist; not evidence that Studio validation has already occurred.
**Purpose:** Establish a safe, reproducible Studio/Rojo workflow before Phase 2 geometry work.
**Scope:** Local test place only. No publishing, monetisation, live-place edits or gameplay feature expansion.

## 1. What the repository currently maps

The current `default.project.json` maps only:

- `src/shared` → `ReplicatedStorage.Shared`
- `src/server` → `ServerScriptService.Server`

It does not currently map `Workspace`, `StarterGui`, `StarterPlayer`, `ServerStorage` or a place file. Therefore the current Rojo project is a code foundation, not a complete world/place definition. Do not expect the three regions, headquarters, territory shells or UI to appear after syncing this project.

## 2. Safe setup boundary

Before syncing:

1. Use a local clone of `KINGACEX/Wildlands-divided` and check out `dev/phase-1-foundation`.
2. Confirm the working tree is clean and record the commit SHA.
3. Use a new, disposable Roblox Studio place for validation. Do not overwrite or publish any existing live place.
4. Install Roblox Studio from the official Roblox source and install the Rojo Studio plugin using the official Rojo documentation. Do not use an unverified plugin mirror.
5. Install a Rojo CLI version compatible with the project/plugin. Record the exact CLI version in the test notes.
6. Keep all validation in a local test place until the project owner explicitly approves a different target.

Official setup references:
- Rojo documentation: https://rojo.space/docs/
- Rojo GitHub releases: https://github.com/rojo-rbx/rojo/releases
- Roblox Studio documentation: https://create.roblox.com/docs/studio

## 3. Start and connect Rojo

From the repository root, run:

```sh
rojo serve default.project.json
```

Keep the terminal session running. In the disposable Studio place, open the Rojo plugin and connect to the local server using the address/port displayed by the CLI or plugin. Do not assume a port if the tools display a different one.

Expected synced structure:

```text
ReplicatedStorage
└── Shared
    └── Config
        ├── GameConfig
        └── FactionConfig

ServerScriptService
└── Server
    ├── Bootstrap.server
    └── Services
        ├── FactionService
        ├── CampaignService
        └── TerritoryService
```

The exact Explorer display may omit file extensions. The source remains authoritative for synced instances. Do not manually duplicate synced scripts in Studio.

## 4. Phase 1 runtime smoke check

In the disposable place:

1. Confirm the synced hierarchy matches the expected structure above.
2. Open the Studio Output window and clear old messages.
3. Start a local server test with multiple clients using Studio's Test tools. Begin with two clients, then use four if the local machine supports it.
4. Inspect the server Output for the foundation initialisation message and any errors or warnings.
5. Inspect the Teams service: Frostguard and Verdant should exist and have AutoAssignable disabled.
6. Inspect each test player's Team and `FactionId` attribute. They should agree.
7. Check faction counts. With an even number of clients, the basic assignment should keep the counts balanced; with an odd number, the difference should be no more than one.
8. Inspect the campaign snapshot through the existing service only if using Studio's server-side command/debug workflow. The initial phase should be Mobilisation and the default duration should be 90 minutes.
9. Confirm the five territory records are neutral. No territory capture is expected in this phase.
10. Stop the test and save the Output log and screenshots to the validation record. Do not commit screenshots containing account identifiers or other personal information.

**Pass condition:** no runtime errors; expected services and teams initialise; test players receive matching faction Team/attribute values; campaign and territory initial state match the code.

**Fail condition:** any runtime error, missing service, mismatched faction state, unbalanced assignment outside the expected tolerance, or unexpected live-place mutation. Record the failure; do not patch blindly.

## 5. Evidence record

Create one record for each validation run:

| Field | Value |
|---|---|
| Date/time | |
| Repository commit SHA | |
| Rojo CLI version | |
| Rojo Studio plugin version | |
| Studio version | |
| Place type | Disposable local test place |
| Test clients | |
| Device / OS | |
| Result | PASS / FAIL / BLOCKED |
| Output errors/warnings | |
| Screenshots/log reference | |
| Tester notes | |

Do not mark a check as passed without a record. Keep simulator and Studio evidence separate.

## 6. Phase 2 G0 decision gate

Before creating map geometry, answer and record:

- Is the local Studio place saved as a separate `.rbxl` / `.rbxlx` project artifact, or will a place file be added to version control?
- Which environment owns the world geometry: Studio-authored Terrain/Models, Rojo-managed instance data, or a deliberately split workflow?
- How will geometry changes be backed up and reviewed?
- What is the initial StreamingEnabled policy, and how will it be tested?
- Which Android device(s) are available for real-device validation?

Until these are resolved, do not create world geometry in the repository or a live place. The Phase 2 coordinate anchors remain proposals.

## 7. Known limitations and next gate

- This runbook does not prove Studio is installed or accessible.
- GitHub Actions and rbx-headless cannot validate real Studio rendering, terrain, physics, streaming or mobile touch behaviour.
- The current Rojo mapping contains no world geometry or client UI.
- A successful four-client simulator test is not a substitute for this Studio checklist.
- Phase 1 remains incomplete until the Studio runtime smoke check is passed and documented.

After G0 passes, begin the geometry-only Phase 2 G1 route-spine work in a controlled place/branch. Keep capture, combat, vehicles, construction, elections and economy out of that milestone.
