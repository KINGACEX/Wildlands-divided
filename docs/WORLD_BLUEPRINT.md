# WILDLANDS: DIVIDED — World Blueprint

**Status:** Design specification; terrain implementation pending.

## World concept and scale
One connected landscape transitions from northern Arctic homeland through a central contested Frontier into southern forest homeland. Proposed greybox dimensions: 7,200 × 5,400 studs. Proposed neighbouring strategic travel target: 1–3 minutes on foot, subject to movement tests. These are unvalidated targets.

Coordinate convention: X west/east, Z north/south, Y elevation; origin at north-west.

| Location | X | Z |
|---|---:|---:|
| Frosthold | 3,600 | 700 |
| Glacier Pass | 3,600 | 1,700 |
| Ironvale | 2,300 | 2,600 |
| Echo Research | 4,800 | 2,600 |
| The Crossroads | 3,600 | 3,300 |
| Riverbend | 2,500 | 4,000 |
| Pinewatch (proposed landmark) | 4,800 | 4,000 |
| Evergreen | 3,600 | 4,900 |

Proposed Z ranges: Arctic 0–1,600; Frontier 1,600–3,900; forest 3,900–5,400. Biome boundaries should transition naturally.

## Regions and terrain
- Arctic: high mountains, snowfields, frozen valleys.
- Arctic foothills: sloping hills, pine and rock.
- Frontier: mixed hills, open valleys and river systems.
- River corridor: lower elevation, banks and crossings.
- Forest foothills: rolling hills, woodland and streams.
- Forest: dense vegetation, valleys and settlements.

## Headquarters
**Frosthold:** fortified Arctic settlement with deployment plaza, command room, election hall, intelligence centre, equipment/specialisation facilities, medical facility, workshop, training grounds and briefing room.

**Evergreen:** forest headquarters with equivalent gameplay services and distinct timber-and-stone visual identity. Both must offer equivalent core functions and protected deployment.

## Five initial territories
### The Crossroads — central campaign control
Main Junction, Old Settlement, Western Approach, Eastern Approach, Southern Trail and Northern Ridge. Proposed supply facility, observation structure and construction areas.

### Ironvale — engineering and infrastructure
Industrial Yard, Workshop Complex, Storage District, Western Quarry, Northern Ridge and Southern Access Road. Proposed workshop, storage and repair facility.

### Echo Research — intelligence and research
Main Research Building, Communications Centre, Laboratory Block, Outer Observation Area, Security Administration and Forest Access Trail. Proposed intelligence facility, observation equipment and research data centre.

### Riverbend — transport and supply
Main Bridge, Riverside Settlement, Northern Bank, Southern Bank, Supply Station and Woodland Crossing. Proposed supply depot, bridge maintenance and medical support.

### Glacier Pass — mountain passage
Mountain Gateway, Frozen Valley, Ranger Station, Upper Observation Ridge, Lower Tunnel and Mountain Shelter. Proposed observation station, shelter and supply facility.

## Routes
Main roads, woodland paths, mountain trails, river crossings, settlement connections and natural terrain routes. Avoid single-route chokepoints that make a faction's homeland inaccessible. Routes should offer meaningful trade-offs.

## Environment
Arctic: snow, blizzards, cold exposure, frozen water, mountain weather and shelters. Forest: rain, fog, mud, dense vegetation, rivers and valleys. Hazards must be clearly communicated and balanced.

## Spawn architecture
Headquarters deployment; controlled-territory deployment where infrastructure and campaign conditions allow; medical recovery spawn; reserve deployment after eligibility. Validate all spawns server-side. Avoid unavoidable immediate combat on spawn.

## Infrastructure and supply
Infrastructure states: operational, degraded, disabled, under repair. Supply states: connected, limited, disconnected, under restoration. Supply affects facilities but must not make territory inaccessible.

## Map UI
Show headquarters, territory ownership/contest, player location, permitted squad information, objectives, supply connections, landmarks and intelligence visible to that player. Do not reveal all enemies or restricted objectives. Mobile minimap must be readable; colour is not the only cue.

## Roblox build approach
Use Roblox Terrain, modular building kits, reusable foliage/rock assets, instance streaming, level-of-detail, efficient collision and mobile-first lighting. Avoid excessive individually scripted decoration.

## Greybox acceptance
All locations reachable; five territories have capture areas; routes are not unintentionally blocked; travel times measured; faction access comparable; spawns work; map identifies objectives; streaming works on target devices; no critical collision/navigation defects.

All coordinates, dimensions, travel times and territory layouts remain proposed until implemented and playtested.