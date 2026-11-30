# Specialist melee and direct skill targeting

The field reference covers all 12 Rangers and 13 Facilities, including base and fully upgraded HP and output, blocking, footprints, targeting, Tokens, cooldowns, upgrades and ability conditions. It uses the current production resources and effects. [Ranger and Facility field reference](../reference/ROSTER_ABILITIES.md)

## Gameplay and touch

- Woods Tracker, Saboteurist and Strike Team preview their full adjacent coverage and deploy without a facing picker. Coverage includes their own footprint and diagonals. Each basic attack still hits one eligible ground enemy. Saboteurist still limits its basic attack to eligible Technology enemies. Strike Team retains its two-cell occupancy and delayed arrival.
- Patrolman, Barricade Ops and Guard Veteran retain their forward attacks and explicit facing and deployment confirmation. The Ranger rig can turn toward a radial target independently of the placement model.
- Tap the unit to arm a targeted skill, then tap a valid tile to cast on release. **Cancel** exits targeting. A drag, cross-tile release or invalid target spends no charge or Facility stock. Range and skill eligibility are evaluated against the live combat state. The same rules apply when aiming Scout's Focus, the Combat Medic's Emergency Treatment and the Medic Cabin's kit. Instant skills still use a single unit tap.

## Host verification

Godot 4.7.2 import, startup and all 6,216 source checks across 52 runners passed. The C34 deployment runner exercised 142 checks, including directional two-cell placement and direct Strike Team placement. The Ranger kit runner passed 55 checks, including the radial footprints of all three Specialists, actual ground damage from the opposite side and exclusion of aerial targets. Offense and Facility regressions exercised real Focus and Medic Cabin casts via injected touchscreen events, including a failed target, a swipe and exactly one charge or kit spent. Narrow Escape exercised the authored tutorial and messenger behavior and actual targeted skill dispatch. [Regression runner](../../tools/run_regression.py)

The rendered Compatibility run passed 150 checks at 960×540 with 130% text, including every Ranger and Facility. The 1280×720 Offense sandbox passed 69 checks with injected touchscreen input. The W29 catalog and First Contact texture validators passed. W27 rig validation sampled 916 neutral and animated poses with zero failures.

A fresh Story run cleared all 15 missions using legal deployments, real combat and earned purchases. It earned 7,885,000 Funds across the Campaign and finished with 3,355,121 after purchases. The returning C2-07 replay earned 6,500 and restored Firebreak ownership. First Contact, the late Chapter 2 outcomes and all 15 reward receipts matched the previous fixture. Four earlier Chapter 2 operations resolved at different ticks under the new melee coverage and automated placement logic. [Fresh Campaign runner](../../tests/playtest/c32_d_fresh_campaign.gd)

| Mission | Previous → new tick | Previous → new outcome |
|---|---:|---|
| C2-01 | 14508→14370 | Perfect, 60 defeated and 100 Integrity in both runs |
| C2-02 | 19492→19274 | Perfect, 66 defeated and 100 Integrity in both runs |
| C2-03 | 15841→16110 | Ordinary, 71 defeated, one escape and 90 Integrity in both runs |
| C2-04 | 16320→16950 | Ordinary in both runs, 73→72 defeated, 2→3 escapes and 80→70 Integrity |

## Android candidate

The signed ARM64 candidate is `build/android/kenyalang-rangers-specialist-targeting-debug.apk`, 49,110,871 bytes. SHA-256 `18175cc1432135505d7249ada88db44a13148e6d6ddf3db2b4b74b495921a7fb`. The package is `com.shahrewan.kenyalangrangers.dev`, using the same debug certificate as the retained Developer endgame APK. Signature verification (v2/v3) and 16 KiB ZIP alignment passed. The archive comparison found 17 changed entries covering battle scripts, the battle scene, one C1-03 hint, pack index and signature metadata. Host testing of the exported APK passed 4,298 checks over 34 runs plus startup, including fresh and returning saves and the update rehearsal using the previous signed APK. Physical installation and finger interaction are pending. ADB returned an empty device list. [Phone acceptance procedure](../../export/README.md#android-specialist-melee-and-direct-skill-targeting)

```sh
python3 -B tools/run_regression.py --godot "$PWD/.android/godot-android" \
  --logs build/qa/specialist-targeting/regression
.android/godot-android --headless --path . --script res://tests/playtest/c32_d_fresh_campaign.gd
.android/godot-android --headless --path . --export-debug "Android Debug" \
  build/android/kenyalang-rangers-specialist-targeting-debug.apk
python3 -B tools/check_android_payload.py build/android/kenyalang-rangers-specialist-targeting-debug.apk \
  --previous build/android/kenyalang-rangers-developer-endgame-debug.apk \
  --first-contact --hold-the-line --narrow-escape --campaign-visuals --combat-balance \
  --skill-orbs --ranger-kits --education --facility-growth --ranger-growth \
  --economy-rewards --previous-economy-active --chaos-cap --previous-chaos-capped \
  --production-presentation --android-stabilization --onboarding --audio --soundtrack \
  --developer-endgame --logs build/qa/specialist-targeting/payload
```
