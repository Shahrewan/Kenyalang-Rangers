"""Replay the signed APK's shipped Godot resources on the host in disposable profiles."""
import argparse
import os
from pathlib import Path
import re
import subprocess
import tempfile
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
RUNNERS = ("campaign_story_test", "headquarters_ui_test", "chaos_rules_test", "chaos_ui_test",
           "restoration_rules_test")


def extract_pack(apk, pack):
    with ZipFile(apk) as package, ZipFile(pack, "w") as target:
        bad = package.testzip()
        if bad:
            raise SystemExit(f"Damaged APK entry {bad}")
        entries = [k for k in package.namelist() if k.startswith("assets/") and not k.endswith("/")]
        for name in entries:
            path = name.removeprefix("assets/")
            if path.startswith(("tests/", "docs/production/w18/", "scenes/qa/")) or "c23_load" in path:
                raise SystemExit(f"QA or review resource in player APK: {path}")
            target.writestr(path, package.read(name))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", type=Path)
    parser.add_argument("--previous", type=Path, help="Earlier player APK for update-data rehearsal")
    parser.add_argument("--first-contact", action="store_true", help="Also test the illustrated C28-A mission")
    parser.add_argument("--hold-the-line", action="store_true", help="Also test the illustrated C28-B mission")
    parser.add_argument("--narrow-escape", action="store_true", help="Also test the illustrated C28-C mission")
    parser.add_argument("--campaign-visuals", action="store_true", help="Check all live Ranger and Facility rigs and W29 resources")
    parser.add_argument("--combat-balance", action="store_true", help="Verify C30 damage, live skill state and cooldowns from the exported pack")
    parser.add_argument("--skill-orbs", action="store_true", help="Check C31 orb geometry and live skill states from the exported pack")
    parser.add_argument("--ranger-kits", action="store_true", help="Run C31-B Ranger gameplay and save checks from the exported pack")
    parser.add_argument("--education", action="store_true", help="Verify the installed Outreach and Records banks from the exported pack")
    parser.add_argument("--facility-growth", action="store_true", help="Verify the packaged Facility levels and their live combat effects")
    parser.add_argument("--ranger-growth", action="store_true", help="Verify the packaged Ranger levels and their live combat effects")
    parser.add_argument("--economy-rewards", action="store_true", help="Rehearse Campaign and Records payout cutover and Beacon recruitment")
    parser.add_argument("--previous-economy-active", action="store_true", help="The previous APK already includes the C32-D Campaign and Records rewards")
    parser.add_argument("--chaos-cap", action="store_true", help="Verify the capped Chaos preview, combat payout and old trophy continuity")
    parser.add_argument("--previous-chaos-capped", action="store_true", help="The previous APK already includes the Chaos debuff-credit cap")
    parser.add_argument("--production-presentation", action="store_true", help="Check all Chaos route art, badges and live presentation from the APK")
    parser.add_argument("--android-stabilization", action="store_true", help="Replay C34 deployment, activity, navigation and lifecycle checks from the APK")
    parser.add_argument("--onboarding", action="store_true", help="Check the Chapter 1 coaching and Headquarters tour from the APK")
    parser.add_argument("--audio", action="store_true", help="Resolve and mix exported SFX and check the production audio bindings")
    parser.add_argument("--soundtrack", action="store_true", help="Check exported looping music, volume and offline credits")
    parser.add_argument("--developer-endgame", action="store_true", help="Check endgame saves and the Main Menu Exit action")
    parser.add_argument("--logs", type=Path, default=ROOT / "build/qa/c24/payload")
    args = parser.parse_args()
    args.logs.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as temporary:
        work = Path(temporary)
        pack = work / "player.zip"
        extract_pack(args.apk, pack)

        def run(name, profile, source, flags):
            env = os.environ.copy()
            for key in ("XDG_DATA_HOME", "XDG_CONFIG_HOME", "XDG_CACHE_HOME"):
                folder = work / profile / key
                folder.mkdir(parents=True, exist_ok=True)
                env[key] = str(folder)
            cmd = ["godot", "--headless", "--main-pack", source, *flags]
            result = subprocess.run(cmd, env=env, cwd=work, stdout=subprocess.PIPE,
                                    stderr=subprocess.STDOUT, text=True, timeout=180)
            (args.logs / f"{name}.log").write_text(result.stdout)
            if result.returncode or re.search(r"^(SCRIPT ERROR:|ERROR:|WARNING:|FAIL )", result.stdout, re.M):
                raise SystemExit(f"{name} failed\n{result.stdout[-1600:]}")
            if "--script" in flags:
                summary = re.search(r"^(.*: \d+ checks, 0 failures)$", result.stdout, re.M)
                checks = result.stdout.count("\nPASS ")
                if not (checks or summary):
                    raise SystemExit(f"No test result for {name}")
                print(name, summary[1] if summary else f"{checks} checks", flush=True)
            else:
                print(name, "PASS", flush=True)

        run("boot", "boot", pack, ["--quit-after", "6"])
        runners = RUNNERS + (("c28_first_contact_test",) if args.first_contact else ())
        if args.hold_the_line:
            runners += ("c28_hold_the_line_test",)
        if args.narrow_escape:
            runners += ("c28_narrow_escape_test",)
        if args.campaign_visuals:
            runners += ("campaign_visuals_test",)
        if args.combat_balance:
            runners += ("c30_combat_test",)
        if args.skill_orbs:
            runners += ("c31_skill_orb_test",)
        if args.ranger_kits:
            runners += ("c31_b_ranger_kits_test",)
        if args.education:
            runners += ("c31_c_education_test",)
        if args.facility_growth:
            runners += ("c32_b_facility_growth_test",)
        if args.ranger_growth:
            runners += ("c32_c_ranger_growth_test",)
        if args.chaos_cap:
            runners += ("c32_e_chaos_cap_test",)
        if args.production_presentation:
            runners += ("c33_production_presentation_test",)
        if args.android_stabilization:
            runners += tuple(path.stem for path in sorted((ROOT / "tests/unit").glob("c34_*_test.gd")))
        if args.onboarding:
            runners += ("c35_onboarding_test",)
        if args.audio:
            runners += ("c36_audio_integration_test",)
        if args.soundtrack:
            runners += ("c38_soundtrack_test",)
        if args.developer_endgame:
            runners += ("developer_endgame_test",)
        for name in runners:
            run(name, name, pack, ["--script", ROOT / f"tests/unit/{name}.gd"])
        if args.developer_endgame:
            run("main-menu-exit", "main-menu-exit", pack,
                ["--script", ROOT / "tests/unit/developer_endgame_test.gd", "--", "--exit"])
        seed_packs = {"fresh": pack}
        if args.previous:
            old = work / "previous.zip"
            extract_pack(args.previous, old)
            seed_packs["update"] = old
        for profile, seed in seed_packs.items():
            for phase in ("seed", "resume", "verify"):
                script = ROOT / "tests/release/player_continuity.gd"
                flags = ["--script", script, "--", phase]
                if args.education and phase != "seed":
                    flags.append("--education")
                if args.facility_growth:
                    flags.append("--facility-growth")
                if args.ranger_growth:
                    flags.append("--ranger-growth")
                if args.economy_rewards:
                    flags.append("--economy-rewards")
                    if profile == "update" and not args.previous_economy_active:
                        flags.append("--legacy-economy")
                if args.chaos_cap:
                    flags.append("--chaos-cap")
                    if profile == "update" and not args.previous_chaos_capped:
                        flags.append("--legacy-chaos")
                run(f"{profile}-{phase}", profile, seed if phase == "seed" else pack, flags)


if __name__ == "__main__":
    main()
