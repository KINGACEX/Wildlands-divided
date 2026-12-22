# WILDLANDS: DIVIDED — Campaign Lifecycle and Faction Fairness Audit

**Status:** Engineering audit and policy recommendations. This document does not approve new gameplay rules or claim implementation.
**Audit basis:** Repository foundation source and current Phase 2 economy/High Command documentation, reviewed 22 December 2026.

## 1. Executive findings

| Area | Verified current state | Risk / limitation |
|---|---|---|
| Campaign duration | Config declares a 90-minute default and 60–120-minute bounds. | CampaignService phase lengths are fixed to 90 minutes, regardless of configured duration. |
| Phase progression | Server-owned clock derives phase from elapsed time. | No durable campaign record or restart recovery. |
| Campaign completion | Service marks the campaign complete, then creates a new campaign. | Results and handover are not durably preserved; no finalisation/reward ledger exists. |
| Faction assignment | New players are assigned to the currently smaller faction, with deterministic tie-break. | No campaign-scoped membership lock, reconnect continuity or leaver policy. |
| Faction balancing | Assignment happens on join and existing valid Team assignments are retained. | No ongoing balance controller, mid-campaign transfer policy or evidence of live population fairness. |
| Rewards | Design documents specify a victory component and non-zero losing-faction participation/objective rewards. | No reward implementation, exact amounts, validation telemetry or duplicate-claim ledger exists. |

This is a documentation and code audit, not a live exploit test. The current foundation smoke test checks the default 90-minute snapshot and initial faction balancing; it does not test variable-duration phase timing, campaign restart recovery, faction switching or reward settlement.

## 2. Campaign duration and phase schedule

### Verified discrepancy

`GameConfig` defines:
- `CampaignDurationSeconds = 90 * 60`
- `MinimumCampaignDurationSeconds = 60 * 60`
- `MaximumCampaignDurationSeconds = 120 * 60`

`CampaignService` currently uses fixed phase durations:
- Mobilisation: 10 minutes
- Initial Expansion: 15 minutes
- Main Campaign: 25 minutes
- Escalation: 15 minutes
- Final Phase: 15 minutes
- Results: 10 minutes

These sum to 90 minutes. `createCampaign()` copies the configured duration into the campaign record, but `updatePhase()` uses the fixed phase schedule. Therefore the snapshot duration can disagree with actual phase timing if the configuration changes from 90 minutes.

### Recommended correction — PROPOSED

Use the configured campaign duration as the authoritative total. Preserve the existing phase proportions by scaling each phase against the 90-minute baseline, then assign any rounding remainder to the final phase. Validate that the configured duration is an integer within the declared 60–120-minute bounds before a campaign starts.

Required tests:
- 60-, 90- and 120-minute configurations reach completion at their configured total duration.
- Every phase has a positive duration and phase end timestamps are monotonic.
- The sum of phase durations equals the configured campaign duration exactly.
- A delayed scheduler tick advances to the correct phase without replaying earlier phases.
- Invalid duration configuration fails safely rather than creating a malformed campaign.

Do not change the default 90-minute experience as part of this correction.

## 3. Campaign lifecycle and recovery

### Recommended logical lifecycle — PROPOSED

`Scheduled → Mobilisation → Active Phases → Results → Finalising → Finalised → Next Campaign`

The existing six phase names can remain. The additional finalisation states describe durable settlement and handover; they are not currently implemented.

Before a campaign is considered finalised:
1. Freeze the final territory/objective snapshot using server-authoritative state.
2. Determine the result once, using a stable campaign ID.
3. Persist the result and reward-calculation inputs.
4. Apply each eligible player/faction reward through an idempotent ledger keyed by campaign ID and recipient.
5. Mark settlement complete only after all required records reconcile.
6. Preserve the completed result for history before starting the next campaign.

If the server restarts or a persistence operation fails, recovery must resume from the last durable state. It must not silently discard results, issue rewards twice or start a new campaign before the previous one is safely finalised.

**Implementation boundary:** no DataStore schema, reward values, persistence service or automatic campaign handover is approved by this audit.

## 4. Faction membership and population fairness

### Current behaviour

The foundation assigns an unassigned joining player to the smaller faction. If counts tie, the player's UserId parity selects a faction. An already-valid Team assignment is retained. This is a reasonable initial balancing primitive, but it is not sufficient to govern membership throughout a campaign.

### Recommended safeguards — PROPOSED

- Bind each player's faction assignment to a specific campaign ID once campaign participation begins.
- On reconnect, restore the same campaign assignment rather than re-running the smaller-faction algorithm.
- Do not permit voluntary faction switching during an active campaign. Any future exception for severe population imbalance must be server-controlled, announced, limited and tested against collusion and reward farming.
- A player who leaves and rejoins must not receive a fresh campaign reward, reset contribution cap or new faction assignment.
- New arrivals without a campaign assignment may be allocated to the smaller faction, subject to a server-side population cap and a clear campaign eligibility boundary.
- Do not remove players from a faction merely to force exact numerical equality after a campaign has begun.
- Track faction population, active participation and disconnect rates separately. Headcount parity alone does not establish gameplay parity.
- Keep all assignment decisions server-authoritative; never accept a client-selected faction as proof of eligibility.

The exact campaign lock moment, late-join eligibility, population cap, emergency transfer threshold and leaver/rejoin grace rules remain **UNKNOWN / require owner approval**.

## 5. Reward fairness and anti-snowball controls

The existing economy design already establishes the intended reward direction: both factions receive rewards, the winning faction receives a limited victory component, and the losing faction retains participation/objective rewards.

The following implementation checks are recommended and do not set any numeric reward values:

- Calculate rewards from validated campaign results and meaningful, server-recorded participation/objective activity; do not reward idle time alone.
- Use per-player and per-campaign caps once values are approved.
- Do not scale rewards upward based on the faction's existing treasury balance.
- Do not let a purchased WDC balance increase campaign reward multipliers.
- Use a unique campaign settlement ID and idempotent recipient ledger so retries cannot duplicate rewards.
- Define how disconnects, late joins, AFK periods, moderation removals and server outages affect eligibility before implementation.
- Publish the final reward formula and caps in the results UI after they are approved.

Exact WDC amounts, weights, eligibility thresholds, caps and campaign-length scaling remain **UNKNOWN / not approved**.

## 6. Test matrix before campaign expansion

| Test | Expected property | Current evidence |
|---|---|---|
| 60/90/120-minute schedule | Actual phase schedule matches configured total | Not tested |
| Delayed scheduler tick | Correct phase derived from elapsed time | Not tested |
| Server restart during a phase | Campaign resumes from durable state | Not implemented |
| Restart during settlement | No duplicate or lost reward | Not implemented |
| Duplicate finalisation request | Same campaign result/reward applied once | Not implemented |
| Player disconnect/rejoin | Campaign faction assignment remains stable | Not implemented |
| Join during active campaign | Eligibility and faction assignment follow approved boundary | Not implemented |
| Attempted faction switch | Server rejects or applies only approved exception | Not implemented |
| Repeated leave/rejoin | No reward or cap reset | Not implemented |
| Uneven faction activity | Reward model does not compound treasury advantage | Design only |

## 7. Approval and implementation gates

1. **G0 remains first:** complete the existing Studio/Rojo workflow and establish the real place/geometry ownership and test environment.
2. **Campaign policy lock:** approve campaign lock timing, late joins, reconnect rules, leaver treatment and any emergency balancing exception.
3. **Lifecycle implementation:** add a testable campaign state model and durable recovery only after the persistence design is reviewed.
4. **Reward implementation:** keep production WDC values blocked until reward formula and eligibility are approved; test with mock data first.
5. **Validation:** add deterministic tests for timing, state transitions, retries, disconnects and faction-switch attempts before expanding into live campaign systems.

No live DataStore changes, purchases, Robux products, prices, world geometry, gameplay code or PR merges are part of this audit.
