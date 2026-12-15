# Main Menu Exit and Developer endgame

29 November 2026 · Godot 4.7.2 · Baseline main `f6c906e`

**Exit Game** sits in the Main Menu footer. It quits through Godot's SceneTree so normal shutdown can save pending Finance income. **Settings → Developer → Unlock endgame profile** applies immediately to the current local profile.

| Endgame action | Result |
| --- | --- |
| Story | Opens all 15 mission nodes, including Final Interception. Played missions retain their clear and perfect-clear records. |
| Headquarters | All 11 departments reach Level 5, making their capacities, activities and 15 R&D buffs available. |
| Rangers and Facilities | All 12 Rangers and all 13 Facilities are owned at Level 100. The unlock includes all three Chaos milestone Facilities. The normal loadout limits, mission rules and temporary mission supply apply in combat. |
| Records | The four Ranger enhancements become available. Quiz scores, perfect chapters and rewards remain tied to play. |
| Rainforest Chaos | Existing personal best, earned thresholds, trophies and draft are kept. A fresh profile stays unranked. |
| Local save | The wallet, earned rewards, other activity history and pending attempts are preserved. The version 2 profile stores an optional Developer flag through the existing atomic save and backup. Applying the same unlock again with the same progression leaves the backup in place. |

[Main Menu, 960×540 at 130%](https://github.com/Shahrewan/Kenyalang-Rangers/blob/b6980b0d3cec2c4b3df5e384696cee98fb7e9087/docs/qa/developer-endgame/main-menu.png) · [Developer controls, 960×540 at 130%](https://github.com/Shahrewan/Kenyalang-Rangers/blob/b6980b0d3cec2c4b3df5e384696cee98fb7e9087/docs/qa/developer-endgame/developer-settings.png)

## Verification

- The focused Godot fixture passed **27 checks**. It activated the unlock with a touch event, reloaded the profile, opened all 15 nodes, started C2-10 from the real Story UI and checked the max-level Story and Chaos loadouts. It covered an existing perfect clear, trophy and pending operation, and proved that a failed write leaves the current state and save file intact.
- The native Linux render passed **29 checks** at 960×540 and 130% text. A separate process tapped **Exit Game** and shut down successfully. Reading the saved profile from outside that process confirmed it flushed the pending **7 Funds** to Finance storage.
- An off-device round trip opened a maxed profile with the previous APK, wrote a Funds adjustment, and reopened it with the candidate code. The rooms, unit levels and Developer flag survived. The previous build restored its ordinary Story gates for that session.
- The full source run passed **6,216 checks across 52 runners**. The signed APK passed **4,301 checks across 34 host payload runs**, including fresh and returning profiles and actual process exit from the packaged menu.
- The signed ARM64 candidate is `build/android/kenyalang-rangers-developer-endgame-debug.apk` (49,110,871 bytes). Its SHA-256 is `a6cd22c470c9d602fa7086506a26637265f14e019b00c1d34a9bcc6483f68472`. Package `com.shahrewan.kenyalangrangers.dev`, the debug certificate and 16 KiB alignment were verified. The prior signed quick-deploy APK remains available. Package comparison found changes only to the menu, five related scripts, pack index and signatures.
- No Android handset was connected. Physical installation, exit to the Android launcher and touch checks are pending. [Phone procedure](../../export/README.md#android-main-menu-exit-and-developer-endgame)

## Reproduce

```sh
mkdir -p build/android
python3 -B tools/run_regression.py --logs build/qa/developer-endgame/regression
godot --headless --path . --script res://tests/unit/developer_endgame_test.gd -- --exit
godot --headless --path . --export-debug "Android Debug" build/android/kenyalang-rangers-developer-endgame-debug.apk
python3 -B tools/check_android_payload.py build/android/kenyalang-rangers-developer-endgame-debug.apk \
  --previous build/android/kenyalang-rangers-quick-deploy-debug.apk \
  --first-contact --hold-the-line --narrow-escape --campaign-visuals \
  --combat-balance --skill-orbs --ranger-kits --education --facility-growth --ranger-growth \
  --economy-rewards --previous-economy-active --chaos-cap --previous-chaos-capped \
  --production-presentation --android-stabilization --onboarding --audio --soundtrack --developer-endgame \
  --logs build/qa/developer-endgame/payload
```
