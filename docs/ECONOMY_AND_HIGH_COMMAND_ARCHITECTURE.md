# WILDLANDS: DIVIDED — Economy and High Command Architecture

**Status:** Architecture proposal only. No purchase, persistence, election, treasury or gameplay systems are implemented by this document.
**Parent design:** `docs/MONETIZATION_DESIGN.md`
**Implementation target:** Roblox/Luau, server-authoritative, mobile-first.

## 1. Scope and non-goals

This document translates the approved design direction into an implementation sequence and service boundaries.

In scope:
- Wildlands Credits (WDC) wallet and campaign rewards.
- Robux WDC packages through the official in-experience store.
- Robux-only personal power-up purchases, free standard samples and persistent unused entitlements.
- The exceptional OVERDRIVE premium single-use token.
- Faction Treasury and communal fundraisers.
- Faction-wide identity packages.
- One elected Captain and up to three distinct General offices per faction.
- Founder's Command Collection cosmetic Game Pass.

Not in scope:
- Setting final Robux prices, WDC package amounts, fundraiser targets or campaign reward amounts.
- Activating power-up effects or specifying final combat balance.
- Adding vehicles, tanks or war-bots to live campaigns.
- Creating live Roblox catalogue products or publishing the experience.
- Changing existing faction, campaign or territory rules.

## 2. Core economy rules

### Currency separation

**WDC** is the only currency used for faction fundraisers. Players may receive WDC from campaign outcomes and objective participation, or purchase fixed, clearly disclosed WDC packages using Robux in the official store.

**Personal power-ups are Robux-only.** WDC cannot purchase, unlock, replenish or upgrade a personal power-up. Standard power-ups have a free sample in a controlled practice environment. OVERDRIVE is the single exception: no free sample, premium price, one-use token.

Faction fundraisers do not accept direct Robux contributions. A player who chooses to buy WDC may voluntarily contribute those credits, but the fundraiser itself is denominated and accounted for only in WDC. No paid votes or leadership purchases.

### Campaign reward principle

Award WDC after a campaign result is final and validated by the server. The winning faction receives a victory component. The other faction still receives a smaller participation/objective component so losing repeatedly does not permanently remove its ability to participate in the faction economy.

Exact amounts are **UNKNOWN / not approved**. Rewards must be tuned using campaign length, objective participation, exploit testing and inflation simulations. Do not reward idle time alone.

### No pay-to-win rule

Robux-funded WDC must not let a faction exceed public-campaign deployment caps or purchase exclusive competitive access. Faction-funded assets are shared assets governed by the same server-side caps, availability rules and upkeep rules for both factions. **Paid personal power-ups are not approved for use in public competitive campaigns.** A balance test alone is not sufficient to establish fairness. Until a separate policy decision defines a permitted non-competitive effect and demonstrates parity, purchased power-up tokens and OVERDRIVE must remain unavailable in public campaigns. No paid effect may improve damage, protection, movement, objective speed, information access, territory influence, deployment priority or team resources in public campaigns.

## 3. Proposed service boundaries

Keep services narrow and server-owned. These are proposed module boundaries, not a mandate to create duplicate services if the repository later reveals an existing equivalent.

| Proposed service | Responsibility | Must not do |
|---|---|---|
| WalletService | Read and mutate player WDC through validated server operations | Trust client-submitted balances or prices |
| RewardService | Calculate and issue final campaign WDC rewards once | Reward unverified client claims |
| MonetizationService | Validate Roblox receipts and grant WDC packages / pass entitlements | Grant from a client RemoteEvent |
| AbilityInventoryService | Store owned power-up tokens, samples and activation state | Treat sample access as paid ownership |
| FactionTreasuryService | Track faction WDC, contributions and spending ledger | Permit direct client balance writes |
| FundraiserService | Create, approve, progress, complete or expire fundraisers | Spend without a valid state transition |
| FactionIdentityService | Manage unlocked and active faction identity package IDs | Accept arbitrary client-provided assets or symbols |
| LeadershipService | Elections, appointment approvals, office assignments and permissions | Trust client role claims |
| AuditService (shared utility) | Structured records for purchases, rewards, treasury and leadership mutations | Store unnecessary personal data |

Before implementation, inspect the current server bootstrap and module discovery pattern. Do not add these modules until the bootstrap wiring and existing service conventions are confirmed.

## 4. Persistence model

Use server-owned persistent records with explicit schema versions. DataStore access must be protected by retry/backoff, request budgets, validation and safe failure behaviour.

Suggested logical records:

### Player profile
- SchemaVersion
- UserId
- WdcBalance
- OwnedPowerUpTokens: product/ability ID, quantity, acquisition receipt ID, acquisition timestamp
- Activated/consumed token ledger
- GamePassEntitlements cache (revalidated against Roblox ownership when necessary)
- LastRewardedCampaignId
- Revision / update metadata

Do not store secrets or trust a client copy of this record.

### Faction record
- FactionId
- TreasuryWdc
- UnlockedIdentityPackageIds
- ActiveIdentityPackageId
- CurrentCampaignId
- Revision

### Fundraiser record
- FundraiserId
- FactionId
- CampaignId or persistence scope
- ProjectId from server catalogue
- TargetWdc
- RaisedWdc
- Status: Proposed, Voting, Active, Completed, Cancelled, Expired
- CreatedByCaptainUserId
- Contribution ledger keyed by user and transaction
- Approval/vote record
- CreatedAt / UpdatedAt

### Leadership record
- FactionId
- CaptainUserId
- ElectionId
- GeneralOfDefenceUserId
- GeneralOfLogisticsUserId
- GeneralOfOperationsUserId
- Appointment approval records
- Term / expiry metadata
- Revision

All records require migration handling and safe defaults. Do not assume DataStore writes are atomic across separate player and faction keys. Define a transaction/reconciliation strategy before enabling contributions that debit a player and credit a faction.

## 5. Robux purchase processing

Use Roblox's server-side purchase receipt flow for developer products. The server must validate the product ID against a server-owned catalogue and grant each receipt exactly once. Persist receipt identifiers and grant state so retries do not duplicate WDC or power-up tokens. Return purchase completion only after the grant is durably recorded; on transient persistence failure, leave the receipt eligible for retry.

Game Pass ownership is a separate entitlement check. The Founder's Command Collection should grant only the exact cosmetic entitlements listed in the approved catalogue. Do not use client-provided claims as proof of ownership.

Do not create product IDs or prices in this design phase. Store products are blocked until a human approves the catalogue, price points, disclosures and platform setup.

## 6. Power-up lifecycle

### Standard power-up
1. Player can use a free sample in a controlled, non-rewarding practice context.
2. The store shows exact effect, duration, limitations, cooldown and price.
3. Purchase is made with Robux through the platform flow.
4. Server receipt processing grants a persistent token/entitlement.
5. The token remains inventory-only until a separate public-campaign eligibility policy is explicitly approved.
6. Any permitted activation mode must be server-validated and must not transfer practice benefits or rewards into public campaigns.
7. Server validates and consumes it according to the approved token lifecycle.
8. Unused purchased tokens persist across campaign boundaries.

### OVERDRIVE
- Robux-only, premium-priced, single-use token.
- No free sample.
- Full effect and limitations must be disclosed before purchase.
- Remains owned until activation; not automatically consumed at campaign start/end.
- The final role-specific effect remains unapproved pending balance design and tests.

Samples must not issue rewards, progress or persistent competitive entitlements.

## 7. Fundraiser lifecycle

Recommended state machine:

`Proposed → Voting → Active → Completed`

Possible exits: `Voting → Cancelled`; `Active → Expired` or `Cancelled` only under disclosed rules.

1. Captain selects a project from a server-owned catalogue and proposes a fundraiser.
2. Faction members vote on the project/package. The voting threshold and eligibility rules must be set before implementation.
3. If approved, the fundraiser becomes Active.
4. Members voluntarily contribute WDC. The server validates balance and fundraiser status, then records the debit and contribution.
5. At the target, the server uses an idempotent completion state machine and durable reconciliation to mark the fundraiser complete and grant the shared unlock exactly once. Do not imply a cross-key atomic transaction: the player debit, faction credit and unlock may span separate DataStore keys. Contributions must remain disabled until a tested debit/credit recovery protocol is defined; completion must be retry-safe after partial failure.
6. All members can inspect fundraiser progress and aggregate totals. A player's own contribution history may be shown privately to that player. Do not expose a named per-player contribution leaderboard or individual balances by default; any additional disclosure requires a separate privacy review and explicit design approval.

### Proposed cross-record contribution recovery protocol

This is a design requirement, not implemented transaction code. Before contributions are enabled, define and test a durable per-contribution transaction journal with a globally unique server-generated transaction ID and explicit states such as `Prepared`, `PlayerDebited`, `TreasuryCredited`, `Completed` and `Reversed`.

- Validate faction membership, fundraiser state and available WDC on the server before creating a journal entry.
- Make every wallet and treasury mutation idempotent against the same transaction ID; retries must return the recorded result rather than applying a second debit or credit.
- Record the intended amount, player/faction/fundraiser identifiers, state transitions and timestamps. Do not trust a client-generated transaction ID or amount.
- Reconcile incomplete journal entries after transient failures and on a controlled recovery path. A transaction must never be reported as completed while only one side of the transfer is durable.
- If the debit succeeds but the credit cannot be completed, retry the credit from the journal. If the operation must be reversed, use a separately journaled, idempotent compensating credit and retain the audit trail.
- Prevent concurrent contributions from overshooting the target or spending the same wallet balance twice; use server-side serialization/conditional updates and re-check state at each transition.
- Keep contributions disabled if the journal or reconciliation process is unavailable or its state is ambiguous.

The exact storage layout, locking/serialization strategy, retention policy and recovery operator workflow remain **PROPOSED** and require implementation tests before E2.

One active fundraiser per faction is the initial limit. No Robux donations or paid votes. No contribution shaming, forced contributions or hidden auto-contributions.

### Campaign-end handling

**Decision still required before implementation:** either carry exact progress into the next campaign or refund contributions proportionally. The same rule must be shown before contribution and applied consistently. Do not silently switch rules. For the first implementation, recommend carry-over only if the fundraiser is explicitly faction-persistent; otherwise refund with a tested reconciliation process.

## 8. Faction identity packages

Identity changes are shared faction unlocks, not individual purchases. The default Frostguard and Verdant identities remain available as baseline identities. A faction that wants a different shared appearance must complete a communal WDC fundraiser for an approved identity package.

Packages cover:
- Banner patterns and symbols.
- Insignia shapes and placements.
- Uniform colour combinations and camouflage.
- Helmet and backpack appearance.
- Headquarters flags, signage and decorative markings.

After a package is unlocked, the faction votes on whether to make it active. The resulting active identity applies faction-wide, including to non-contributors. The unlock remains available in future campaigns. The Captain cannot spend treasury funds or change the active identity unilaterally.

All identity assets must preserve team readability, mobile visibility and platform/community standards. Use a curated catalogue; do not allow arbitrary uploaded symbols or arbitrary text in the first release.

## 9. High Command and permissions

Each faction has exactly one Captain office and up to three distinct General offices:

| Office | Core permissions |
|---|---|
| Captain | Lead faction, propose fundraisers, nominate Generals, coordinate priorities |
| General of Defence and Security | Coordinate defensive squads and security readiness |
| General of Logistics and Procurement | Coordinate supply, transport, construction support and approved asset readiness |
| General of Operations and Intelligence | Coordinate objectives, reconnaissance reporting and operational planning |

### Election and appointment proposal

- Captain is elected by eligible faction members.
- Election opens and closes on server-owned timestamps.
- One eligible player receives one vote; no paid vote weighting.
- Candidate eligibility, tie-break, quorum and term duration are **not yet approved**.
- Captain nominates up to three Generals, one per office.
- Each appointment requires a transparent member approval vote.
- Factions may operate with vacant General offices.
- Leadership change revokes previous permissions immediately and safely.
- Leadership roles confer coordination permissions and cosmetic rank identity, not superior combat stats or purchasable authority.

Do not implement election timing or thresholds until the design owner approves the policy.

## 10. Abuse, integrity and failure handling

Required protections:
- Validate all RemoteEvent inputs, user eligibility, role, campaign and faction membership on the server.
- Rate-limit contributions, proposals, votes and activation requests.
- Use idempotency keys for receipts, campaign rewards, contributions and fundraiser completion.
- Prevent duplicate rewards when campaign completion handlers retry.
- Prevent spending beyond treasury balance or fundraiser target.
- Prevent a player from contributing to another faction or changing faction mid-transaction.
- Record auditable before/after balances and transaction reasons.
- Never expose another player's private profile data.
- Fail closed for purchase or spending operations when persistence is unavailable.
- Provide reconciliation for partial failures between player wallet and faction treasury.
- Ensure leadership permissions are recomputed from authoritative records, not client attributes.

## 11. UI surfaces

Mobile-first screens:
- Personal wallet and transaction history.
- Store with fixed WDC packages and clear Robux prices.
- Power-up catalogue with sample / purchase / owned / ready states.
- Faction Treasury dashboard.
- Fundraiser catalogue, details, vote and contribution flow.
- Faction identity preview and active package display.
- Captain election screen.
- General appointment and office dashboard.
- Public command roster showing office holders and vacancies.

Do not interrupt active combat with purchase prompts. Keep donation/contribution actions voluntary and separate from combat controls.

## 12. Implementation phases and acceptance gates

### Phase E0 — Policy lock (design only)
Resolve reward amounts, WDC package sizes, fundraiser campaign-end policy, election eligibility/quorum/term, contribution limits, product catalogue and pricing. No code until decisions are approved.

### Phase E1 — Non-monetary data model
Create typed configuration/catalogue definitions and server-only service skeletons after auditing bootstrap conventions. No live Robux products. Add tests for validation and state transitions.

### Phase E2 — WDC earning and treasury in test mode
Implement server-authoritative WDC rewards and test-only fundraiser transactions. Test retries, duplicate requests, faction switches and persistence failures.

### Phase E3 — Leadership
Implement elections and appointments only after policy lock. Test ties, disconnects, term expiry, removals and permission revocation.

### Phase E4 — Identity packages
Implement catalogue preview, communal unlock and faction-wide application. Validate mobile readability and asset approval.

### Phase E5 — Monetisation integration
Only after explicit approval: configure Robux products, receipt processing, Game Pass entitlement checks, purchase disclosures and end-to-end sandbox tests. No real product creation or pricing without approval.

### Acceptance criteria
- No client can mint WDC, grant power-ups, complete a fundraiser or assign leadership.
- Each receipt and campaign reward is granted once, including after retries.
- Unused purchased power-up tokens persist across campaigns.
- WDC cannot buy personal power-ups.
- Faction identity changes require a completed communal fundraiser and the required faction approval.
- Completed identity packages apply to every faction member.
- Treasury mutations have an auditable ledger.
- Captain and General permissions match their offices and are revoked on leadership change.
- No paid vote, paid command authority or paid public-campaign deployment advantage exists.
- Tests cover persistence errors, concurrency, duplicate requests and mobile UI flows.

## 13. Open decisions

| Decision | Status |
|---|---|
| WDC reward amounts and formula | UNKNOWN |
| WDC Robux package sizes and prices | UNKNOWN |
| Fundraiser target prices | UNKNOWN |
| Fundraiser progress at campaign end: carry over or refund | UNKNOWN |
| Fundraiser voting threshold and eligible voters | UNKNOWN |
| Captain election duration, quorum and tie-break | UNKNOWN |
| General appointment voting threshold | UNKNOWN |
| Leadership term, removal and vacancy rules | UNKNOWN |
| Power-up catalogue, exact effects and cooldowns | UNKNOWN |
| OVERDRIVE exact effect and price | UNKNOWN |
| Game Pass exact cosmetic contents and price | UNKNOWN |
| Vehicle/bot deployment caps and upkeep | UNKNOWN |

No prices, product IDs, effects, election thresholds or campaign reward amounts are invented in this document. All remain subject to approval and playtesting.
