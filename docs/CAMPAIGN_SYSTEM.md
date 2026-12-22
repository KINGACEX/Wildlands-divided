# WILDLANDS: DIVIDED — Campaign System

**Status:** Proposed system specification. Default example: 90 minutes; configurable 60–120 minutes.

## Server campaign model
Each Roblox server runs an independent campaign with unique Campaign ID, timestamps, players, faction assignments, captains, squads, territory ownership, infrastructure, resources, intelligence objectives, campaign lives, scoring and results. Server is authoritative. Persist and recover campaign state after interruption.

## Example 90-minute lifecycle
- Mobilisation — 10 min: assignment, election, briefing, squads.
- Initial expansion — 15 min: initial capture and infrastructure.
- Main campaign — 25 min: territory contests, logistics, intelligence.
- Escalation — 15 min: special objectives and Frontier Crisis eligibility.
- Final phase — 15 min: final objectives and scoring.
- Results and transition — 10 min: score, rewards, Chronicle and next campaign.

The five active phases total 80 minutes; results/transition account for the remaining 10. Use authoritative timestamps, not client-only timers.

## Territory state
Neutral; Frostguard-controlled; Verdant-controlled; contested; undergoing restoration; temporarily inactive. Record owner, control stability, objective progress, infrastructure, supply, intelligence, construction slots and ownership history. Server validates all transitions.

## Capture
Require a primary objective, support objective and sustained faction participation. Presence at one marker alone cannot capture a territory. Communicate progress clearly and apply an ownership stabilisation period to prevent rapid flipping.

## Supply
States: connected, limited, disconnected, under restoration. These affect facility operation, not basic player access.

## Campaign resources
Materials (construction), supplies (maintenance), intelligence points (information objectives), territory influence (scoring) and reinforcement allocation (deployment management). Resources reset at campaign end and must not be sold as overpowering advantages.

## Intelligence
Visibility levels: public, faction-visible, restricted and personal mission information. Objectives may include reconnaissance, research recovery, information verification, counterintelligence and facility restoration. Do not reveal all enemies or defeat hidden-assignment gameplay.

## Frontier Crisis
Rare objective-based event around a major contested installation. Outcomes may include secured installation, temporary facility unavailability, infrastructure losses or recovery objectives. Must have counterplay and cannot decide the whole campaign alone.

## Scoring proposal
Territory control 40%; strategic objectives 25%; infrastructure/supplies 20%; intelligence objectives 15%. Server calculates results. Eliminations alone do not decide victory.

## Late joining
Assign to underpopulated faction when balancing permits, show briefing, offer available squad, deploy safely and preserve permanent profile progression.

## End and persistence
Timer normally ends campaign. Exceptional shutdown must use recovery rules. Calculate results, award eligible rewards and record Chronicle. Protect against duplicate requests/rewards, interrupted saves, server shutdown and invalid client submissions.

Potential services: DataStoreService for persistent profiles/history; MemoryStoreService for temporary coordination; MessagingService for appropriate cross-server announcements.

## Acceptance tests
Faction balancing, elections/ties, squads, territory capture/recapture, infrastructure/supply, objectives, server-side scoring, once-only rewards, persistent Chronicle and interruption recovery must all be tested.