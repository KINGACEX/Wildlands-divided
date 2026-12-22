# WILDLANDS: DIVIDED — Decisions and Status Register

This register records owner-confirmed design decisions separately from proposals and verified implementation. A confirmed design decision does not mean its feature is implemented.

## Established foundation

| Decision | Status | Notes |
|---|---|---|
| WILDLANDS: DIVIDED title | ESTABLISHED | Selected by owner |
| Frostguard and Verdant | ESTABLISHED | Two rival factions; neither is inherently evil |
| One connected open world | ESTABLISHED | Arctic, Frontier and Forest |
| First/third-person selectable | ESTABLISHED | Fairness tests required |
| Mixed tactical/arcade combat | ESTABLISHED | Tuning pending |
| Target 30–50 players | ESTABLISHED | Not validated capacity |
| Captain election each campaign | ESTABLISHED | Detailed rules to implement |
| Campaigns 60–120 minutes | ESTABLISHED | 90-minute default design target |
| Hybrid respawn/limited lives | ESTABLISHED | Exact life count unresolved |
| Strategic captain orders/squads | ESTABLISHED | Non-coercive; player agency retained |
| Automatic faction balancing | ESTABLISHED | Algorithm and live validation pending |
| Three-part construction model | ESTABLISHED | Costs and implementation pending |
| Permanent ranks and campaign resources | ESTABLISHED | Separate systems |

## Confirmed economy and monetisation direction

These are confirmed design constraints. They do not approve prices, product IDs, live purchases or implementation.

- **Wildlands Credits (WDC):** shared faction-economy currency. Earned through validated campaign outcomes and objective participation. The winning faction receives a victory component; the losing faction still receives smaller participation/objective rewards.
- **WDC purchases:** fixed-quantity, clearly disclosed packages may be sold for Robux through the official in-experience store. Exact quantities and prices are not approved.
- **Currency separation:** WDC cannot buy personal power-ups.
- **Personal power-ups:** Robux-only purchases. Every standard power-up has a free sample in a controlled practice context. Purchased unused tokens persist across campaigns.
- **OVERDRIVE:** provisional name for the one exceptional premium single-use power-up with no free sample. Its effect, limitations and price remain unapproved. Ownership persists until use.
- **Faction fundraisers:** Captains may organise voluntary WDC fundraisers for shared faction purchases. No direct Robux donations and no paid votes.
- **Faction identity:** changes require a communal fundraiser. A funded identity package applies faction-wide and covers banner patterns/symbols, insignia shapes/placements, uniform colour combinations, helmet/backpack appearance and headquarters flags/markings. Initial Frostguard and Verdant defaults remain available.
- **High Command:** exactly one elected Captain per faction and up to three Generals. The three distinct offices are General of Defence and Security, General of Logistics and Procurement, and General of Operations and Intelligence. Captains nominate; members approve through a transparent process. Vacant offices are permitted.
- **Leadership limits:** command roles provide coordination permissions, not superior combat stats or purchasable authority. Faction treasury funds cannot be unilaterally spent or diverted by the Captain or Generals.
- **Founder's Command Collection:** proposed one-time cosmetic Game Pass direction only; exact contents and price remain unapproved. It must not grant competitive combat or campaign advantages.
- **Fairness:** faction-funded assets require equivalent opportunities, server-side deployment caps and safeguards against paid snowballing in public campaigns.

## Approved in principle

- **LAST STAND:** one-time emergency extra deployment after campaign lives are exhausted. Price, eligibility, exact implementation and balance remain unresolved and unapproved.

## Proposals and unresolved decisions

| Proposal / decision | Status |
|---|---|
| 7,200 × 5,400 stud world | PROPOSED |
| Territory coordinates | PROPOSED |
| 1–3 minute neighbouring travel | PROPOSED |
| Exact territory sub-areas | PROPOSED |
| 90-minute phase schedule | PROPOSED |
| Scoring weights 40/25/20/15 | PROPOSED |
| Respawn delays 10/15/20 seconds | PROPOSED |
| Squad size 1 + 4–6 | PROPOSED |
| Rank names/thresholds | PROPOSED |
| Reserve Status permissions | PROPOSED |
| AFK timing thresholds | PROPOSED |
| Frontier Crisis event | PROPOSED |
| Detailed election term, quorum, thresholds, tie-break and removal rules | UNKNOWN |
| General appointment approval thresholds and permission matrix | UNKNOWN |
| Fundraiser target amounts, approval thresholds and end-of-campaign carry-over/refund policy | UNKNOWN |
| WDC reward amounts and package sizes/prices | UNKNOWN |
| Power-up catalogue, exact effects, cooldowns and prices | UNKNOWN |
| OVERDRIVE exact effect, limitations and price | UNKNOWN |
| Founder's Command Collection exact contents and price | UNKNOWN |
| Roblox module architecture | PROPOSED |

## Monetisation caution

A USD 50–65 equivalent LAST STAND price was discussed but is **not approved**. Do not implement or publish it. All Robux pricing and products require separate review for transparency, proportionality, age appropriateness and current platform rules. No product IDs or live purchase systems are approved.

## Repository and implementation status

| Item | Status |
|---|---|
| GitHub repository | COMPLETED |
| Foundation documentation | COMPLETED as repository content; review/merge pending |
| Roblox Studio validation | NOT PERFORMED |
| Rojo project mapping | Foundation code only; no complete place/world mapping |
| Foundation faction balancing | Implemented in scaffold; Studio/live validation pending |
| Campaign service | Minimal server-owned clock/phase foundation only; full campaign gameplay not implemented |
| Territory service | Five neutral territory records only; capture/ownership/scoring not implemented |
| Greybox world | NOT IMPLEMENTED |
| Economy, purchases, fundraisers and leadership systems | NOT IMPLEMENTED |
| Live multiplayer/performance tests | NOT PERFORMED |
| Public release | NOT PERFORMED |

## Change control

When a proposal is explicitly approved, update this register and affected documents, record dependencies and preserve Git history. Never mark a feature COMPLETED without implementation evidence. Keep design approval, code implementation, test evidence and public release as separate statuses.
