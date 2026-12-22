# WILDLANDS: DIVIDED — Territory Control and Campaign Scoring Audit

**Status:** Engineering/design audit with proposals only. No scoring weights, capture rules or gameplay implementation are approved by this document.
**Audit basis:** TerritoryService, CampaignService, WORLD_BLUEPRINT, DECISIONS_AND_STATUS, Phase 2 greybox specification and economy policy documentation, reviewed 22 December 2026.

## 1. Executive findings

| Area | Verified current state | Consequence |
|---|---|---|
| Territory registry | Five territories are created as Neutral records. | There is no capture, contest, ownership transition or scoring implementation. |
| Territory identity | World blueprint gives each territory a distinct strategic theme and proposed facilities. | These themes are design concepts, not active gameplay effects. |
| Campaign clock | Six fixed phase durations currently total 90 minutes. | Scoring must use campaign time/state from a consistent authoritative clock; variable-duration support remains unresolved in code. |
| Scoring weights | A 40/25/20/15 proposal is listed in the decisions register. | The categories and meaning are not sufficiently defined or approved; do not implement the numbers. |
| WDC rewards | Policy proposes participation, objective contribution and a limited victory component. | These are economy rewards, not yet an approved campaign-score formula. |
| Fairness | Public campaign outcomes must not be purchasable. | Paid WDC, purchased power-ups and paid effects must not change territory influence or score. |

The current territory service is a neutral registry only. No campaign scoring or territory ownership behaviour should be inferred from the five records.

## 2. Separate campaign score from economy rewards

Do not conflate these systems:

- **Campaign score** determines which faction wins the current campaign.
- **WDC rewards** are issued after the result is final and validated.
- **Faction treasury** is a shared balance used for approved communal purchases.
- **Territory state** describes the current map-control state.

A high treasury balance must never increase campaign score. Purchased WDC must not affect objective influence, territory capture, score multipliers or campaign victory. WDC reward calculation must not feed back into the score that determined the reward.

## 3. Recommended scoring principles — PROPOSED

### A. Use a small number of auditable score sources

The first scoring model should be explainable in the results screen and reproducible from server records. Candidate categories:

1. **Territory control:** validated control time or completed control milestones for a territory.
2. **Strategic objectives:** completion of explicitly listed campaign objectives.
3. **Logistics and support objectives:** validated team objectives that support campaign progress without rewarding idle time or repetitive low-value actions.

These categories are a proposed structure, not final weights. The existing 40/25/20/15 entry is underspecified; identify its four intended categories and define each event before considering weights. Do not quietly reinterpret it as an approved formula.

### B. Avoid runaway compounding

- Do not award a permanent score multiplier for each additional territory held.
- Do not allow one controlled territory to multiply the value of every other territory or objective.
- Do not award score merely for holding a territory at the instant the campaign ends; use a documented, time-based or milestone-based method.
- Consider a per-territory campaign score ceiling so one early capture cannot dominate the entire campaign.
- Prevent repeated toggling of ownership from generating repeated capture bonuses.
- Count each objective completion once per campaign unless a repeatable objective is explicitly designed, capped and tested.
- Avoid score based on raw kills, damage, player count alone or time spent idle.
- Use server-owned event records with campaign ID, territory/objective ID, faction, event type and timestamp. Reject client-submitted score claims.

### C. Preserve comeback opportunities without artificial rubber-banding

A trailing faction should have meaningful ways to contest the map through neutral objectives, alternate routes and objectives that remain available throughout the campaign. Do not automatically grant score, damage or resource multipliers merely because a faction is behind.

Comeback opportunities should arise from map design and objective availability, not hidden handicaps. Avoid closing every objective once one faction takes an early lead.

## 4. Territory state model — PROPOSED

The first gameplay model should use explicit states, not a loose boolean owner flag:

`Neutral → Contested → Controlled`

A controlled territory may return to Contested when the opposing faction satisfies the eventual contest condition. A territory may return to Neutral only through a separately defined reset or campaign transition rule.

Before implementation, specify:
- What makes a territory contested.
- What conditions establish control.
- How simultaneous faction presence is resolved.
- Whether control progress pauses, decays or reverses when no eligible players remain.
- Whether a territory can be contested while a capture transition is resolving.
- What happens when the campaign ends during a transition.
- How server interruption and duplicate events are handled.

Do not invent numerical capture times, presence thresholds or cooldowns in this audit. They require map traversal tests and multiplayer playtests.

### Server-authority requirements

- The server derives player faction from validated server state, not client claims.
- The server checks territory identity, current campaign ID and current territory state before accepting a state transition.
- One transition has one stable event ID; retries cannot award score twice.
- State changes and score events must be ordered and recorded consistently.
- Client UI is a display of server state, never the authority for ownership.
- Territory geometry should be metadata/trigger input only; a client cannot declare that a territory is captured by sending a message.

## 5. Five territories: strategic identity without permanent power creep

The blueprint gives the territories different themes. Keep these as strategic identity and future objective variety, not permanent faction combat buffs.

| Territory | Established theme | Safe first-pass design direction |
|---|---|---|
| The Crossroads | Central campaign control | Multiple routes and clear central objective readability. |
| Ironvale | Engineering and infrastructure | Construction/repair objectives may be considered later; no passive global construction-speed bonus. |
| Echo Research | Intelligence and research | Information objectives must be limited to approved, fair, server-authorised information; no paid or unrestricted enemy reveal. |
| Riverbend | Transport and supply | Logistics objectives and route access; no permanent resource multiplier that compounds treasury advantage. |
| Glacier Pass | Mountain passage | Route-control and observation objectives; avoid making one faction's homeland dependent on a single chokepoint. |

The facility ideas in the world blueprint are proposed. They are not implemented and should not create permanent territory bonuses until each is separately designed and balanced.

## 6. Scoring event integrity and settlement

Recommended logical pipeline:

`Validated Gameplay Event → Campaign Event Ledger → Score Projection → Final Result Snapshot → Reward Settlement`

- The event ledger is the source of truth; the displayed scoreboard is a projection.
- Events are tied to a stable campaign ID and unique event ID.
- Duplicate events are ignored idempotently.
- Score snapshots can be rebuilt from accepted events for audit/recovery.
- Campaign finalisation freezes the score snapshot once.
- WDC rewards are calculated only after the final result is validated.
- Reward settlement uses the separate idempotent ledger described in the economy architecture.
- A server restart must not reset the score to zero or pay rewards twice. Durable persistence is not currently implemented.

Do not make cross-DataStore operations appear atomic. The score ledger, campaign result and player/faction reward records need a tested recovery design before production use.

## 7. End-of-campaign result rules still required

Before scoring implementation, define:
- Exact score categories and what counts as a valid event.
- Whether territory score is time-based, milestone-based or a combination.
- Per-territory and per-objective caps.
- Treatment of contested territory at campaign end.
- Tie handling and whether a draw is possible.
- What happens when one faction has no eligible players remaining.
- Server outage and incomplete campaign handling.
- Whether results are final immediately or require a short reconciliation state.

A draw should not be resolved by random selection or an unannounced hidden rule. Publish the tie policy before a campaign begins.

## 8. Test matrix

| Test | Expected property | Current evidence |
|---|---|---|
| Neutral territory | No faction receives control score | Registry only; no scoring |
| Valid control transition | One server-authorised transition | Not implemented |
| Duplicate transition/event | No duplicate score | Not implemented |
| Simultaneous faction contest | Deterministic, documented outcome | Not implemented |
| Repeated ownership toggling | No repeatable bonus exploit | Not implemented |
| One faction controls several territories early | No unbounded multiplier compounding | Not implemented |
| Late campaign comeback | Open objectives remain meaningful | Not implemented |
| Server restart | Score/event history recovers consistently | Not implemented |
| Campaign ends during contest | Result follows published end-state rule | Not implemented |
| Purchased WDC or power-up | No public campaign score/influence advantage | Policy only; no purchase code |
| Equal final score | Published draw/tie rule is applied | Not defined |

## 9. Implementation gates

1. Keep G0 Studio/Rojo validation as the prerequisite for actual map geometry.
2. Approve the score categories and clarify the existing 40/25/20/15 proposal before using any weights.
3. Define territory state transitions and objective event validity without adding numerical thresholds by guesswork.
4. Build a pure, deterministic score-calculation module against mock event records before connecting it to live territory state.
5. Add tests for duplicate events, ownership toggles, score caps, ties, restarts and reward separation.
6. Only then connect server-authoritative territory state and campaign finalisation.

No territory capture code, score values, WDC reward values, DataStore schema, paid product, world geometry or live gameplay change is included here. No PR merge is performed.
