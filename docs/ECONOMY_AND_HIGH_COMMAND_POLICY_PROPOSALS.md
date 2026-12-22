# WILDLANDS: DIVIDED — Economy and High Command Policy Proposals

**Status:** PROPOSED — decision framework only. Nothing in this document is approved policy or implemented behaviour.
**Branch:** `integration/phase-2-docs-on-foundation`
**Purpose:** Convert the open economy and leadership decisions into testable options without inventing live prices, Robux amounts, product IDs or gameplay effects.

## 1. Decision status and guardrails

The following are already confirmed design constraints and are not reopened here:

- WDC is the shared faction-economy currency. It cannot buy personal power-ups.
- WDC may be earned through campaigns and purchased only as fixed, clearly disclosed store packages.
- Both winning and losing factions receive meaningful campaign rewards; the losing faction is not reduced to zero.
- Personal power-ups are Robux-only, standard skills have free practice samples, and unused purchased tokens persist across campaigns.
- OVERDRIVE is the single premium exception without a free sample; its exact effect and price remain unapproved.
- Faction fundraisers use voluntary WDC contributions. No paid votes or direct Robux donations.
- Faction identity changes are shared unlocks funded by a communal fundraiser and applied to all faction members.
- One elected Captain and up to three distinct General offices; leadership does not grant paid combat advantages.
- Public campaign outcomes must not be purchasable.

Every recommendation below remains **PROPOSED** until explicitly approved and validated in playtests.

## 2. WDC campaign rewards

### Recommended reward model

Use a transparent, server-calculated reward with three components:

1. **Participation floor:** a modest reward for meaningful participation, available to either faction.
2. **Objective contribution:** additional reward based on verified team objectives and useful role activity, with per-player and per-campaign caps.
3. **Victory bonus:** a limited bonus for the winning faction, deliberately smaller than the combined participation and objective pool.

This structure rewards winning without making defeat economically catastrophic. Do not reward raw damage, kills or time spent idle as the primary measure.

### Anti-snowball controls

- Keep the victory bonus modest relative to the total reward pool.
- Give the losing faction a non-zero participation and objective reward.
- Apply diminishing returns or caps to repeated contribution from a single player.
- Do not multiply rewards based on a faction's existing treasury balance.
- Do not grant extra WDC for spending Robux or buying power-ups.
- Use a campaign ID and idempotent reward ledger so retries cannot pay twice.
- Publish the reward formula and any caps in the campaign results screen.

**Still unresolved:** exact WDC values, objective weights, participation threshold, caps and whether campaign length scales rewards. These require telemetry and playtesting; do not set production numbers by guesswork.

## 3. WDC store packages

**PROPOSED structure:** a small set of fixed-quantity packages, each showing the exact WDC amount and Robux price before purchase.

- No randomised quantities, bonus-wheel mechanics or loot crates.
- No time-limited pressure prompts or fake discounts.
- No package that directly buys a personal power-up.
- No automatic contribution to a fundraiser after a WDC purchase.
- Clearly distinguish purchased WDC from earned WDC in transaction history if platform or policy requirements make that distinction necessary.
- Review regional pricing and platform rules before any live configuration.

**Blocked pending approval:** package quantities, Robux prices, product IDs, regional pricing configuration and purchase UI.

## 4. Fundraiser lifecycle and contribution policy

### Recommended lifecycle

`Proposed → Voting → Active → Completed`

A fundraiser may instead move to `Cancelled` or `Expired` only under a rule shown before members contribute.

### Recommended campaign-end treatment

Use two distinct scopes:

- **Faction-persistent identity packages:** carry the exact fundraiser progress forward between campaigns. The unlocked identity remains a faction asset.
- **Campaign-scoped equipment projects:** close at campaign end. If the project was not completed, refund each contributor's unspent contribution proportionally to their recorded contribution.

Do not mix these rules within one fundraiser. Display the scope and campaign-end treatment on the confirmation screen before a player contributes.

### Contribution safeguards

- One active fundraiser per faction at a time for the initial release.
- Contributions are voluntary and require a separate confirmation.
- No recurring or automatic contributions.
- Show target, raised amount, project scope, campaign-end rule and contribution ledger.
- Proposed initial per-player contribution cap: **10% of the fundraiser target**. This is a fairness starting point, not an approved value; playtests may justify a different cap or no cap.
- Rate-limit contribution attempts and prevent contributions after completion, expiry or faction departure.
- Record each contribution with a unique transaction ID and reconcile wallet/treasury writes after failures.
- The Captain may propose a project but cannot withdraw funds or bypass the vote.
- A fundraiser cannot be created solely to transfer treasury value to a player.

## 5. Fundraiser voting and identity activation

**Recommended proposal:** use one eligible faction member, one vote, with no paid weighting.

- Eligibility: account is currently in the faction and has participated meaningfully in the current campaign. Define the exact activity threshold before implementation.
- Voting window: show a server-owned countdown and allow a vote change until the window closes.
- Approval: simple majority of valid votes cast, provided at least **30% of eligible voters** participate.
- If quorum is not reached, the proposal closes without spending WDC.
- Tie: proposal fails; the Captain may submit a revised proposal in a later voting window.
- Once a package is unlocked, a separate activation vote selects whether it becomes the active faction identity.
- The active identity applies to all faction members, including non-contributors.
- A Captain cannot force an identity change or repeatedly reopen a failed vote without a cooldown.

The 30% quorum and simple-majority rule are **PROPOSED**, not approved. The final policy should be tested against faction sizes and inactive-player patterns.

## 6. Captain election proposal

### Recommended defaults

- One Captain per faction.
- Election term: one campaign, ending at campaign completion.
- Election opens during a clearly announced pre-campaign or campaign staging period, not during active combat.
- One eligible member receives one vote. No paid votes, purchased candidacy or Robux-based influence.
- Candidate must be an active faction member and must accept nomination.
- Voting is secret; the final result and turnout are public.
- A candidate must receive more than half of valid votes to win. If no candidate reaches that threshold, hold a runoff between the two leading candidates.
- If the runoff ties, use a short, announced revote. If still tied, the Captain office remains vacant until the next election window; do not choose randomly.
- If no candidate is available, the faction continues with no Captain and the non-leadership gameplay remains available.

### Eligibility still to define

The exact minimum account age, faction tenure, recent activity threshold and anti-alt safeguards must be decided after reviewing Roblox platform requirements and the actual player population. Do not introduce invasive identity checks.

## 7. General appointment and removal proposal

The Captain may nominate up to three Generals, one for each office:

1. General of Defence and Security.
2. General of Logistics and Procurement.
3. General of Operations and Intelligence.

**Recommended appointment rule:** each nomination is voted on separately by eligible faction members. Require the same proposed 30% quorum and simple majority used for fundraiser approval. If rejected, the office remains vacant and the Captain may nominate a different eligible member after a short cooldown.

**Recommended removal rule:**

- The Captain may request a General's resignation or initiate a member-confidence vote, but cannot silently revoke an office for personal reasons.
- Members may initiate a confidence vote if a proposed participation threshold is met.
- A successful removal vote immediately revokes the office permissions.
- A General may resign at any time.
- When the Captain's term ends or the Captain leaves the faction, all General appointments end with the term; the next Captain may renominate members.
- Emergency server moderation and anti-abuse actions remain separate from faction politics.

The exact confidence-vote threshold, cooldown, General term and appointment quorum remain **PROPOSED**.

## 8. Leadership permission boundaries

| Action | Captain | General | Ordinary member |
|---|---|---|---|
| Set faction priorities | Coordinate | Advise within office | Participate |
| Propose fundraiser | Yes | Recommend only | Suggest |
| Approve fundraiser | No unilateral approval | Vote as eligible member | Vote as eligible member |
| Spend treasury | No unilateral spending | No | No |
| Nominate Generals | Yes | No | No |
| Approve General appointment | Vote as eligible member | Vote as eligible member | Vote as eligible member |
| Directly change faction identity | No | No | No |
| Coordinate assigned role/squad | Yes | Within office | Squad participation |
| Grant combat stats or paid authority | No | No | No |

All commands and permissions are server-authoritative. A title, uniform or insignia is not proof of permission.

## 9. Identity package catalogue

**Recommended catalogue structure:** coherent packages rather than disconnected individual items. Each package preview should show a full faction member, banner, headquarters flag and insignia at mobile viewing scale.

Package dimensions:

- Banner pattern and symbol.
- Insignia shape, placement and contrast.
- Uniform colourway and camouflage.
- Helmet and backpack appearance.
- Headquarters flags, signage and decorative markings.

Requirements:

- Frostguard and Verdant retain their default identity at no cost.
- Each package must preserve strong faction recognition and role readability.
- Avoid arbitrary user-uploaded symbols or text in the first release.
- Unlocked packages remain available to the faction.
- Only one package is active at a time.
- A separate faction vote is required to activate a different unlocked package.
- All members receive the active package visually, regardless of contribution history.

Package names, art, WDC targets and the number of launch packages remain unapproved.

## 10. Power-up catalogue policy

Before any standard power-up is sold, its public catalogue entry must disclose:

- Exact effect and eligible role.
- Duration and cooldown.
- Activation conditions and token consumption.
- Campaign and mode restrictions.
- Known limitations and counterplay.
- Whether the token is single-use or has another explicit lifecycle.

Standard samples are practice-only and must not generate campaign rewards, WDC, progression or competitive entitlements. Samples should be available without a purchase prompt blocking the practice flow.

OVERDRIVE remains separate: no sample, one-use premium token, persistent until used, and full disclosure before purchase. Its effect must be designed and balance-tested before a price is considered.

## 11. Approval checklist before implementation

| Decision | Current status |
|---|---|
| Reward formula and exact WDC values | UNKNOWN |
| WDC package quantities and Robux prices | UNKNOWN |
| 10% proposed contribution cap | PROPOSED |
| Identity fundraiser progress carries over | PROPOSED |
| Equipment fundraiser refunds at campaign end | PROPOSED |
| 30% voting quorum | PROPOSED |
| Simple-majority approval | PROPOSED |
| Captain term of one campaign | PROPOSED |
| Captain runoff and tie procedure | PROPOSED |
| General appointment and removal rules | PROPOSED |
| Identity catalogue contents and targets | UNKNOWN |
| Power-up catalogue, effects and cooldowns | UNKNOWN |
| OVERDRIVE effect and price | UNKNOWN |
| Roblox product IDs and live purchase setup | BLOCKED pending explicit approval |

## 12. Implementation gate

Do not implement elections, fundraiser spending, reward values or purchase processing until the relevant policy rows are approved.

The next safe engineering task after policy approval is a non-monetary, testable state model: validation functions and state-transition tests using mock data only. Before adding services, inspect the current server bootstrap and test harness on the exact target branch. Live DataStores, Robux products, receipt processing, publishing and PR merging remain separate approval gates.
