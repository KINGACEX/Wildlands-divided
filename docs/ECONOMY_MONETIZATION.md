# WILDLANDS: DIVIDED — Economy, Fundraising and Monetisation

**Status:** Design proposal; implementation has not started. The fairness constraints in this document are design requirements.

## 1. Economy boundaries

Keep three ledgers separate:

- **Permanent player progression:** rank, XP, medals, achievements, specialisation mastery, cosmetics, statistics and campaign history.
- **Campaign logistics:** faction supply, vehicle requisition, construction materials and temporary operational allocations. Campaign allocations reset at campaign end.
- **Faction treasury:** earned faction credits held by the faction for the current campaign. It is not a Robux wallet and cannot be converted to Robux.

Do not sell campaign resources, faction treasury credits, combat power or victory outcomes for Robux.

## 2. Personal skill trials

Each player receives one permanent, non-expiring trial token for every standard field skill. A token grants one use of that skill, not a permanent unlock. Tokens are stored against the player account and remain available across campaigns until used; they are not removed at campaign end, on faction change or on ordinary respawn. The UI must show remaining trial tokens clearly.

Proposed standard trial catalogue:
- **Sprint Burst:** short, controlled mobility boost.
- **Field Repair:** one limited repair action on an eligible friendly structure or vehicle.
- **Recon Pulse:** brief, bounded reveal of nearby objective information; no wall-hacks or player tracking through solid cover.
- **Medic Surge:** one additional support action within normal medic limits.
- **Fortify:** deploy one temporary defensive utility item.
- **Supply Runner:** one small, non-combat logistics delivery.

Trials must use the same cooldowns, range limits and server validation as normal skill use. A trial cannot stack with another copy of the same effect. Standard skill permanent unlocks, if later offered, must also be earnable through play.

### One exception: COMMANDER'S STANDARD

This is the single skill with no free trial token. It is an expensive, permanent **signature presentation skill**, not a combat advantage. Activation unfurls the player's faction standard beside them with a short animation and a visible personal crest. It grants no damage, defence, movement, healing, detection, objective-capture or command-authority bonus. It is purchasable with a high permanent in-game commendation cost; it must remain earnable through play and must not be Robux-exclusive. Proposed cost: 12,000 Commendations, subject to economy testing. No sample is granted.

## 3. Captain-led faction fundraisers

Each elected captain can open a public campaign fundraiser from the faction command board. Fundraisers collect **earned in-game credits only** from voluntary player contributions and approved faction objective rewards. No Robux donations, paid treasury top-ups or direct real-money conversion.

Each fundraiser displays:
- named goal and exact item;
- target amount, current amount and time remaining;
- who can contribute and the contribution cap;
- a public transaction ledger and final result;
- a clear cancellation/refund rule.

A captain can propose a purchase, but cannot privately withdraw treasury funds. Large purchases require a faction member vote or a configurable contribution quorum. The server validates all contributions, caps, balances and purchase eligibility. Contributions are voluntary and never required to remain in good standing or access core gameplay.

### Equipment procurement

Fundraisers can target campaign-limited requisitions such as:
- APC transport;
- tank support vehicle;
- autonomous support/utility bot;
- mobile medical vehicle;
- logistics truck;
- engineering vehicle;
- observation or communications vehicle.

Vehicles are faction assets assigned through the campaign logistics system, not permanent player-owned weapons. Each requisition has a visible campaign supply cost, deployment cap, crew requirement, cooldown and upkeep/supply burden. Vehicles can be disabled, captured or lost under ordinary game rules. No vehicle is Robux-only, and no purchase should overwhelm counterplay or determine the winner by itself.

Suggested procurement flow: captain posts proposal → faction reviews and votes → fundraiser opens → credits are contributed → target is met → treasury confirms requisition → vehicle enters the campaign allocation queue. If the goal expires or is cancelled, credits are returned to contributors in full. A captain cannot redirect a fundraiser after contributions begin.

## 4. Faction identity fundraisers

Frostguard and Verdant begin with their own default identity. Each faction can fundraise to unlock and select a shared identity set. The faction vote chooses from curated options; no player can overwrite the faction look alone.

Customisation catalogue:
- **Banners:** headquarters, forward-base, vehicle and victory banners.
- **Insignias:** shield, animal, compass, mountain, leaf, star and abstract geometric motifs.
- **Uniforms:** multiple approved cuts and colour layouts, sleeve/trim variations and role-specific variants.
- **Patterns:** solid, split, stripe, chevron, digital, woodland and arctic-inspired patterns.
- **Accessories:** shoulder patches, helmet markings and vehicle decals.

Faction palette guardrails preserve recognisability and readability. Keep faction identity distinct, maintain contrast for accessibility, and never rely on colour alone. Avoid offensive, hateful, real-world extremist or impersonation symbols. Offer a preview on player models, vehicles and banners before a vote.

Identity fundraiser flow: captain proposes a set → members preview and vote → fundraiser opens → target is reached → set becomes available to the faction → faction vote selects the active look. Unlocked sets remain in the faction's campaign history/permanent catalogue as appropriate, but active campaign selection follows the faction's identity rules. A faction may keep its default appearance at no cost.

## 5. Game Pass: FIELD COMMANDER COLLECTION

Proposed one-time Roblox Game Pass. It is a presentation and convenience bundle, not a combat package.

Includes:
- exclusive profile frame and nameplate;
- three premium emotes and a victory pose;
- one personal uniform cosmetic set with selectable variants;
- one personal banner and insignia set;
- extra saved cosmetic/loadout preset slots;
- a private headquarters display decoration.

It does **not** include captain eligibility, rank, votes, extra lives, faster movement, stronger weapons, vehicle access, construction speed, campaign currency, skill cooldown reductions or combat buffs. It must not let a pass holder override faction-wide identity votes. All gameplay-critical roles and progression remain available through play.

Use a clear store card with exact contents, one-time price, ownership status and a preview. Never use fake countdowns, misleading scarcity, randomised paid rewards or repeated purchase prompts. Price is **TBD** pending platform review and value testing; do not invent or publish a Robux price yet.

## 6. Other optional purchases

- Identity Collection: cosmetic uniform, badge, insignia and nameplate variants.
- Headquarters Collection: room decorations, banners, furniture and trophy displays.
- Expression Collection: emotes, animations and victory poses.
- Campaign Pass: optional cosmetic progression only; no essential role or power.
- LAST STAND: approved in principle as a one-time emergency return after campaign lives are exhausted. It must not be repeatable in the same campaign and cannot guarantee victory. Product type, price and implementation remain unapproved. A USD 50–65 equivalent was discussed but is not approved; do not implement that price.

## 7. Purchase desirability without manipulation

Make purchases appealing through high-quality art, strong faction identity, useful previews, meaningful personal expression, clear bundles and persistent ownership. Show players what they receive before purchase. Personalised recommendations may help players discover relevant cosmetics, but must not use sensitive data, spending vulnerability, deceptive urgency, hidden price differences or pressure tactics. No loot boxes or paid random outcomes.

## 8. Roblox implementation and security

- Treat Game Pass ownership as a server-verified entitlement; do not trust a client-side button or local flag.
- Use server-authoritative checks for skill tokens, cooldowns, faction treasury, votes, fundraiser state, refunds and requisition.
- Make contribution and receipt processing idempotent; prevent duplicate grants and double spending.
- Persist unspent skill trial tokens in account data, not campaign state.
- Store a fundraiser's goal, contributors, amounts, status, expiry and refund records.
- Log captain actions and treasury transactions for audit.
- Validate all RemoteEvent payloads, rate-limit requests and enforce faction membership/permissions server-side.
- Test reconnects, server shutdowns, campaign transitions, faction changes, concurrent contributions and failed purchases.
- Review current Roblox commerce, age, parental-control and regional pricing requirements before release.

## 9. Fairness and status

Free players can reach the highest ranks and access all core gameplay. Purchases do not guarantee victory; there is no paid-only leadership, paid campaign resource, paid combat advantage or paid-exclusive vehicle. Prices and contents are disclosed. No hidden charges, false scarcity or pressure-based offers.

All systems in this document are **PROPOSED / NOT IMPLEMENTED** until verified in Roblox Studio and approved through the project's change-control process.
