# Objective Interaction Prototype Specification

**Status:** PROPOSED — pre-implementation specification  
**Target:** One neutral, non-combat interaction at The Crossroads  
**Dependencies:** G0 Studio/Rojo validation and G1 route-spine acceptance  
**Implementation status:** Documentation only. No gameplay code, geometry, remotes, persistence, capture, scoring or rewards are added.

## 1. Purpose and boundary

Define the smallest useful prototype for validating the objective architecture before building all five territories.

The prototype is a fictional **Crossroads Relay Service** task. Players cooperate to inspect a public relay terminal, provide a generic service component, and complete a simple calibration interaction. It tests interaction flow, role flexibility, touch usability, server authority and duplicate-request handling.

It is not a territory-capture prototype. Completion must not change territory ownership, campaign score, WDC, player inventory, faction treasury, paid-item state or campaign outcome.

## 2. Explicit exclusions

Do not include combat, damage, weapons, hostile AI, capture, scoring, purchases, Robux, paid power-ups, WDC, fundraisers, DataStore writes, faction-specific bonuses, exclusive access, final map geometry or production assets.

Use a disposable Studio place after G0. Geometry work must follow G1. Do not sync into an unverified live place. No gate is considered passed without evidence and review.

## 3. Player-facing flow

1. Player approaches the public relay terminal and sees its name, state and interaction prompt.
2. Objective panel explains: inspect terminal, provide generic service component, calibrate.
3. Any eligible player can begin inspection; role suggestions are not requirements.
4. Server validates task availability, eligibility and proximity.
5. Terminal changes to an in-progress state visible to eligible nearby players.
6. A player requests the component handoff; the server verifies legitimate availability and does not trust client inventory claims.
7. One or more players complete a short accessible calibration interaction.
8. Server validates the final submission and marks the task complete once.
9. UI displays a non-economic acknowledgement; terminal enters a completed/cooldown display state.
10. Reset is available only through the test harness or a fresh test session, not as a production player ability.

No exact duration, cooldown or item quantity is fixed here.

## 4. Task state model

Proposed local states:

- **Available** — task can start.
- **Inspecting** — inspection initiated.
- **AwaitingComponent** — inspection accepted; handoff pending.
- **Calibrating** — terminal ready for calibration.
- **Completed** — server accepted final interaction.
- **Interrupted** — cancelled or invalidated before completion.
- **Unavailable** — disabled by test harness or prerequisite failure.

Allowed transitions:
- Available → Inspecting
- Inspecting → AwaitingComponent or Interrupted
- AwaitingComponent → Calibrating or Interrupted
- Calibrating → Completed or Interrupted
- Interrupted → Available (test reset only)
- Completed → Available (test reset only)

All transitions are explicit and server-owned. Unexpected or stale transitions are rejected and logged. Completed cannot be completed again within the same test session.

## 5. Role flexibility

- **Engineer:** suggested lead for inspection/calibration.
- **Scout:** identifies the terminal and guides teammates to the task.
- **Intelligence:** verifies displayed task status.
- **Medic:** supports teammates under normal support rules; no special bonus.
- **Defender:** helps maintain a clear interaction area; no combat advantage.
- **Commander:** coordinates a squad; no privileged completion shortcut.

A player without a suggested role must still be able to complete the core interaction. Test solo and mixed-role participation.

## 6. Server/client responsibility

**Client:** renders prompt, panel and feedback; sends task/action/request identifiers; shows pending state; displays safe rejection reasons.

**Server:** owns task state and transitions; validates player identity from connection context, faction context if applicable, role rules, distance, task state and request rate; verifies required component availability; rejects stale, duplicate, malformed or out-of-order requests; creates one authoritative completion event.

The server must not trust client-provided progress, inventory quantities, completion flags, timestamps or faction ownership assertions.

## 7. Conceptual event contract

Future requests should contain only:
- Stable task identifier.
- Supported action identifier.
- Request identifier for duplicate detection.

The server derives player identity from Roblox connection context. It does not accept a client-supplied user identity as authority.

Accepted transitions record a unique event ID, task ID, previous/next state, server-generated time, actor identity in server-only diagnostics, and validation result. This is in-session test data only; durable persistence is out of scope.

## 8. Duplicate, stale and interruption handling

- Replaying a request ID cannot repeat a transition.
- A second request ID for an already-completed action cannot duplicate completion.
- Requests for old task states are rejected.
- A player leaving mid-interaction cannot permanently lock the task.
- Requests from outside the allowed interaction area are rejected.
- Malformed requests cannot crash the server or expose internal data.
- Excess requests are rate-limited without changing task state.
- Server restart ends the disposable session; no persistence guarantee is implied.

## 9. Mobile UI and accessibility

Use large touch targets and safe-area spacing. Keep task title, state and next action visible. Pair icons with text; never rely on colour alone. Use readable contrast and concise instructions. Show pending state during server validation. Distinguish success, unavailable, too-far, already-completed and rate-limited responses. Avoid rapid tapping, precision cursor movement or long text entry. Test on an agreed Android baseline.

## 10. Acceptance test matrix

| Test | Procedure | Pass condition |
|---|---|---|
| Basic flow | Complete stages in order | Server reaches Completed once; UI matches. |
| Solo | One player completes task | No mandatory second player/role. |
| Mixed roles | Test several role combinations | Suggested roles do not hard-lock progress. |
| Faction neutrality | Repeat as each faction | Same rules and requirements. |
| Too far | Request outside allowed range | Rejected; state unchanged. |
| Duplicate | Replay request ID | No duplicate transition. |
| Stale | Submit action for earlier state | Safely rejected. |
| Concurrent | Two players request same transition | One valid transition; consistent state. |
| Disconnect | Leave during each stage | Task remains recoverable. |
| Malformed | Invalid action/task identifiers | Rejected without crash. |
| Rate limit | Exceed request rate | Excess requests rejected. |
| Mobile | Complete on baseline Android | Touch and feedback usable. |
| Economy isolation | Compare score/inventory/treasury | No changes. |
| Campaign isolation | Compare territory/campaign state | No changes. |

## 11. Evidence record

Record repository commit and branch; disposable place identity; Studio/client version; device model, Android version and resolution; network conditions and client count; test case and result; screenshots/recordings; server output; defects and reproduction steps; reviewer and date.

A headless simulator test alone does not prove Studio, touch UI, networking or live-device acceptance.

## 12. Implementation sequence after gates

1. Complete and review G0 Studio/Rojo validation.
2. Complete G1 route-spine geometry and faction route-parity checks.
3. Create a disposable interaction test place/branch and verify the test harness.
4. Implement only the in-session state machine and server validation for this task.
5. Add minimum touch UI and state feedback.
6. Run all acceptance tests with solo, multiple players and both factions.
7. Review logs and fix duplicate, stale, disconnect and concurrency defects.
8. Obtain review before extending the pattern to other territories.
9. Keep capture, scoring, rewards, persistence and monetisation excluded until separately approved.

## 13. Exit criteria

Technical acceptance requires reviewed G0/G1 evidence; recorded results for every test; authoritative server state under concurrent, duplicate and stale requests; equivalent faction rules; mobile usability on the agreed baseline; no unintended campaign, territory, economy or inventory effects; and reproducible clean-session tests.

Passing this prototype does not approve production deployment or full territory capture. It validates one reusable interaction pattern in a controlled environment.

## Open decisions

1. Final interaction distance and request-rate limits.
2. Task duration and reset/cooldown policy.
3. Whether service components remain test-only or later connect to logistics.
4. Android baseline device and performance budget.
5. Whether task diagnostics may be retained beyond the test session.
6. Which territory interaction should follow after this prototype passes.

All unspecified values and implementation details remain proposals pending review.
