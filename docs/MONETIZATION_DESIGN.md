# WILDLANDS: DIVIDED — Fair Monetisation Design

**Status:** Proposed design principles; no products, prices, purchase code or paid advantages are implemented.
**Primary goals:** enjoyable gameplay, sustainable revenue, fair competition and player trust.

## 1. Monetisation philosophy

WILDLANDS: DIVIDED should be enjoyable without spending. Purchases should offer clear optional value, not repair deliberately frustrating gameplay or make non-paying players ineffective.

The game is a team-based competitive experience. Any paid benefit that changes public-campaign construction speed, combat effectiveness, territory influence, spawn access or faction resources can create a pay-to-win perception. These advantages should not be sold in public campaigns.

**Core rule:** public campaign outcomes must be determined by teamwork, decisions and play—not by which faction has more paying players.

## 2. Product categories

### A. Cosmetic purchases — strongest launch category
Examples:
- Character outfit sets and faction-themed clothing.
- Cosmetic building-tool skins and emotes.
- Banner, insignia and profile customisation.
- Headquarters room decorations and personal display items.
- Vehicle appearance customisation if vehicles are later approved.

Cosmetics must not obscure team identification, objective readability or accessibility cues.

### B. Convenience and personalisation
Examples:
- Additional saved loadout or appearance presets.
- Additional personal emote or cosmetic slots.
- Customisable HUD layouts and minimap presentation options.
- Extra private training-world layout presets.
- Cosmetic nameplates and profile presentation.

Convenience products should not grant hidden information, faster public objective completion or stronger team effects.

### C. Construction-speed products — restricted use

The proposed 2× construction-speed idea needs strict separation by mode:

- **Public competitive campaigns:** no paid construction-speed multiplier. All players use the same construction timing and resource rules.
- **Private sandbox / personal building environment:** optional 2× build-speed convenience may be considered because it does not decide public campaign outcomes.
- **Training mode:** faster construction can be offered as a practice setting, but it should not grant campaign rewards or transfer a competitive advantage into public matches.

Do not sell a 2× public-campaign multiplier. A paid player accelerating a bridge, fortification or supply facility can change the result for an entire faction.

### D. Equipment and upgrades — utility, not dominance

Potential paid equipment should focus on appearance or personal workflow:
- Tool appearance variants.
- Cosmetic backpack and field-kit styles.
- Additional saved equipment presets.
- Interface and map presentation customisation.
- Private-world construction templates.

Do not sell equipment that gives paid users stronger combat performance, superior protection, exclusive competitive resources, faster territory capture or an advantage in public deployment. Core gameplay equipment should be earnable through play and balanced across factions.

### E. Optional supporter membership — later consideration

A recurring membership may offer:
- Monthly cosmetic item.
- Supporter profile badge.
- Extra cosmetic preset slots.
- Private-world decoration options.
- Early previews of non-competitive cosmetic collections.

Do not launch a subscription until the game has a reliable content cadence and the team can consistently deliver the advertised benefits. Subscription benefits must be clear and honoured for the full paid term.

### F. Consumables — use sparingly

Avoid selling consumables that affect public-campaign outcomes. If consumables are introduced later, restrict them to cosmetic effects or private/training environments. Do not create pressure to repeatedly purchase basic survival or progression necessities.

## 3. Suggested launch catalogue

| Product | Purchase type | Public campaign effect |
|---|---|---|
| Faction cosmetic outfit | One-time pass or item | None |
| Tool skin collection | One-time purchase | None |
| Emote pack | One-time purchase | None |
| Extra cosmetic presets | One-time pass | None |
| Supporter cosmetic bundle | One-time purchase | None |
| Private sandbox 2× build speed | Optional product/pass | Not available in public campaigns |
| Private HQ decoration pack | One-time purchase | Private visual customisation only |

These are product concepts, not approved prices or live listings.

## 4. What must remain earnable

Players should be able to earn through normal play:
- All essential roles and their baseline functions.
- Core construction and repair capability.
- All public-campaign objective access.
- Competitive progression and required gameplay equipment.
- Basic faction identity and customisation.
- Access to the main game and its core loop.

A free player must remain useful to their squad and faction at every stage.

## 5. Store design and player trust

- Display the exact benefit before purchase.
- Distinguish permanent purchases from temporary benefits.
- Show duration, renewal terms and limitations clearly.
- Never use fake discounts, misleading timers or pressure prompts.
- Avoid paid random-reward crates and loot-box mechanics.
- Do not interrupt active combat or objectives with purchase prompts.
- Provide a useful free customisation path.
- Do not make the base game intentionally tedious to sell a speed-up.
- Keep purchases optional and easy to understand.

## 6. Revenue model and Roblox implementation options

Potential Roblox-native mechanisms include:
- Passes for permanent one-time privileges.
- Developer products for repeatable purchases.
- Subscriptions for recurring benefits, only when there is ongoing value.
- Creator Rewards and engagement-based earning opportunities, where eligible.
- Managed Pricing / regional pricing for eligible products.

Official documentation:
- Monetisation overview: https://create.roblox.com/docs/monetize-experiences
- Monetisation foundations: https://create.roblox.com/docs/production/game-design/monetization-foundations
- Passes: https://create.roblox.com/docs/production/monetization/passes
- Developer products: https://create.roblox.com/docs/production/monetization/developer-products
- Subscriptions: https://create.roblox.com/docs/production/monetization/subscriptions
- Regional pricing: https://create.roblox.com/docs/production/monetization/regional-pricing
- Monetisation analytics: https://create.roblox.com/docs/production/analytics/monetization

Roblox fees, eligibility, payout rules and product requirements can change. Verify current Creator Hub requirements before implementation. Never assume gross Robux sales equal withdrawable cash.

## 7. Measure sustainable revenue

Track:
- New-player retention and returning players.
- Session length and campaign completion.
- Purchase conversion by product category.
- Revenue per active player and per payer.
- Refunds, complaints and purchase-related negative feedback.
- Faction win rates and objective contribution split by spending status (in aggregate, with privacy safeguards).
- Whether paid users gain a measurable competitive advantage.

If paying users consistently outperform because of purchased gameplay effects, remove or rebalance those effects rather than treating the gap as a monetisation success.

## 8. Rollout sequence

1. Build a fun, stable core game before selling anything.
2. Add cosmetic customisation and a transparent shop.
3. Measure engagement and player feedback.
4. Add private-world convenience products only if players value them.
5. Consider a supporter membership only after reliable recurring content exists.
6. Reassess monetisation using retention, fairness and revenue data.

## 9. Decisions still requiring approval

- Final product list and names.
- Whether private sandbox mode is included in the first release.
- Whether 2× private build speed is worth implementing.
- Prices and Robux amounts.
- Subscription benefits and schedule.
- Any product that changes public-campaign gameplay.

No prices, paid advantages or purchase systems are approved by this document.


## 10. Player ability previews and persistent ownership

### Ability sample system

Players should be able to understand an ability before deciding whether to acquire it.

- Every standard power-up skill has a free sample or trial.
- Trials take place in a controlled practice environment or a clearly marked non-competitive demonstration.
- Each sample explains the skill's role, duration, cooldown, limitations and any campaign restrictions.
- A sample is not a permanent unlock and cannot be repeatedly exploited for campaign rewards.
- If a player acquires a reusable skill, its ownership persists across campaigns.
- An acquired skill that is not activated during the player's first campaign remains in their inventory for later campaigns. Campaign end must not silently delete unused owned skills.
- Inventory and ownership are account-level; activation and cooldown rules are enforced by the server.

### Exceptional premium skill concept: OVERDRIVE

**Status: PROPOSED — requires balance testing and explicit approval.**

OVERDRIVE is a rare, high-cost, single-use ability token. It temporarily enhances the player's role-specific field capability rather than granting universal combat dominance. The exact effect is selected by role and must be documented before sale. Illustrative direction: improved field-awareness tools for a Scout or a temporary repair-efficiency window for an Engineer.

- No free sample for OVERDRIVE.
- Show the exact effect, limitations and one-use nature before purchase.
- The token remains in the player's account until activated; it is not automatically consumed at campaign start or campaign end.
- Unused tokens persist into later campaigns.
- It must not grant invulnerability, guaranteed victory, exclusive access to objectives or a direct faction-wide power spike.
- Its balance must be tested against the free baseline and across all roles.

The premium price is intentionally not set here. Pricing requires playtest data, platform review and approval. OVERDRIVE must not be positioned as necessary to compete.

## 11. Faction Treasury and fundraiser system

Each faction has a server-authoritative Faction Treasury. Its elected captain can propose and launch one active fundraiser at a time during the initial release.

### Fundraiser categories

1. **Mobility and logistics:** faction APC or other approved transport vehicle.
2. **Armoured support:** approved faction heavy vehicle, including a tank category.
3. **Robotic support:** approved faction-controlled support bot category.
4. **Faction identity:** banners, insignias, uniform sets, headquarters flags and faction markings.

The catalogue is a design direction, not a commitment that all listed vehicles or bots will be available at launch. Each item needs its own gameplay, performance, map-fit and fairness review.

### Fundraiser flow

1. Captain selects an approved catalogue project.
2. The interface displays its full target, exact unlock and restrictions.
3. Captain writes a short reason and launches the fundraiser.
4. Faction members voluntarily contribute eligible earned in-game currency.
5. A progress meter and contribution ledger show the campaign's progress.
6. When the target is reached, the purchase is completed through the server-authoritative treasury and the unlock becomes available under its stated rules.

### Treasury safeguards

- Fundraising uses earned in-game currency by default; no Robux contribution is required.
- Contributions are voluntary and the UI must not shame or pressure non-contributors.
- Captains cannot withdraw treasury funds, redirect them to personal inventories or secretly alter targets.
- All treasury changes and purchases are logged and visible to faction members.
- Define a clear campaign-end rule before launch: either refund contributors proportionally or carry the exact fundraiser progress into the next campaign. Do not mix the two without clear disclosure.
- Prevent duplicate spending, race conditions and client-side balance manipulation.
- Captain permissions end or transfer cleanly when leadership changes.
- Set per-player contribution limits if testing shows that one player can dominate faction decisions.
- Fundraiser completion must not create an unfair public-campaign advantage. Shared equipment has common availability, cooldown, deployment and upkeep rules for the whole faction.

### Vehicle and bot balance

Faction-funded APCs, tanks and support bots are faction assets, not personal purchases. Their availability should be governed by server-side campaign rules, such as deployment limits, shared maintenance, role permissions and objective context. Both factions must have equivalent strategic opportunities, even if their vehicle appearance and presentation differ.

## 12. Faction identity customisation

Both Frostguard and Verdant retain recognisable default identities. Captains can use completed identity fundraisers to unlock a faction-wide selection from an approved catalogue.

Customisable categories:
- Banners and flag patterns.
- Insignia shapes, symbols and placement.
- Uniform colourways and camouflage patterns.
- Helmet, backpack and field-kit appearance.
- Headquarters flags, signage and decorative markings.

The catalogue should contain several coherent options for each faction, not just recolours of one default. Frostguard's options should fit its arctic identity; Verdant's should fit its forest identity. Each option must preserve faction readability at gameplay distance and on small mobile screens.

A captain can preview the complete combination before proposing it. A completed unlock belongs to the faction, not the captain. The active faction identity should persist between campaigns. Changing the active identity should require a member approval process or a clear faction vote, not unilateral repeated changes by a captain. Custom insignias must follow Roblox community standards and avoid confusingly imitating real-world extremist or prohibited symbols.

## 13. Proposed Game Pass: Founder's Command Collection

**Status: PROPOSED — no pass created and no price approved.**

A one-time cosmetic Game Pass concept for players who want a premium personal presentation package.

Potential benefits:
- Exclusive commander-style uniform cosmetics.
- Premium personal insignias and profile frames.
- Additional saved appearance presets.
- Exclusive personal banner designs.
- A cosmetic headquarters-arrival animation.
- An optional title such as "Founder's Vanguard".

The pass must not provide faction treasury currency, stronger weapons, better armour, extra campaign lives, faster public construction, priority access to contested territory or any other competitive advantage. Its contents should be itemised clearly before purchase.

The pass is separate from faction identity fundraisers:
- **Game Pass:** permanent personal cosmetic entitlements for its owner.
- **Faction fundraiser:** shared faction unlocks earned through voluntary in-game contributions.

## 14. Economy separation and player trust

| System | Currency / purchase | Beneficiary |
|---|---|---|
| Standard ability unlock | Earned currency or approved optional purchase | Individual player |
| OVERDRIVE token | Proposed premium purchase | Individual player; one-use token |
| Faction equipment fundraiser | Earned in-game currency | Entire faction |
| Faction identity fundraiser | Earned in-game currency | Entire faction |
| Founder's Command Collection | One-time Robux Game Pass | Individual player; cosmetics only |

Do not sell randomised paid ability rolls, paid fundraiser contributions, or paid votes over faction decisions. Do not make players feel responsible for paying to keep their faction competitive. Keep free routes to useful personal progression and meaningful faction contribution.
