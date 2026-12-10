# Ranger and Facility field reference

Stats are for the playable roster. An arrow shows the **Level 1 → Level 100** values before Records bonuses, room buffs or operation modifiers. Level 100 values use the current permanent upgrade curves. Damage is HP removed per hit per eligible target. Timers use combat seconds, so pause and full-screen dialogue stop them and 2× speed advances them twice as fast. Range is measured in tiles. A square radius of 2 covers up to two tiles on either axis, including diagonals. “Block” is the maximum simultaneous number of **ground** enemies held per deployment, across its whole footprint.

## Rangers

| Ranger and recruitment | Placement · HP | Blocks | Tokens · redeploy | Basic action |
|---|---|---:|---|---|
| Scout Sniper · starter | 1 elevated · 100→125 | 0 | 12 · 34 s | 24→29 every 2 s. Square radius 2, single target, ground or air. Prioritizes marked targets. |
| Guard Veteran · C1-03 | 1 ground · 230→288 | 1 | 16 · 42 s | 32→38 every 2 s. Radial reach 2. |
| Crowd Controller · C2-04 | 1 elevated · 120→150 | 0 | 18 · 39 s | 30→36 every 3 s. Square radius 2, ground and air. Splashes radius 1 around the primary target against enemies in range. +30% basic damage to Technology enemies (39→47). |
| Patrolman · starter | 1 ground · 320→400 | 2 | 10 · 38 s | 12→14 every 1.5 s. Radial reach 1. |
| Barricade Ops · C1-05 | 2 horizontal ground · 520→650 | 3 | 18 · 45 s | 8→10 every 2.2 s. Radial reach 1 from either occupied cell. |
| K9 Ranger · C2-01 | 1 ground · 230→288 | 2 | 14 · 40 s | 12→14 every 1.7 s. Tranquilizer rifle, square radius 2, single ground target. The dog shares the deployment. |
| Combat Medic · C1-02 | 1 elevated · 110→138 | 0 | 14 · 36 s | Zero damage. Heals 24→29 HP every 2.2 s, choosing the injured Ranger with the lowest current HP in square radius 2. |
| Outpost Mechanic · C2-02 | 1 elevated · 140→175 | 0 | 16 · 34 s | 10→12 every 2.2 s. Square radius 2, single target, ground or air. |
| Kenyalang Seer · C2-03 | 1 elevated · 120→150 | 0 | 14 · 36 s | 13→16 every 2.3 s. Square radius 2 for the first target, ground or air. Bounces to up to two additional targets, with each jump reaching one tile in any direction from the previous target. |
| Woods Tracker · C1-04 | 1 ground · 100→125 | 0 | 10 · 12 s | 25→30 every 1.3 s to eligible ground enemies on the target tile. Attacks on its own tile and the adjacent tiles in every direction. |
| Saboteurist · C2-05 | 1 ground · 130→163 | 0 | 12 · 14 s | 21→25 every 2.3 s to ground Technology enemies on the target tile. Attacks on its own tile and the adjacent tiles in every direction. |
| Strike Team · C2-06 | 2 horizontal ground · 100→125 | 0 | 16, then 20 or 24 · 16 s | 24→29 every 2 s to eligible ground enemies on the target tile. Attacks on or within one tile of either occupied cell in every direction. |

**Offense** includes Scout Sniper, Guard Veteran and Crowd Controller. **Defense** includes Patrolman, Barricade Ops and K9 Ranger. **Support** includes Combat Medic, Outpost Mechanic and Kenyalang Seer. **Specialist** includes Woods Tracker, Saboteurist and Strike Team. Each melee Ranger deploys directly and attacks the closest eligible enemy’s tile, hitting eligible enemies there together. Radial range includes diagonals.

### Active skills

| Ranger · skill | Charges | Effect |
|---|---|---|
| Scout Sniper · Focus | 1, refills in 12 s. Requires Scout's Records enhancement. | Tap a tile with an eligible enemy inside range. Deals 24→29, immobilizes it for 1.5 s and marks it for 6 s. With the enhancement, Scout's basic attacks deal 25% more to marked enemies. |
| Guard Veteran · Stun prod | 4, refills one per 13 s | Tap Guard Veteran. Eligible enemies on its closest target tile take 46→55 and are stunned for 0.5 s. The skill restarts the basic attack timer. |
| Crowd Controller · Empowered EMP | 1, refills in 15 s | Tap the Ranger. Automatically picks the leading eligible enemy. Deals 50→60 to eligible enemies in range within one tile of that target and leaves a 4 s half-speed field that affects ground and air. |
| K9 Ranger · Howl | 1, refills in 12 s | Tap K9 Ranger. Reveals enemies in radius 2 and halves their movement speed for 4 s, including enemies in the air. Deals zero damage. |
| Combat Medic · Emergency Treatment | 1 per deployment. Requires the Medic's Records enhancement. | Tap an injured or affected Ranger's tile within range to restore 65→78 HP and clear jam, attack slow, entanglement and knockdown. A full-health Ranger with one of those effects is eligible. |
| Kenyalang Seer · Scan | 1, refills in 6 s | Tap the Seer. Reveals the highest-Danger enemy in range, even if concealed, and marks it to take 2% more incoming damage for 20 s. Up to ten active stacks raise the bonus to 20%. Scan deals zero direct damage. |

Tap the deployed unit to start a targeted skill, then tap a valid tile to cast. **Cancel** dismisses targeting without spending a charge or kit. An invalid tap or drag also spends nothing. Hold a Ranger to see **Retreat**.

### Passive, deployment and retreat abilities

- **Patrolman** gets +6 basic damage against enemies currently attacking it after its Records enhancement. It has no tap skill.
- **Barricade Ops** is immune to knockdown and accepts repairs from Outpost Mechanic. It has no tap skill.
- **Outpost Mechanic** automatically repairs 20→24 HP every 3 s. It prioritizes the most damaged eligible Facility or Barricade Ops in radius 2, including Facilities under construction. While able to act, it also increases Facility output by 15% within repair range. Multiple Mechanics use the strongest bonus. It has no tap skill.
- **Woods Tracker** casts a net on deployment if there is a visible ground enemy. It picks the highest-Danger target anywhere on the map, deals 22→26 to it and immobilizes visible ground enemies within one tile of it for 2 s. Voluntary retreat refunds half the paid Tokens, rounded down, if the net caught at least three enemies. Any successful net still earns the 4 s cooldown reduction. Its Records enhancement adds 10 HP and reduces its base redeploy cooldown by 2 s. It has no tap skill.
- **Saboteurist** starts a Technology interference pulse on deployment. It starts at radius 1 and grows by one tile every 2 s, capping at radius 4 after 6 s. Affected Technology enemies can move but cannot attack or use their abilities for the pulse interval. Voluntary retreat returns half the paid Tokens, rounded down, once the pulse reaches radius 4. The retreat blast deals 20→24 to enemies within one tile and stuns Technology enemies there for 2 s. The retreat blast can hit concealed and aerial enemies. It has no tap skill.
- **Strike Team** reserves two cells immediately and takes 2 s to arrive. It cannot be targeted during arrival. On landing it hits 1, 2 or 3 of the highest-Danger visible ground enemies anywhere on the map. Damage per enemy at each rank is 80/120/160 at Level 1 and 96/144/192 at Level 100. Each voluntary retreat raises its rank by one for the operation, with a cap of rank 3. Each rank increase adds 4 Tokens to future deployments. It has no tap skill.

## Facilities

**Every Facility blocks 0 enemies.** Facilities occupy two horizontally adjacent elevated cells, except the Sentry Tower, which occupies one elevated cell and keeps the cell immediately above clear. Only Scout Sniper can mount on the elevated base. Only Siege damage can harm them, including during construction. Cancelling an unfinished build refunds the Tokens paid. Completed Facilities stay on the field.

| Facility and recruitment | HP | Tokens · build · cooldown | Attack or utility |
|---|---:|---|---|
| Logistics Post · starter | 160→200 | First free/instant with no first cooldown, then 20/25/30… · 6 s · 34 s | Zero damage. Each Post produces 10→15 Tokens per 10 s before operation modifiers. D05 blocks Posts and supplies 120 starting Tokens. |
| Sonic Turret · C1-02 | 250→313 | 35 · 7 s · 52 s | 12→14 every 2.8 s to every eligible ground enemy in square radius 2. Slows them to 65% movement speed for 1.5 s. |
| Medic Cabin · C1-03 | 170→213 | 22 · 6 s · 54 s | Zero damage. Starts empty and makes one kit per 8 s after construction, with up to two stored. Tap the Cabin, then an injured Ranger within square radius 3 to heal 65→78 HP for one kit. |
| Reinforced Cover Station · C1-04 | 330→413 | 50 · 7 s · 60 s | Zero damage. Reduces incoming attack damage to allied placements within square radius 2 by 25%→30%, including Siege attacks. Multiple Cover Stations do not add their reductions together. |
| Ranger Coordination Hub · C2-02 | 270→338 | 40 · 7 s · 58 s | Zero damage. Increases Ranger basic action rate in square radius 2 by 25%→30%, including basic healing. Multiple Hubs do not add their bonuses together. |
| Canopy Defense Launcher · C2-03 | 380→475 | 60 · 9 s · 66 s | 34→41 against air or 17→21 against ground every 3.5 s. Prefers air within square radius 3 and splashes within two tiles of the primary target, against eligible enemies in its range. |
| Electric Pulse Turret · C2-04 | 300→375 | 45 · 8 s · 62 s | 15→18 per hit against ground or air in square radius 2. Fires three hits 0.2 s apart, then takes 5.5 s to recover. Can retarget mid-burst. +30% versus Technology (20→23 per hit). |
| Disruption Beacon · C2-05 | 330→413 | 50 · 7 s · 64 s | Zero damage. Enemies within square radius 2 deal 20%→24% less attack damage. Disruptible abilities that start there gain 1 s of telegraph time. |
| Dispatch Relay · C2-06 | 200→250 | 28 · 6 s · 53 s | Zero damage. Every 10 s, subtracts 3→3.6 s from all active deployment cooldowns across the map. |
| Firebreak Beacon · C2-07 | 220→275 | 30 · 6 s · 50 s | Zero damage. Slows map-wide Heat generation by 40%→48%. The strongest active Beacon sets the rate. C2-07 provides a temporary Level 1 unit and a successful clear recruits it permanently. |
| Skill Relay Station · Chaos 1,000 | 190→238 | 26 · 6 s · 56 s | Zero damage. Every 8 s subtracts 3→3.6 s from any ongoing skill recharge for units in square radius 2. |
| Specialist Calltower · Chaos 2,000 | 240→300 | 34 · 6 s · 59 s | Zero damage. Makes one stored call every 10 s and holds one. Tap to claim an 8→10 Token discount on the next successful Specialist deployment. Only one discount can be pending at a time. |
| Sentry Tower · Chaos 3,000 | 420→525 | 65 · 9 s · 70 s | Zero direct damage. Detects concealed ground and aerial enemies in square radius 4→5. Mounted Scout Sniper gains +1 attack range and attacks at 90% of normal rate. If Siege destroys the Tower, the Scout is defeated and both tiles are freed. |

A deployment starts a cooldown shared by copies of that type. Further copies can deploy when the cooldown expires, subject to legal cells, tokens and active operation rules. Ranger skill charges belong to each individual on-field copy.

The implementation comes from the [Ranger resources](../../data/rangers), [Facility resources](../../data/facilities), [deployment and targeting](../../scripts/battle/deployment_state.gd), [Ranger combat](../../scripts/battle/ranger_combat.gd), [Facility combat](../../scripts/battle/facility_combat.gd), [battle rules](../canon/GAME_RULES.md).
