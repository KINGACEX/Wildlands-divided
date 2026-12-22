# WILDLANDS: DIVIDED — World Blueprint v5: Player Map and Navigation

**Status:** Proposed UI specification; implementation pending  
**Audience:** Roblox Studio and Luau implementation  
**Priority:** Initial playable release

## 1. UX objectives

The map must let players answer five questions quickly:
1. Where am I?
2. Which faction controls each territory?
3. Which territories are contested?
4. Where are my squad and active objectives?
5. How can I reach the next objective?

The interface must remain readable on mobile and must not expose restricted enemy or intelligence information.

## 2. Map layers

The tactical map contains independently toggleable layers:

- **Territory:** ownership and contested status.
- **Objectives:** public and faction-authorised campaign objectives.
- **Squad:** authorised squad member positions and squad markers.
- **Supply:** known supply connections and facility status.
- **Landmarks:** headquarters, settlements, bridges, research facilities and major terrain features.
- **Intelligence:** only information revealed to the player's faction or character.

Do not show hidden enemy positions by default. Client-side visibility is presentation only; the server must decide which information a player is authorised to receive.

## 3. Marker vocabulary

| Marker | Meaning |
|---|---|
| Frostguard shield | Frostguard-controlled territory or facility |
| Verdant leaf | Verdant-controlled territory or facility |
| Neutral marker | Neutral territory |
| Split/contested marker | Territory currently contested |
| Objective diamond | Active objective |
| Medical cross | Available medical support |
| Supply crate | Supply facility |
| Squad chevron | Squad staging point or authorised squad position |
| Flag | Headquarters or major command location |
| Warning icon | Relevant environmental or facility warning |

Every marker must include a text label or accessible description. Colour must not be the only status indicator.

## 4. Full tactical map

The full map opens from a clearly labelled HUD control and supports:
- Pan and zoom.
- Re-centre on player.
- Re-centre on squad, when permitted.
- Select a visible objective.
- Set or clear a personal waypoint.
- Filter map layers.
- Inspect visible territory status.

Map interactions must not issue server gameplay commands unless a specific, validated action is intended. A waypoint is a local navigation preference, not a teleport or squad order.

## 5. Mobile minimap

The mobile minimap should:
- Occupy a compact, safe-area-aware HUD region.
- Support tap-to-expand.
- Avoid covering movement and action controls.
- Use large enough markers for touch.
- Offer a north-up default, with an optional player-heading mode.
- Show nearby landmarks and authorised objectives without excessive clutter.

PC players can use mouse and keyboard. Controller navigation should be supported where the target platform permits it.

## 6. Campaign dashboard

The campaign dashboard displays:
- Campaign phase and remaining time.
- Territory ownership summary.
- Active objectives.
- Faction resource summaries that the player is permitted to see.
- Supply network status.
- Captain announcements.
- Squad status.
- Campaign result after completion.

It must distinguish live values from illustrative or historical information.

## 7. Objective tracker

The objective tracker displays a limited number of relevant objectives:
- Current squad objective, if assigned.
- Personal mission objective.
- Nearby campaign objective.
- Optional suggested objective.

Players can hide or reorder optional objectives. A captain's strategic order is an instruction or recommendation, not forced movement.

## 8. Information permissions

Information visibility is determined on the server.

- Public: information available to all players.
- Faction: information available to members of the relevant faction.
- Squad: information available to eligible squad members.
- Personal: information available only to the assigned player.
- Restricted: withheld until an authorised intelligence objective reveals it.

Never replicate restricted information to every client and merely hide it visually.

## 9. Accessibility and usability

- Pair colours with labels, shapes and icons.
- Support scalable UI text.
- Keep essential actions reachable on smaller screens.
- Respect device safe areas.
- Avoid flashing status effects.
- Provide clear objective completion and error feedback.
- Keep minimap contrast readable in bright and dark environments.
- Allow HUD scale and minimap size settings where practical.

## 10. Acceptance criteria

The map UI is ready for first multiplayer testing when:
1. All five territories display the correct server-authoritative state.
2. Players only receive information they are authorised to see.
3. Map panning and zooming work on touch and mouse.
4. Waypoints can be set and cleared without teleporting players.
5. The minimap does not obstruct essential mobile controls.
6. Objective markers update when objectives change.
7. Territory state is communicated without colour alone.
8. Map UI remains usable at the target 30–50 player population.
9. No restricted intelligence is exposed through replicated client data.
10. UI updates do not create excessive network traffic.

## 11. Implementation order

1. Define shared marker and territory view models.
2. Create server-filtered map snapshot requests or authorised update events.
3. Build the full tactical map.
4. Build the mobile minimap.
5. Add objective tracking and waypoint state.
6. Add dashboard and layer filters.
7. Test touch, mouse and controller navigation.
8. Audit replicated data for information leakage.

**Dependency:** TerritoryService and campaign state must expose validated, read-only snapshots before the full UI is connected.
