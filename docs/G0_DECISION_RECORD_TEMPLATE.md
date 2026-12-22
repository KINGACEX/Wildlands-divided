# WILDLANDS: DIVIDED — G0 Decision Record

**Status:** TEMPLATE ONLY — no G0 decision or Studio validation is implied.
**Base:** `dev/phase-1-foundation`
**Purpose:** Record the minimum project-owner decisions and evidence required before Phase 2 G1 geometry work.

> Complete this record during a real review. Do not infer answers from the current code scaffold. If an item is not decided, leave it UNKNOWN and keep G1 blocked.

## 1. Place ownership and version control

| Decision | Selected option | Rationale / evidence |
|---|---|---|
| Authoritative place artifact | UNKNOWN — separate local `.rbxl/.rbxlx` / committed place file | |
| Place owner and backup location | UNKNOWN | |
| Review and rollback procedure | UNKNOWN | |

**Guardrail:** validation uses a disposable local place. No existing live place may be overwritten or published as part of G0.

## 2. World geometry ownership

Select one after a working trial:

- [ ] Studio-authored Terrain and Models; Rojo manages code only.
- [ ] Rojo-managed geometry/instance data.
- [ ] Split workflow with a written boundary between Studio-owned and source-owned content.
- [ ] UNKNOWN — G1 remains blocked.

Record how geometry is exported, reviewed, backed up and restored:

| Item | Decision / evidence |
|---|---|
| Authoritative source | |
| Export/import method and tool versions | |
| Change review method | |
| Backup and rollback method | |

## 3. Streaming and mobile baseline

| Item | Decision / evidence |
|---|---|
| Initial StreamingEnabled setting | UNKNOWN |
| Reason for setting | |
| Test method for streaming gaps / pop-in | |
| Android device model(s) and OS version(s) | UNKNOWN |
| Graphics setting and network conditions | |
| Frame stability, memory and load-time measurements | NOT MEASURED |

Do not set numerical performance targets until representative device measurements exist. Do not claim 30–50 player capacity from Studio solo tests or headless CI.

## 4. Required G0 evidence

| Check | Required evidence | Result |
|---|---|---|
| Repository baseline | Clean working tree and exact commit SHA | BLOCKED / NOT RUN |
| Place artifact identity | Exact local place filename/version or artifact hash, with backup reference | BLOCKED / NOT RUN |
| Rojo connection | CLI and plugin versions; successful local connection | BLOCKED / NOT RUN |
| Hierarchy sync | Explorer screenshot showing expected shared/server hierarchy | BLOCKED / NOT RUN |
| Runtime initialisation | Server Output log without runtime errors | BLOCKED / NOT RUN |
| Faction assignment | Two-client and, if supported, four-client Team/Attribute/count evidence | BLOCKED / NOT RUN |
| Campaign baseline | Server-side evidence of Mobilisation and configured default duration | BLOCKED / NOT RUN |
| Territory baseline | Evidence of five neutral territory records | BLOCKED / NOT RUN |
| Safe isolation | Confirmation the test used a disposable local place | BLOCKED / NOT RUN |

Evidence must be dated and tied to the exact repository commit and place version. Redact account identifiers and other personal information from screenshots and logs.

## 5. G0 exit criteria

G0 may be marked **PASSED** only when all of the following are true:

- [ ] Place ownership and backup strategy are documented.
- [ ] Geometry ownership workflow has been trialled and is reproducible.
- [ ] Streaming policy is recorded with a test plan.
- [ ] At least one supported Android test device is identified and its model, OS, Roblox client version and network test conditions are recorded.
- [ ] Rojo sync and Phase 1 Studio runtime smoke checks pass in a disposable place.
- [ ] Evidence is stored and linked without exposing personal information.
- [ ] Project owner reviews the record and explicitly accepts the G1 boundary.

If any required item is unresolved, mark G0 **BLOCKED**, not passed.

## 6. G1 scope after G0 approval

G1 is geometry-only route-spine work: connect Arctic, Frontier and Forest; establish route readability and traversal; do not implement territory capture, combat, damage, vehicles, construction, economy, elections or monetisation. Preserve Phase 1 service behaviour and run regression checks.

## 7. Sign-off

| Field | Value |
|---|---|
| Reviewer | |
| Review date | |
| Exact base / implementation commit | |
| G0 decision | BLOCKED / PASSED |
| Outstanding risks | |
| Explicit G1 approval | NOT GRANTED / GRANTED |
