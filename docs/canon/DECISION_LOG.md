# Kenyalang Rangers decision log

Source reconciliation and W00b approval record, 21 November 2026. **GDD** means *SimSimi.pdf*, Task 1 (GDD v1.0). **UI** means *Kenyalang_Rangers_Tileset_UI_Storyboard.pdf*. References use PDF pages. The status definitions in [GAME_RULES.md](GAME_RULES.md) apply here. The existing [production decision IDs](../production/DECISIONS_TO_LOCK.md) are retained. Decision IDs `D-001` and onward are distinct from in-game debuffs `D01`–`D15`.

## Source identity

The hashes identify the copies used for this pass.

| Reference | PDF pages | SHA-256 |
|---|---:|---|
| `SimSimi.pdf` | 39 | `19e1b63d9f6872bf658a8ca197c715617d9f1bd77acac575c7a28eb726c0fb57` |
| `Kenyalang_Rangers_Tileset_UI_Storyboard.pdf` | 127 | `fd07f38b582f2b64b9cd81b0eede8923fe681c9b6fb07aa16800ad8ec7360a39` |

## Verified source reconciliations

These rows capture the W00 source findings. The approved decisions below govern their implementation.

| Status | Subject | Resolution for this specification | Evidence |
|---|---|---|---|
| **FIXED** | Design authority | Use approved explicit project revisions, then GDD rules and the storyboard's visual/navigation intent. Prior concept images provide style. | UI pp. 2, 11; repository AGENTS.md, Sources and precedence |
| **FIXED** | Target and scope | Godot 4.7.2/GDScript per explicit project configuration. Android landscape, touchscreen-first, offline single player and a local save. This pass documents the design and production work. | GDD pp. 4, 28–29 §§ C, O.1–3; UI pp. 2–3, 12 S01; project configuration and request |
| **FIXED** | Combat silhouettes and board | Current roster sizes are 12 Rangers and 13 Facilities. Choose melee facing at deployment and lock it. Facilities generally use two side-by-side elevated cells. Current **Sentry Tower** uses one and reserves the cell above. Original tree-veiled tunnel, numeric Integrity and punched-ticket Tokens are the visual direction. | GDD pp. 7–11 §§ G.1–4, H.1; pp. 15–17 §§ I.3, J.1–2, K; UI pp. 2, 4–5, 25, 66 S12/S32 |
| **FIXED** | Defense and damage | Use the Ranger **Defense class** name and HP. There is no universal Defense stat. The named effects and attack-scoped Siege permission in the GDD apply even to Facility construction. | GDD pp. 9–13 §§ G.4, H.1–3; p. 17 § J.2; UI pp. 2, 28, 30 S15/S17 |
| **FIXED** | **C1-01 Starter Post** | C1-01 begins with Scout Sniper, Patrolman and a Starter Post. Mechanical is unbuilt on a clean save. S10 explicitly calls it “Starter Post” and distinguishes it from the later two regular Facility slots. D-001 records the approved slot and lifetime rule. D05 prohibits Posts and starts with 120 Tokens, including C1-05. | GDD pp. 8–9 §§ G.3, H.1; pp. 18–19, 22, 24 §§ M.1, M.4, M.6; UI pp. 10, 22, 39, 62, 101 S10/S26/S28/S59 |
| **FIXED** | Story and Chaos escape accounting | Story perfect uses zero combat escapes and positive Integrity. Heat loss can coexist with perfection. The cinematic messenger is outside the roster. A qualifying Chaos run defeats all configured enemies at positive Integrity. An escaped configured enemy gives no Chaos payout, trophy, unlock or record. | GDD pp. 6–9 §§ F.2, G.1, G.5; pp. 24–25 § M.7; UI pp. 8–9, 34–36, 76 S21–S23/S40 |
| **FIXED** | Chaos scoring and trophy | Filled slots deduct 100 points each. An unused slot gives zero. Threshold score cutoffs are 1,000, 2,000 and 3,000. The tier look stops at 3,000 and the numeric record can rise. Retain piecewise-linear Funds with jumps. | GDD pp. 24–25 § M.7; UI pp. 9, 71–76 S35–S40 |
| **FIXED rule / PROVISIONAL figure** | **Funds cap** | One hard held-Funds cap and permanent discard above it, with a visible warning. D-005 adopts **9,999,999** for the prototype. The shipping cap remains open. | GDD pp. 21, 25, 28–29 §§ M.3, M.7, N, O.4; UI pp. 10, 100 S58 |
| **PROVISIONAL / MISSING** | **Story stage rewards and combat tuning** | Stage result, planning and replay artwork show examples. First-clear and first-perfect one-time eligibility are sourced. Exact stage and replay reward tables are missing. The design includes prototype combat counts, damage/HP/interval figures and representative costs, with final balances marked `TBD`. | GDD pp. 2, 21–22, 33 §§ A, M.3–4, T.4; UI pp. 10, 15, 34–35, 125 S04/S21–S22/M06 |
| **FIXED** | Outreach cadence and Garden access | The Outreach UI's daily language describes the GDD's **20-hour** clock interval and up to five distinct four-option questions from 20. Use the current batch across sessions. Main menu and Ecology open one Garden. Plot capacity is upgraded in Ecology. Five Best/Acceptable responses and 60% restoration are the respective Lv.5 participation gates, alongside their Funds costs. | GDD pp. 14, 19–20, 25–27, 29 §§ I.1, M.1, M.8–10, O.3; UI pp. 48–51, 77–84, 89, 93, 110 H05–U06/S41–P05/S47/S51/V08 |
| **FIXED** | Save and menu | Auto-load one continuous save. Confirm reset only from Settings. Wipe progress and the Leader name, invalidate the old backup and return to naming. If the active file is unreadable and the backup is valid, restore the same save. | GDD pp. 28–29 §§ O.1, O.3; UI pp. 12–13, 94–97 S01–S02/S52–S55 |
| **PROVISIONAL** | Animation, accessibility measurements and device target | Approximate 60 FPS sampling replaces the older 18 FPS note. Gameplay 60 FPS, 1280×720 logical layout and 48 dp hit targets are targets/proposals pending physical Android checks. | GDD pp. 4, 28–29, 33 §§ C, O.1, O.4, Q, T.4; UI pp. 2–3 |
| **MISSING from PDF handoff and GitHub main / candidate located** | **116 editable SVG frames and companion sources** | The described files are separate from the two PDFs. `Kenyalang_Rangers_Design_Pack_v2.zip` in the working materials contains a byte-identical UI PDF, all 116 matching SVG and PNG frame IDs, four tile source files, the offline viewer, ten illustration files and `PROJECT_MEMORY.md`. All 116 SVGs parsed with editable text and vector shapes, and their relative image references resolve in the archive. W08 verified representative editor exports and viewer logic. Live viewing and production clearance remain open. | UI pp. 2, 6–7, 10, 12–127; repository docs/production/SOURCE_INVENTORY.md; direct archive inventory |
| **STORY DRAFT LOCATED / BANKS OPEN** | **External story and quiz banks** | W13 located `dialog&story(test).docx` and reviewed its five regional transitions and ten Chapter 2 sets of opening/victory/defeat beats. The [adaptation](../production/W13_CAMPAIGN_CONTENT.md#chapter-2-source-and-adaptation) awaits team sign-off. Final Outreach and Records banks, reviewed explanations and the Restoration brief remain open. The ~40 Records count is provisional. | GDD pp. 2, 7, 25–27, 33 §§ A, F.3–4, M.8–10, T.3–4; UI pp. 8, 10, 85–88, 98 |

## Approved decisions

On 21 November 2026 the project owner explicitly approved every recommended default in *Kenyalang Rangers W00b Decision Review*. D-010 is option B. The other 17 decisions are option A. The scope column identifies fixture settings and approved workflows with later validation or values still pending.

| Date | ID | Option | Approved scope and choice | Rationale | Source anchors |
|---|---|---|---|---|---|
| 2026-11-21 | D-001 | A | Each C1-01 attempt, retry and replay supplies Scout Sniper, Patrolman and one mission-issued Starter Post. The Post occupies no ordinary Mechanical slot and is the only Post entry in this setup. Mission supply ends with the operation. The first legal Post drop uses the normal free, instant opening. | A clean save and developed replay have the same tutorial opener while Mechanical keeps its own capacity. | GDD pp. 8–9, 18–19, 22, 24 §§ G.3, H.1, M.1, M.4, M.6. UI pp. 10, 22, 39, 62, 101. |
| 2026-11-21 | D-002 | A | Before Start, use the deployment rules to check that at least one selected or mission-supplied entry has a legal drop and is affordable at the effective opening budget. Block Start and explain the cause if none does. A normal free Post, D05 with 120 Tokens, or otherwise eligible B13 with +35 Tokens can provide that opening. | Preserves optional Posts and prevents a zero-action battle without changing the supplied budget. | GDD pp. 8, 23–24 §§ G.3, M.5–6. UI pp. 17, 99, 101. |
| 2026-11-21 | D-003 | A | Verify the matching design archive in art tooling before adopting it as editable reference. Check the PDF and frame IDs, open representative SVGs, edit/export a frame, exercise the viewer and inspect two tile assets against their catalogs. Verify rights and prepare runtime imports separately. | Reuses the 116 matched frame sources and checks editability before production rework. | UI pp. 6, 10–11. W00 source inventory. |
| 2026-11-21 | D-004 | A | Retrieve and review the team's authored Chapter 2 dialogue, 20 Outreach scenarios, final Records bank and Restoration brief. Bind dialogue to stage triggers and use stable question/chapter IDs for education. Sample placeholders stay in test fixtures until reviewed content replaces them. | Preserves the team's narrative and reviewed facts, and makes one-time rewards reliable across replays. | GDD pp. 7, 25–29, 33 §§ F.3–4, M.8–10, T.3–4. UI pp. 8, 10, 85–88, 98. |
| 2026-11-21 | D-005 | A | Use configurable **9,999,999 Funds** for the prototype. A manual claim that would overflow previews credit and discard and can be cancelled before submission. An immediate earned award reports both amounts after settlement. Permanently discard overflow. Approve the shipping cap after the 60-day and repeatable Chaos balance checks. | Tests the cap and warning end to end with the sourced example while retaining room for release balancing. | GDD pp. 21, 25, 28–31 §§ M.3, M.7, N, O.4, S.2–3. UI pp. 10, 68, 100. |
| 2026-11-21 | D-006 | A | **C1-01 test fixture only.** Use T01, separate waves of 6 and 8 sequential E01 Forest Trespassers, roughly 3.5 s between spawns, a 25 s rest, and D01. Author the minimum remaining trial parameters in fixture data. Keep results and Funds in an isolated test profile. Verify ordinary clear, perfect, escape and defeat, using a separate near-zero Integrity case if needed. | Gives a repeatable first battle while the team authors and balances Campaign content. | GDD pp. 8–9, 21–23, 31, 33 §§ G.1, H.2, M.3–6, S.3, T.4. UI pp. 8, 10, 22, 34–36. |
| 2026-11-21 | D-007 | A | Use the GDD cumulative level-price formula and charge the difference between rounded cumulative totals. Interpolate applicable stat outputs linearly between reviewed Lv.1 and Lv.100 endpoints. Round integer-valued outputs once to nearest, halves up. Carry fractional Logistics Post yield across 10 s payouts while retaining the exact base endpoints. | Keeps prices deterministic and raw stat data compact. Intermediate Post upgrades improve long-run generation. | GDD pp. 8, 20, 33 §§ G.3, M.2, T.4. UI pp. 64, 69, 116. |
| 2026-11-21 | D-008 | A | **C1-01 input and starter fixture only.** Trial a 350 ms hold measured in real touch time. Release below it can activate an eligible skill. At the threshold, show Retreat and suppress the tap. Confirm eligible targeted skills. Use the S10 badges of 12 Tokens for Scout Sniper and 10 for Patrolman as labeled fixture values. Review remaining constants per ability. | Makes touch behavior testable without applying prototype costs or timings to the full roster. | GDD pp. 8–13, 16–17, 29, 33 §§ G.2–5, H.1–3, J.1–2, O.3, T.4. UI pp. 22, 25–28, 66. |
| 2026-11-21 | D-009 | A | Use HR capacities 3/4/5/6/8 and built Mechanical capacities 2/3/4/5/6. An ordinary Post outside C1-01 uses a Mechanical slot. If a player lacks a legal opening after C1-01, show the Mechanical build route and verify a reachable 20,000 Funds purchase and legal C1-02 deployment. C2-07 supplies one mission-only Firebreak Beacon outside selected Facility slots before the first Heat wave, with normal placement and price. | Keeps room progression meaningful and makes scenario supplies explicit without introducing ordinary pre-build slots. | GDD pp. 9, 14, 18–19, 21–22 §§ H.1, I.2, M.1, M.3–4. UI pp. 16–17, 22, 39, 62, 68. |
| 2026-11-21 | D-010 | B | Add 20% at the first collected mature cycle of each distinct species. One additional mature collection after all four are recorded grants the final 20%. The fourth distinct species triggers the single nest-box discovery. Each cycle has one watering checkpoint halfway through its base duration. Before Ecology is built the shared Garden screen shows its room requirement. Persist mature scenery, settle each cycle once and free its plot. | Rewards species diversity and makes the 60% Ecology gate reachable without a sixth plot. | GDD pp. 14, 19–20, 27–29 §§ I.1, M.1, M.10, O.3. UI pp. 48–49, 89–93, 111. |
| 2026-11-21 | D-011 | A | Evaluate Chaos eligibility from route, populated waves and the actual loadout. D05 scores only when the otherwise legal plan includes a Post. Remove it from the effective D05 plan, apply exactly 120 Tokens, reject B13 with D05, and validate Start against the resulting setup. Score actual effective filled slots and eligible effects. Check Aerial for D11, Siege plus a valid Facility target for D09, actual Heat for Heat effects, generation for D01 and a possible timed Facility build for D10. Keep GDD rounding for D12/D15 and mandatory Story assignments. | Prevents scoring effects with no gameplay impact and keeps the submitted setup consistent with the battle. | GDD pp. 22–25 §§ M.4–7. UI pp. 9, 73, 101. |
| 2026-11-21 | D-012 | A | Pilot one original cutout Ranger at actual phone size before standardizing dimensions, pivots, palette, atlas or exporter. Check idle, movement, attack, hit, HP and locked melee facing, trial a shared left/right flip and record silhouette exceptions. Dialogue portraits keep a distinct pipeline. | Finds readability and rigging issues before producing every Ranger. | GDD pp. 17–18, 29–30 §§ K–L, Q. UI pp. 2–3, 10, 25. |
| 2026-11-21 | D-013 | A | Keep the Godot 4.7.2 project pin, verify matching Android export templates, start with Compatibility and use the storyboard's scalable layout as the initial reference. Run an early development APK on one named team phone for airplane mode, touch and landscape safe area. The 50-enemy stress benchmark comes later. PC setup can proceed in parallel. | Finds platform and input problems early while leaving performance claims to physical measurements. | GDD pp. 4, 28–29, 33 §§ C, O.1, O.4, T.4. UI pp. 2–3. User project configuration. |
| 2026-11-21 | D-014 | A | Keep one register for facts and shipped assets. The mode content lead verifies facts, the asset owner records origin, credits and permission, and the project owner signs off on the reviewed set before distribution. Name individuals when the team accepts the roles. | Gives the team one place to audit sources, attribution and clearance. | GDD pp. 29–33 §§ P, R, S.2, T.3. UI pp. 10–11, 95, 102. |
| 2026-11-21 | D-015 | A | Use a team-controlled release ID for a signed APK shared privately with the team and assessors. The candidate is `com.shahrewan.kenyalangrangers`, subject to namespace confirmation. Name signing and recovery custodians and keep credentials outside Git. Validate offline install, signed update and save continuity under the chosen release identity. Public distribution requires separate approval. | Fits the supported offline demo and keeps the release identity and key recovery under team control. | GDD pp. 28–30 §§ O.1, O.4, S.1. Repository `export/README.md`. |
| 2026-11-21 | D-016 | A | Persist a shuffled 20-item Outreach rotation, the active batch, choice order and submitted answers. Refresh one batch after 20 local-clock hours from the last refresh. A forward clock jump creates at most one eligible batch and no catch-up Funds. A backward jump retains the batch until eligible. Harmful applies the lesser of the listed loss and held Funds, reports the actual deduction and completes the response. Use source education payouts as configurable prototype values. | Preserves offline progress, limits repeats and prevents the wallet from going below zero. | GDD pp. 25–29, 33 §§ M.8–9, O.3–4, T.4. UI pp. 10, 77–88, 110. |
| 2026-11-21 | D-017 | A | In one qualifying Chaos result transaction, grant every newly reached threshold once, record the highest earned tier and personal best, and apply a single payout under D-005. Show the awards together. A first qualifying 3,500-point run earns all three unlocks, Tier 3 and 360,000 Funds before the wallet cap. | Settles high first clears consistently and prevents gaps or duplicate grants after reopening. | GDD pp. 24–25 § M.7. UI pp. 9, 71, 75–76. |
| 2026-11-21 | D-018 | A | Commit Funds, unlocks and their one-time flags in the same versioned local profile transaction. Recover from the last valid backup. If neither copy reads, show a recovery state with reset only through confirmed Settings. An interrupted battle reopens at planning for a new attempt. Restore PR and plants from committed state and timestamps. | Avoids replaying a partial payout or restoring a partially advanced battle clock. | GDD pp. 28–29 §§ O.1, O.3–4. UI pp. 94–97. |

## Open decisions

The remaining values and verification below carry forward from the W00b approval. Status here refers to each remaining item, with the approved scope recorded above.

| ID | Status | Unresolved value or pending evidence | Gate |
|---|---|---|---|
| D-001, D-002 | **VERIFICATION PENDING** | Test clean-save and developed C1-01 replay, ordinary opening with and without a Post, affordable Post-free D05 and a setup with no legal footprint. | C1-01 and ordinary planning |
| D-003 | **SOURCE VERIFIED / PRODUCTION IMPORT OPEN** | W08 checked representative SVG exports and an S10 edit. W21 verified all 116 frame pairs, 56 technical pieces and six matching runtime layouts. A live offline viewer pass, attribution and final art bindings remain open. | [W21 verification](../production/W21_PRODUCTION_ASSET_AUDIT.md#verification) |
| D-004 | **DRAFTS AVAILABLE / REVIEW PENDING** | Review the W13 adaptation of the team Chapter 2 draft and approve the new trigger copy. W18 found the earlier Restoration brief and supplies source-checked draft Outreach and Records replacements. Final team banks and approval remain pending. | [Campaign handoff](../production/W13_CAMPAIGN_CONTENT.md#chapter-2-source-and-adaptation) · [W18 source recovery](../production/W18_EDUCATION_BANKS.md#source-recovery-and-open-approvals) |
| D-005 | **PROVISIONAL** | Shipping wallet cap `TBD` after the 60-day model and repeatable Chaos checks. | Economy lock |
| D-006 | **C32-D REWARDS ACTIVE FOR PLAYTEST** | The approved Campaign table is installed across all 15 operations. The original authored encounter content stays in use. Physical hardware checks and release balance review remain open. | [C32-D verification](../qa/C32_D_ECONOMY_REWARDS.md) |
| D-007 | **RANGER AND FACILITY TRIALS IMPLEMENTED** | The Lv.1/Lv.100 curves are available for playtesting. Final endpoint tuning remains open for owner review. | [Rangers](../qa/C32_C_RANGER_GROWTH.md) · [Facilities](../qa/C32_B_FACILITY_GROWTH.md) |
| D-008 | **MISSING / PROVISIONAL** | Shipping touch tuning, tactical radii, ties, cooldowns, later Post escalation, status stacking, Heat and boss phases. Review the C11 Sentry Tower mount and the Facility tuning in a physical-phone playtest. | Full tactical roster |
| D-009 | **C32-D BEACON ACQUISITION VERIFIED** | Campaign rewards fund the 20,000 Funds Mechanical purchase and C1-02 ordinary Post. A successful C2-07 clear or replay recruits the Beacon. C2-07 continues to use its own Lv.1 supply. | [C32-D verification](../qa/C32_D_ECONOMY_REWARDS.md) |
| D-010 | **PROVISIONAL** | C20 verifies the three-species gate, fourth-species visitor, offline midpoint and one-time collection. Final payout tuning and any separate first-species discovery award remain `TBD`. | [C20 verification](../qa/C20_RESTORATION_MATRIX.md) |
| D-011 | **C16 VERIFIED OFF-DEVICE / PROVISIONAL** | Eligibility and trial stacking are implemented and verified in the fixed trial, Story and the deterministic runners. Review overlap balance in configurable Chaos and on a physical phone. | [C16 modifier matrix](../qa/C16_MODIFIER_MATRIX.md) |
| D-012 | **VALIDATION PENDING** | Battle-size pilot, final import/export tooling, part dimensions, atlas settings, palette and pivots. | Mass art production |
| D-013 | **VALIDATION PENDING** | Record the named physical phone, offline/touch/safe-area smoke results and later benchmark. Matching templates and debug APK export are verified. | Android verification |
| D-014 | **W21 PROVENANCE AUDITED / SIGN-OFF OPEN** | W21 indexes known art sources, imported textures, candidates and missing audio. Its placeholder ledger assigns replacement tickets. Name reviewers and verify exact source permissions, attributions and the project owner's asset sign-off before distribution. | [W21 provenance](../production/W21_PRODUCTION_ASSET_AUDIT.md#provenance-and-approval) · [W18 provenance](../production/W18_EDUCATION_BANKS.md#source-privacy-and-rights-review) |
| D-015 | **MISSING / VERIFICATION PENDING** | Confirm release namespace and custodians. Verify signed update and save continuity. | Supported demo delivery |
| D-016 | **C32-D RECORDS BONUSES ACTIVE FOR PLAYTEST** | All four first-perfect chapter awards and existing first-correct awards settle once. Outreach payout guardrails and physical Android remain open. | [C32-D verification](../qa/C32_D_ECONOMY_REWARDS.md) |
| D-017 | **C32-E CAP VERIFIED OFF-DEVICE** | The cap applies to new runs, with the existing score curve and saved trophy/Facility history. Physical phone checks remain open. | [C32-E checks](../qa/C32_E_RECURRING_ECONOMY.md) |
| D-018 | **C15 VERIFIED OFF-DEVICE** | Version 2 migrates C14 v1, restores a valid backup, surfaces an unreadable save and honors confirmed Settings reset. Physical update and broader C23 continuity testing remain open. | [C15 checks](../qa/C15_HEADQUARTERS_MATRIX.md) |

## Initial project approval

| Date | Decision | Authority and effect |
|---|---|---|
| 2026-11-21 | Use Godot 4.7.2, GDScript project configuration, offline Android landscape and the two named PDFs for W00 reconciliation. | User's project instructions and W00 request. |

## D-013 C01 platform verification — 2026-11-21

| Item | Record |
|---|---|
| Editor pin | Godot 4.7.2 stable. Cloud verification used the official Linux x86-64 build `4.7.2.stable.official.ed1daf0bf`. |
| Export template pin | Checksum-verified `4.7.2.stable` standard Android debug and release APK templates installed in the local editor profile. |
| Rendering and layout | GDScript, Compatibility renderer, 1280×720 logical baseline, landscape with expanding canvas and Android safe-area margins. |
| Provisional Android target | ARM64, OpenGL ES 3, Android 9 and 3 GB RAM. Android 11+ and 4 GB preferred. |
| First physical test phone | Model, Android/API, RAM/GPU, display and cutout, and installed build details TBD. C23 started the ADB server successfully. Its attached-device list was empty and the cloud workspace exposes no USB bus. |
| Evidence | Headless editor import, runtime startup, 9 automated checks and Linux/X11 pointer navigation passed. Debug APK export then succeeded with JDK 17.0.21.1, SDK 36, Build-Tools 36.1.0 and Platform-Tools 37.0.3. Android tools verified v2/v3 signatures, alignment and the ARM64 landscape manifest for `com.shahrewan.kenyalangrangers.dev` version `0.1.0-dev`, code 1, min API 24 and target API 36. See [the phone smoke procedure](../../export/README.md). |

## D-006 C02 fixture evidence — 2026-11-21

The T01 fixture keeps the D-006 counts and cadence. C02 uses test-only values of 0.65 tiles per combat second and 10 Integrity per real escape. The deterministic runner resolved all 14 enemies as a perfect clear at tick 4021 in the no-delay defeat case. It also verified a normal clear with an escape, defeat at zero Integrity and a separate cinematic withdrawal with no combat changes. Final stage timings, path speeds and escape costs remain open.

## D-008 C03 input fixture — 2026-11-21

The deployment preview uses the approved 350 ms real-time hold and 10/12 Token Patrolman/Scout costs. The 60-Token test budget, five-combat-second retreat cooldown, illustrative ranges and extra test card prices are fixture-only values. Touch sets facing from the half of the anchor tile under the release. A targeted skill requires a covered tile tap plus explicit confirmation. See the [C03 phone check](../../export/README.md#c03-deployment-smoke-test) for pending device calibration.

## D-007/D-008 C04 logistics fixture — 2026-11-21

First Contact supplies one free Starter Post and applies D01, so Level 1 earns 9 Tokens per 10 combat seconds. The ordinary loadout fixture uses 20 Tokens for the second accepted Post and adds 5 for each following accepted Post, with a six-second build and eight-second deployment cooldown. A cancelled repeat build refunds its full cost and retains the cooldown and next price tier. These repeat-Post values and cancellation policy are provisional. The separate D05 fixture grants 120 Tokens and excludes all Posts. Sonic Turret uses the documented seven-second base build at every level.

## D-006 C05 First Contact tuning — 2026-11-21

The C05 mission keeps T01, 6/8 sequential Forest Trespassers, 3.5-second spawning, 25-second rest and D01. It trials a 10-second opening allowance, 0.29 tiles per combat second and 10 Integrity per ordinary escape. The scope is First Contact. The C02 fixture keeps its independent timings. Local C05 test rewards are provisional: 100 Funds for first clear and 50 additional Funds for first perfect clear. A replay cannot repeat either credit. This pilot save is separate from future Campaign progression and economy tuning. The phone playtest remains the C05 exit gate.

## D-012 C07 pilot evidence — 2026-11-21

The W06 Scout v0.2.0 kit runs in a 19-bone standalone preview at its authored scale. Linux checks covered pivots, ordering, both facings, clip timing and sampled joint readability. Physical-phone readability, touch and performance remain pending before the rig pattern is adopted for the rest of the roster.

## D-001, D-002 and D-018 C09 integration — 2026-11-22

The C1-01 plan and battle share the same opening deployment validation and fixed mission supply. Start checks for an affordable legal footprint with the effective Token rules. The normal player profile has no HQ R&D unlocks at this milestone. The C09 fixtures exercised eligible B05 with a supplied unlock and an ineligible effect with a missing required action. B05 adjusts the trial Ranger's direct damage from 24 to 26 using nearest-integer rounding. Review other effect stacking with the R&D catalog.

The optional Leader name is stored in the existing version 1 local profile transaction. A legacy or cleared profile without a name opens naming and retains earned Funds and first-clear flags. Confirmed abandon leaves the draft ready for another attempt without awarding Funds. The C05 payout amounts remain provisional. The C09 Android debug export uses the same editor and template pin as C01. The measured 48 dp targets, safe-area fit and named device are still pending. See [the phone procedure](../../export/README.md#c09-navigation-and-battle-ui-phone-check).

## D-007 and D-008 C10 Offense tuning — 2026-11-22

The editable Lv.1 Offense resources use the GDD's HP, damage and attack intervals. The 12/18/16 Token costs and five-second redeploy delay apply to the sandbox. A paid redeploy starts a fresh placement with its original charge capacity. Lv.100 endpoints and shipping prices still need review.

- Scout and Crowd use square radius two. Focus is available with the Scout Records enhancement. It deals 24 HP on confirmation, immobilizes for 1.5 combat seconds, marks for six, and recharges in twelve. The enhanced basic attack adds a trial 25% against marked enemies. Without the enhancement, marked enemies still have priority.
- Crowd's basic EMP uses radius-one splash around the leading eligible enemy with the GDD's proposed +30% against Technological targets. The 50 HP active uses the same splash radius. Its field halves movement speed while occupied for four combat seconds, with a fifteen-second recharge. Splash damage requires attack coverage. Enemies entering the field receive slow while inside it. Equal target progress uses encounter order.
- Guard keeps block one and two fixed front tiles. Its 46 HP heavy attack stuns for one combat second and resets the two-second basic attack interval. Four charges start full and restore one every thirteen combat seconds. Failed activations leave charges available.

The standalone sandbox supplies 100 Tokens, the Scout Records enhancement and three labeled target fixtures. Sandbox results and unlocks stay local to the encounter. The C05 device gate for Campaign expansion remains open. See the [device procedure](../../export/README.md#c10-offense-sandbox-phone-check).

## D-007 and D-008 C11 Facility tuning — 2026-11-22

The canonical catalog uses the GDD's provisional Lv.1 HP, prices and HP outputs. All effects, timers and geometry use the shared combat clock and typed Resources. Construction length stays fixed across levels. Unlisted shipping values and Lv.100 HP or output endpoints remain open. [Facility catalog](../../data/facilities/catalog.tres)

- The Logistics Post keeps the approved first-free behavior and repeat fixture. Medic, Skill Relay and Dispatch build in six seconds with twelve seconds of deployment cooldown. Medic makes one 65 HP kit every eight seconds after completion, stores up to two, and requires confirmation on an injured Ranger within radius three. Skill Relay subtracts three seconds from current skill recharge in radius two every eight seconds. Dispatch subtracts three seconds from existing deployment cooldowns across the loadout every ten seconds. Mechanic prioritizes the most missing HP among Facilities and Barricade Ops within radius two, including construction sites. It repairs 20 HP per three-second action.
- Sonic builds in seven seconds and uses the C04 retry behavior. It hits eligible ground targets within radius two and reduces their speed to 65% for 1.5 seconds. Electric builds in eight seconds with a thirteen-second deployment cooldown, uses radius two and spaces its three shots by 0.2 seconds before the 5.5-second recovery. It rounds the Technological bonus per hit and retargets if the burst target leaves reach. Canopy builds in nine seconds with fifteen seconds of cooldown, chooses Aerial first in radius three and applies its radius-two splash within firing reach. Same-priority targeting uses route progress then encounter order.
- Sentry Tower builds in nine seconds with fifteen seconds of cooldown. The passive mount accepts one elevated ranged attacker on its base and adds one tile to its square range. A completed Tower detects concealed targets within radius four. On destruction, the mounted Ranger lands on the legal elevated base with the same HP and the cell above is released. Firebreak builds in six seconds with ten seconds of cooldown and multiplies stage Heat generation by 0.6. Multiple effects use the strongest slowdown with a positive rate. Calltower builds in six seconds with twelve seconds of cooldown. It stocks one eight-Token discount every ten seconds. A claim applies to the next successful Specialist deployment and only one claim can be pending.
- Coordination Hub, Reinforced Cover and Disruption build in seven seconds with fourteen seconds of deployment cooldown. Each uses a radius-two square. Hub adds 25% Ranger attack rate and scales the remaining interval when the bonus changes. Cover reduces eligible ally damage by 25%. Disruption reduces enemy attack damage by 20% and adds one second to tagged windups started in range. Outgoing and incoming effects multiply with one final round. Hit permission is checked at targeting and damage settlement.

The Facility sandbox uses a 40-point Heat cap, ten Integrity per reset and labeled test targets. Outpost Mechanic is available there for repair testing. The Barricade Ops and Specialist cards are fixtures for their named interactions. The C05 phone gate for Campaign expansion remains open. [Android checklist](../../export/README.md#c11-facility-sandbox-phone-check)

## D-006 and D-008 C12 enemy and boss tuning — 2026-11-22

The catalogs specify the sourced HP, Danger, damage intervals and Chaos point weights. Movement and escape values in the resources are provisional. C1-01 uses the catalog's E01 with its existing 0.29 tiles per combat second and ten Integrity on escape. The other ordinary enemies trial ten Integrity on escape. An escape by Wildlife Trafficker or Poacher Leader ends the operation immediately. Captain and Foreman trial 30 and 50 Integrity on ordinary escape. An operation requiring capture ends in defeat if its Captain escapes. [Standard catalog](../../data/enemies/catalog.tres) · [Boss catalog](../../data/bosses/catalog.tres)

| Trial effect | Timing and scope in combat seconds |
|---|---|
| Runner Sprint | First at two seconds, seven-second repeat after firing, two-second window at 1.6× movement. |
| Smoke | Conceal on entry for 2.5 seconds, repeat every eight seconds. Live detection and the scan can reveal it during the window. |
| Signal Jammer | First at two seconds, 0.6-second windup, seven-second repeat, radius three. Two seconds of skill lock and two added seconds to pending recharge. |
| Tracking Bot | First at 1.5 seconds, 0.4-second windup, six-second repeat, radius two. Applies 0.7× Ranger attack rate for three seconds. |
| Net Trapper | First at 1.5 seconds, 0.7-second windup, seven-second repeat, radius two. For 1.75 seconds the Ranger maintains its block and can retreat while attacks and skills are interrupted. |
| Breacher Knockdown | Targets its blocker after a 0.5-second windup, with a seven-second repeat and a 1.75-second effect. Barricade Ops resists. |
| Siege | Demolitionist uses radius one and a 0.6-second windup. Mortar uses radius three and a two-second windup. Both use their sourced damage and repeat intervals. |
| Heat and marks | The trial Heat cap is 40 with ten Integrity loss per reset. Ignition adds eight per second before Firebreak. The scan fixture reveals and adds a 2% received-damage mark for eight seconds, with a three-second recharge. At ten marks, a new one replaces the oldest. Mark amplification applies once after the existing attack output. |

Boss Danger five, thresholds and timing below are trial values. A threshold is evaluated on the next combat tick after damage. Crossing several thresholds presents them in authored order. Dialogue holds both the next threshold and any scheduled arrivals. The following phase and actor values are in the boss resources.

- At 70% HP, the Captain calls two Poachers at one-second spacing after one second. Its radius-three aura multiplies nearby allies' movement by 1.2. A stage with the singular final Captain capture objective settles the capture immediately and withdraws its support. Ordinary waves settle all scheduled reinforcements.
- At 65% HP, the Foreman gains 600 temporary HP for five seconds and adds four Heat per second to its base ten. Temporary HP absorbs hits first and expires on the combat clock.
- At 70% HP, the Leader queues two Contraband Runners with a one-second delay and spacing. At 35%, it adds one Runner after 1.5 seconds and moves at 1.5× its base speed through the final phase. Scheduled Runners continue to count toward victory.

The selectable sandbox uses T01, 500 trial Tokens, the authored catalog and test fixtures for the Seer scan and Barricade resistance. The three canonical boss templates retain their mission IDs. Sandbox announcements and wave setups are fixtures for testing until Campaign authoring. [Encounter matrix](../qa/C12_ENEMY_MATRIX.md)

## W13 Campaign content proposals — 2026-11-22

The team draft is available for D-004 review. W13 adapts its Chapter 2 regional transitions and outcomes, with new C1, wave, phase and exception copy explicitly marked proposed. D-006 playtest queues preserve the GDD wave counts and use labelled trial opening delays and Heat tuning. Final stage payouts remain TBD. D-008 needs a ruling on the Foreman's Story escape. The C12 resource uses an ordinary 50-Integrity escape trial, so the review script includes a conditional clear after that escape. D-009 still needs an end-to-end funded, legal C1-02 opening and confirmation of permanent Firebreak ownership. [W13 acceptance and decisions](../production/W13_CAMPAIGN_CONTENT.md#c14-acceptance-and-decisions-to-close)

## C14 Campaign playtest — 2026-11-22

- D-004, D-006 and D-014. The build reads the exact W13 queues and draft dialogue. The six W08 map layouts use labeled board art and speaker/pose placeholders. C2-07 and C2-08 retain the proposed Heat cap of 100 and lose 10 Integrity on reset. The Foreman's 50-Integrity ordinary escape and alternate ending remain a playtest choice. The Captain, Wildlife Trafficker and Poacher Leader use the recorded fatal outcomes.
- D-005, D-009 and D-018. The version 1 Campaign profile starts with the GDD's proposed 10,000 Funds and borrows the Leader name from the C05 profile. Finance Lv.1 stores two Funds per active, unpaused second and caps storage at 12,000. The trial wallet cap stays at 9,999,999. HQ access in this build covers HR Lv.1 capacity, the 20,000 Funds Mechanical purchase and the four GDD Control upgrades. At the initial balance the first Mechanical purchase needs 5,000 active seconds of Finance income. Stage, perfect, replay and completion payout amounts stay TBD and award no credit while unset. C2-07's Firebreak is supplied per attempt.
- D-007 and D-008. Patrolman and Barricade Ops use the GDD's Lv.1 attacks and blocking. Combat Medic heals the lowest-HP eligible Ranger in a provisional square radius two with the GDD's 24 HP and 2.2-second cadence. Medic's 14 Tokens, Barricade's 18 Tokens and the current cooldowns are trial values. Barricade's shove, Records upgrades and five remaining Ranger combat kits need their own completion checks.
- D-013 and D-015. Godot `4.7.2.stable.official.ed1daf0bf` and matching `4.7.2.stable` templates built the ARM64 development APK with OpenJDK 17.0.21.1, SDK Platform 36 and Build-Tools 36.1.0. Linux 960×540 and synthetic touch were exercised. Physical model, Android version, installed APK result, cutout and measured touch sizes remain pending. [Export and phone procedure](../../export/README.md#c14-campaign-phone-check)

## C15 Headquarters and local progression — 2026-11-22

- D-005 and D-009. The eleven-room data reproduces the exact GDD schedule and 16,160,000 Funds maximum. A new profile has three free rooms and the proposed 10,000 Funds start. Finance uses the five sourced active rates and separate storage limits. HR and Mechanical directly update the ordinary planner. Ecology Lv.5 checks 60% restoration and Outreach Lv.5 checks five Best or Acceptable responses in addition to the room price.
- D-007. All 25 deployable IDs use the cumulative level-price formula. Ordinary Logistics Posts interpolate the sourced 10-to-15 Token yield with a carried fraction. The mission supplies in C1-01 and C2-07 retain their authored levels. The other unapproved Lv.100 endpoints remain unset and the catalogue calls this out before purchase. Five Rangers from the pending combat classes can hold persistent levels after recruitment. Their field kits remain pending.
- D-016 and D-018. The Campaign profile uses a single capped wallet and schema version 2. Migration keeps C14 progress and preserves a valid backup. Finance claims preview overflow and immediate rewards report discarded Funds. Outreach records the actual Harmful deduction with the response. Quiz and garden checkpoints have versioned save fields and settlement tests. Unreadable copies require recovery and confirmed Settings reset. Confirmed reset leaves a durable marker until the old backup is invalidated and a fresh profile is written. [Save contract](DATA_CONTRACTS.md#persistent-save-contract)
- D-013 and D-015. The Godot 4.7.2 ARM64 debug export, Linux layout and synthetic transaction checks passed. Physical install, signed update continuity, target density and touch remain pending. [Device procedure](../../export/README.md#c15-headquarters-phone-check)

## D-011 C16 battle modifier playtest — 2026-11-22

- Add same-stat percentage points before rounding, then apply named conditional multipliers at their calculation step. Treat B07 as recovery rate and D04 as duration. Apply D15's ceiling before B04's reduction. B15 disables all manual battle skills. Review these overlap conventions for release once configurable Chaos can be playtested. [C16 stacking and applicability](../qa/C16_MODIFIER_MATRIX.md#stacking-and-applicability)
- Evaluate effects with the effective loadout, legal board geometry and populated enemy waves. D05 validates the baseline Post and the 120-Token Post-free opening separately. The fixed trial uses the authored T01 route with 11 enemies in two waves, an 18-second opening and Heat cap of 100 with 10 Integrity lost per reset. The trial stages and counts are QA fixtures.
- D-013 and D-015. Godot `4.7.2.stable.official.ed1daf0bf` with `4.7.2.stable` templates, OpenJDK 17.0.21.1, SDK Platform 36 and Build-Tools 36.1.0 exported the signed ARM64 development APK. Verified Linux at 960×540 and the extracted Android resources on the host. Device model, Android version, installed result and cutout remain pending. [Device procedure](../../export/README.md#c16-modifier-phone-check)

## C17 Rainforest Chaos playtest — 2026-11-22

- D-006 and D-008. The composer reuses the six W08 boards. Trial pacing is an 18-second opening, 2.5 seconds between queued enemies and 18 seconds between populated waves. Groups follow catalog order. Gunung Mulu alternates the two existing entry lanes by populated group and starts successive populated waves on alternate lanes. Imbak Canyon inherits the W13 trial Heat cap of 100 and 10 Integrity loss per reset. Long-queue balance remains a playtest question.
- D-011 and D-017. The worked configuration resolves to 1,350 points and 54,000 Funds. Any registered escape forfeits the payout. Boss reinforcements participate in the battle without adding configured points. First qualifying 3,500 crosses all three thresholds in one capped wallet credit, and the trophy stops at Tier 3.
- D-018. A launched challenge saves its original configuration as an optional v2 field. Interruption returns to that plan for a fresh attempt. Result and abandon close the marker. A qualifying save commits the marker removal, personal best, threshold flags, ownership and wallet together. A failed result commit can be retried on the result screen.
- D-013 and D-015. Godot `4.7.2.stable.official.ed1daf0bf`, matching `4.7.2.stable` templates, OpenJDK 17.0.21.1, SDK Platform 36 and Build-Tools 36.1.0 produced the signed ARM64 development APK. Verified the Linux 960×540 pointer flow and the extracted APK gameplay on the host. Phone model, Android version, install, cutout and measured performance remain pending. [Device procedure](../../export/README.md#c17-rainforest-chaos-phone-check)

## C19 Outreach and Records — 2026-11-23

- D-004 and D-014. W18 draft revision 1 passed source validation. The player loader reads approved runtime files and requires numeric Records awards. Final content approval and Records amounts remain open. [Runtime intake](../../data/education/README.md)
- D-008. Patrolman's sourced counter adds six against an aggressor. Scout keeps the existing Focus and marked-hit behavior. Emergency Treatment uses the proposed 65-HP cleanse and one kit per deployment as a playtest choice. Exact Patrolman and Woods Tracker HP increases, Combat Medic's shorter automatic heal interval and Woods Tracker's redeploy reduction remain unset.
- D-016 and D-018. Outreach refreshes from its persisted local anchor and keeps actual signed settlement. Records uses active ticks, pauses on focus loss and checkpoints at normal exit and one-second intervals during a question. Version 2 keeps the original question and chapter flags and accepts the new optional bank revision and feedback fields. [C19 verification](../qa/C19_EDUCATION_MATRIX.md)
- D-013 and D-015. Godot `4.7.2.stable.official.ed1daf0bf` and matching `4.7.2.stable` templates produced the signed ARM64 build with OpenJDK 17.0.21.1, Platform 36 and Build-Tools 36.1.0. Native Linux and packaged host checks passed. Phone model, Android version, text size, cutout and installation await a connected device. [Device procedure](../../export/README.md#c19-education-phone-check)

## C20 Habitat Restoration — 2026-11-23

- D-010. C20 uses GDD p. 27's 18/36/48/72-hour durations, stated cycle values and all five milestone amounts as playtest values. Every mature cycle grants its base reward. The separate first-species Funds award remains unset. Ecology Lv.5 requires both the 60% participation milestone and 900,000 Funds. [C20 verification](../qa/C20_RESTORATION_MATRIX.md)
- D-018. Local growth checkpoints save on visit, stage change, background and normal exit. A saved stage survives backward clock changes. The second half starts at watering, and late watering skips no growth. Backward changes can delay future growth and forward changes can advance it up to the next gate. An interrupted save or replayed action cannot credit the same cycle twice. [Save contract](DATA_CONTRACTS.md#habitat-restoration)
- D-014. C20 uses W19b's development art. The guide, first species collections and the nest box save references to the existing fact register. C19's approved-bank gate controls visible fact copy. W18 copy and final art clearance await their existing reviews. [W19b handoff](../production/W19B_RESTORATION_ART.md) · [Runtime intake](../../data/education/README.md)
- D-013 and D-015. The signed ARM64 debug APK used Godot `4.7.2.stable.official.ed1daf0bf`, matching `4.7.2.stable` templates, OpenJDK 17.0.21.1, SDK Platform 36 and Build-Tools 36.1.0. The 960×540 Linux pointer run and packaged host checks passed. Device model, Android version, installed result, touch and cutout fit await a physical phone. [Device procedure](../../export/README.md#c20-restoration-phone-check)

## C22 UI and audio integration — 2026-11-23

- Development defaults are Master 80%, Music 45%, SFX 75% and text 100%, with 115% and 130% alternatives. Presentation preferences use a separate local file so Campaign reset and recovery can keep the controls readable. Original procedural music and cues support mix testing. Speaker silhouettes and pose captions support dialogue pending approved portrait imports.
- The Linux Compatibility recording verified the mix and opening dialogue. Godot `4.7.2.stable.official.ed1daf0bf` and matching templates produced the ARM64 debug build. Physical device identity, Android version, touch, cutout and speaker results await a connected phone. [C22 verification](../qa/C22_PRESENTATION_MATRIX.md)

- C22 source review. Pause Settings shares the saved audio and text controls and returns to the frozen battle. Main Menu and recovery Settings provide the confirmed wipe. The S53 conservation citations are available offline while reviewed articles use the approved-bank gate. [Source and gameplay audit](../qa/C22_SOURCE_AUDIT.md)

## C23 audit — 2026-11-23

- D-005, D-006, D-009 and D-010. The prototype 9,999,999 cap, stage award data, restoration values and Chaos rules retain their existing settings. The six-source budget, measured Chaos loop, Garden ceiling and delayed-spending loss are submitted for balance review. Firebreak permanent recruitment and W18 approval remain open. [60-day model and proposals](../qa/C23_SYSTEM_AUDIT.md#sixty-day-balance)
- D-013 and D-015. Godot `4.7.2.stable.official.ed1daf0bf`, matching templates, Compatibility, ARM64, target API 36 and minimum API 24. C23 exported a separate development benchmark package. Three runs on Linux software rendering reached 42.47–50.78 FPS. Candidate phone model, OS, GPU, memory and measured FPS await an attached device. [Benchmark and artifacts](../qa/C23_SYSTEM_AUDIT.md#dense-wave-benchmark)
- D-018. Failed abandon/discard writes preserve retryable state. Records rejects invalid revisions and garden recovery detects already-settled active cycles. A forced Linux process kill with a partial temporary file preserved the committed answer and plant. The save schema stays at v2.

## C24 private Android rehearsal — 2026-11-23

- D-013. Godot `4.7.2.stable.official.ed1daf0bf`, `4.7.2.stable` release templates, Compatibility, ARM64, min API 24 and target 36. No Android device was attached. Actual model, OS/API, RAM/GPU, cutout, offline playthrough and frame times remain unverified. [Device matrix](../qa/C24_RELEASE_SIGNOFF.md#device-and-host-matrix)
- D-014 and D-015. RC1 uses the Kenyalang Rangers display name, existing development icon and signer, `com.shahrewan.kenyalangrangers.dev`, version `0.1.0-rc.1`, code 2. This internal build permits testing an update from the matching code-1 package. The proposed team namespace, shipping icon, rights, signing and recovery custodians still need owner confirmation. Private APK sideloading is the delivery target. [Rebuild and sign](../../export/C24_HANDOFF.md#rebuild-and-sign)
- D-018. A host process using C23 package data wrote room levels, a plant and the wallet. Two RC1 processes using the same profile restored and settled the garden award once. The Android package-manager update and hardware continuity checks remain open.

## W25 Campaign review package — 2026-11-23

- D-004, D-006 and D-014 stay open for approval of 73 draft sequences, 14 hint records, exact queues and the 46 unset payout fields. The review distinguishes the C05 fixture, published first-pass counts and the C24 runtime trial. [W25 approval plan](../production/W25_CAMPAIGN_COMPLETION.md)
- D-005, D-007, D-008, D-009, D-011 and D-018 retain their existing scopes. The proposals isolate first-play funding, saved reward flags, pre-clear counters, Firebreak acquisition, Heat, shared balance and the Foreman branch. A selected proposal requires a separate recorded owner decision. [Pending proposals](../production/w25/PROPOSALS.md)

## C26 Campaign placeholder scope — 2026-11-23

The owner authorized C26 to approve consistent W25 Campaign content for the playable placeholder, requested faster base enemy movement, and clarified repeat deployment. W25 is pinned at `f473668`. The following scope is approved for this placeholder. Production balance and assets retain separate review.

| Decision | Accepted scope and rationale |
|---|---|
| D-004 / D-014 · W25-C1-01 through W25-C2-10 | The 73 reviewed storyline sequences and 14 hints use the W13 stable IDs, speaker/pose bindings and trigger predicates dated in the C26 stage files. C1-03 teaches hold/retreat before optional earned skills. Five clearance lines describe recruitment and field preparation consistently with the roster. The first-clear finale retains the epilogue and its cited tree-cavity fact for this use. |
| D-006 / D-009 · W25-FUNDS-1 | A first ordinary or perfect C1-01 clear adds 10,000 Funds. Starting with 10,000 reaches exactly the 20,000 Mechanical price before optional spending. The test-only C05 values stay 100/50. |
| D-018 · W25-SAVES | Existing v2 clear and perfect flags and earned grants carry over. An already recorded first C1-01 clear has consumed that milestone. The approved path for those profiles remains Finance, and later perfect records can still be earned. |
| D-006 / D-007 / D-008 / D-011 · W25 queue and boss baseline | The exact W13 group order, opening delays, mapped entries, rests and triggers remain the placeholder baseline across 15 stages and 49 waves. The C1-03 messenger stays cinematic, C1-05 retains Captain capture, and E15 and Leader escape stay fatal. Foreman's existing ordinary 50-Integrity escape, phase parameters, T05 Heat tuning and C2-07-only Firebreak supply remain playtest values pending true late-stage clears. |
| D-006 / D-008 · C26 owner movement and deployment | Multiply the original 15 enemy and three boss movement speeds by 1.10 in the shared resources. Existing speed and aerial modifiers apply to the new bases. All ordinary cards permit repeated placements. Base Ranger cooldowns are Patrolman 12 s, Scout Sniper 14 s, Combat Medic and Outpost Mechanic 16 s, Guard Veteran and Crowd Controller 18 s, Barricade Ops 20 s. Sonic Turret uses 11 s and the other Facility resources keep their existing 8–15 s values. These timings are documented C26 placeholder choices. |

W25-FUNDS-2/3 lack 45 exact integer amounts. W18 remains a reviewed draft with undecided Records payouts. The five pending field kits, W21 asset queue, final Firebreak ownership and final Foreman tuning remain separately open. [W25 proposals](../production/w25/PROPOSALS.md) · [C26 evidence](../qa/C26_CAMPAIGN_MATRIX.md)

## D-012 and D-014 W27 cutout direction — 2026-11-23

The owner approved the First Contact review batch for production redraw and specified removing caps from the Trespasser and enemies generally. Bare heads distinguish enemies from the Rangers’ caps and Scout’s marked hat at combat scale. W27 applies this to the new E01 kit. The existing Scout and four Logistics Post layers remain the reference assets for their roles. Final runtime appearance, phone checks and D-014 release clearance remain open. [First batch](../production/w27/ART_REVIEW_BATCH_01.md) · [Cutout import evidence](../production/w27/IMPORT_ACCEPTANCE.md)

## D-012 W27 exact study fidelity — 2026-11-23

The owner rejected the independently redrawn W27 actor artwork and directed the cutouts to replicate the studies. Preserve the approved image's visible pixels, including proportions, colors and shading, when separating parts. Hidden areas get the fill needed for articulation. E01 retains the bare-head direction from the preceding decision. [Study comparison](https://github.com/Shahrewan/Kenyalang-Rangers/blob/b6980b0d3cec2c4b3df5e384696cee98fb7e9087/docs/production/w27/review/study_comparison.png) · [Rig verification](../production/w27/IMPORT_ACCEPTANCE.md)

## D-012 W27 approved style and enemy palette — 2026-11-23

The owner approved the study-matched style and requested a stronger red presence for enemy artwork. Use restrained rust and brick accents in enemy cloth or equipment. E01's rust jacket is the first reference, with its original silhouette and cutout registration preserved. [W27 palette and validation](../production/w27/IMPORT_ACCEPTANCE.md#enemy-palette)

## First Contact staging art — 2026-11-23

The First Contact art handoff uses the existing T01 geometry and a quiet waterfall clearing. The entry sign and tree-veiled tunnel have separate art registrations. Story uses a fixed 15-node board with Control Room fog and an independent prerequisite lock. Scout's tracer is a presentation sprite driven by an accepted shot in the future binding. [Stage art and source references](../production/FIRST_CONTACT_STAGE_ART.md)

## T01 woodland edge and separate art — 2026-11-23

The owner approved the stage kit and directed T01’s exit artwork to follow the sand trail into dense woods at the map edge. The terminal cell at `(11,3)` draws a continuous sand trail with separate woods behind and in front of the enemy. The terrain, interface, effect and Post layers have individually addressable exports. [Woodland art contract](../production/FIRST_CONTACT_STAGE_ART.md#woodland-edge-and-separate-exports)

## D-012 and D-014 C28-A runtime binding — 2026-11-24

C1-01 uses the approved First Contact art on Godot `4.7.2.stable.official.ed1daf0bf` with matching `4.7.2.stable` export templates. Actors use the existing clock and combat events. The visible E01 disappears when the existing escape event fires, with its terminal clip sampled under the canopy. The T01 map, roster, timings, 10% C26 movement boost, type cooldowns, progression and save schema retain their existing sources. PC captures cover 1280 × 720 and 960 × 540. The ARM64 development package is ready for a named Android phone. ADB listed none in this workspace. [Test evidence and phone procedure](../qa/C28_A_FIRST_CONTACT.md)

## D-012 and D-014 W29 evidence — 2026-11-24

W29 used the existing C28-A look, scale, layer and registration as its production reference. The original E02 Poacher cutout set passed isolated import and playback checks. Its layered source, measured pivots and provenance are recorded in the [W29-B01 acceptance report](../production/w29/W29_B01_IMPORT_ACCEPTANCE.md) and [source manifest](../../assets/source-art/enemies/e02/manifest.json). Owner visual review, live C1-02 binding, phone validation and D-014 release sign-off remain open.

## D-012 W29 approved bases for standard units — 2026-11-24

The owner declined E02 v0.1 and directed standard units to start from the approved art itself. Use Scout Sniper and Patrolman as the Ranger bases and Forest Trespasser as the human enemy base. Preserve their proportions, face treatment, line weight and finished texture wherever the role permits. Use small wardrobe and equipment changes for identification. Reserve major silhouette and proportion changes for bosses. E02 v0.2 uses the exact E01 head, limbs and pivots with a neckerchief and field satchel. Approval of the reuse rule is recorded here. The revised E02 artwork awaits visual review. [Revised art plan](../production/W29_PRODUCTION_ART.md#delivery-plan) · [Review sheet](https://github.com/Shahrewan/Kenyalang-Rangers/blob/b6980b0d3cec2c4b3df5e384696cee98fb7e9087/docs/production/w29/w29-b01-review.png)

The owner accepted E02's shared proportions and requested a distinct hairstyle and outfit. E02 v0.3 retains the height, face proportions, rig pivots and sockets. Its short side-part and utility-vest outfit await visual review. [Current comparison](https://github.com/Shahrewan/Kenyalang-Rangers/blob/b6980b0d3cec2c4b3df5e384696cee98fb7e9087/docs/production/w29/w29-b01-review.png)

## D-012 W29 full production direction — 2026-11-24

The owner approved Poacher v0.3 and directed the rest of the roster to follow the accepted style. The broader work uses the exact standard-unit anatomy and changes costume, hairstyle and role gear. The owner requested Facilities fitted to their existing tiles and stationary, role-dressed staff loops in Headquarters. The full asset pack applies those directions and carries its own visual review sheets. D-014 release clearance for new art and physical Android verification are open. [Delivery and evidence](../production/w29/W29_PRODUCTION_DELIVERY.md)

## W29 artwork approval for rigging — 2026-11-24

The owner approved the W29 visuals at `b3c0243` for the rigging and animation handoff. Use the approved shapes, colors, silhouettes and registered part placement as the reference pose. Future boss designs may use more distinctive silhouettes, costumes and visual motifs to stand apart from the standard roster. The handoff uses the current boss artwork. [Rigging handoff](../production/w29/W29_PRODUCTION_DELIVERY.md#rigging-handoff)

## D-012 and D-014 C28-B runtime binding — 2026-11-24

C1-02 uses the reviewed W29 E02 v0.3 rig and Intel badge on Godot `4.7.2.stable.official.ed1daf0bf` with matching `4.7.2.stable` templates. The shared combat clock and existing actor state drive six E02 clips. The normal fixture matches W29 main at tick 8169. D02, the ordinary Post footprint, repeat cooldown and cancellation refund use their existing rules. Captures passed at 1280 × 720 and 960 × 540. The ARM64 debug package passed its resource audit and host replay. ADB listed no attached phone, so device validation and D-014 release clearance remain open. [C28-B verification](../qa/C28_B_HOLD_THE_LINE.md)

## D-012 and D-014 C28-C runtime binding and Developer Funds — 2026-11-24

C1-03 binds the reviewed W29 Runner, Combat Medic, Sonic Turret and messenger visuals to the existing combat and dialogue events. The messenger remains a noncombat presentation event after wave two. The owner requested Developer Funds in Settings. Adjustments change the existing local wallet within 0–9,999,999 and save through the profile writer. The mission's unapproved award values remain pending. Godot `4.7.2.stable.official.ed1daf0bf` and `4.7.2.stable` templates were used for the capture and ARM64 export. ADB listed no phone. [Verification and device procedure](../qa/C28_C_NARROW_ESCAPE.md)

## D-014 C29 Headquarters presentation — 2026-11-24

The W29 HQ manifest controls the visual registrations for the live building and department inserts. Existing saved room levels and Chaos tier control their appearance. The shared artwork and hitbox scale can scroll to retain the touch minimum, and Work loops pause outside active viewing. Godot `4.7.2.stable.official.ed1daf0bf` and matching templates produced the PC evidence and debug APK. Physical Android checks remain open. [HQ evidence](../qa/C29_HEADQUARTERS_VISUALS.md)

## D-012 and D-014 C28-D Campaign presentation — 2026-11-24

The approved W29 registrations bind all 15 Story operations to their existing stages and combat clock. The first three T01 operations retain their pilot bindings. Prepared Ranger art without a field kit stays attached to existing ownership presentation only. The authored dialogue and outcomes, Funds approvals, combat values, unlock gates and save schema retain their existing sources. Native outputs use Godot `4.7.2.stable.official.ed1daf0bf`, and the signed ARM64 build uses matching `4.7.2.stable` templates. ADB listed no physical phone. [Verification and pending device checks](../qa/C28_D_CAMPAIGN_VISUALS.md)

## C30 trial pacing, shared cooldowns and skill readouts — 2026-11-24

The owner directed Chapter 2 opening pressure to ease through stage-local spawn pacing, with the original opening-wave resources retained for comparison. C30 adds stage preparation and interval factors before existing modifiers. The C2-07 exception supports the supplied Firebreak and reached a zero-escape clear through automatic combat. Use individual combat-time cooldowns of 24–35 seconds for live Rangers and 40–60 seconds for most Facilities. The Logistics Post uses 24 seconds for subsequent copies, retaining its free instant first placement and construction duration. The pending Specialist field kits retain their existing status.

Skill readouts and melee feedback follow actual gameplay. Basic damage, facing, Heat, fatal escape, boss phase and reward rules retain their existing sources. Late C2-08/09 clear feasibility, final tuning and live Android acceptance remain open. [C30 Campaign matrix and evidence](../qa/C30_CAMPAIGN_BALANCE.md)

## C31-A compact battlefield skill readouts — 2026-11-24

The owner directed active skill indicators to be compact orbs beside the character’s head or the Facility’s upper mechanism. The 17 px core at an 80 px tile scales with the board. Use the existing C30 readiness, lock, stock and combat-clock recharge values. The selected-unit panel retains the full count and seconds. Native frames and Android pack verification passed. [C31-A evidence](../qa/C31_A_SKILL_ORBS.md)

### C31-B Ranger field kit playtest tuning · 2026-11-24

- GDD pp. 10–11 §§ H.1–1a and pp. 26–27 § M.9 supply the base combat outputs, effects, recruitment relationships and Records scope. The five previously unavailable Rangers use the same level curve, Funds upgrade costs and saved roster IDs. Their stat growth endpoints still await approval. The first seven Rangers retain their C30 resources.
- The GDD and prior resources leave some field values unspecified. The five new Ranger resources record reversible playtest values. K9 costs 14 Tokens with a 30-second cooldown. Its two-tile rifle targets ground, and its two-tile Howl halves movement and reveals for four seconds with a 12-second refill. Seer costs 14 with a 26-second cooldown. Its two-tile primary throw can chain to two adjacent distinct visible targets. Scan has a six-second refill and its +2% marks expire individually after 20 seconds.
- Woods Tracker costs 10 with a 12-second cooldown. The net affects the highest-Danger targetable ground enemy and immobilizes visible ground enemies within one tile of it for two seconds. Landing a net qualifies a voluntary retreat for half the actual paid Tokens and four seconds off the type cooldowns. The authored Woods Records enhancement uses provisional +10 HP and −2 seconds to its own deploy cooldown. Those two figures implement the Woods portion left open in D-008 for playtest.
- Saboteurist costs 12 with a 14-second cooldown. Its deployment pulse starts at one tile and expands one tile every two combat seconds. The pulse suppresses Technological attacks and abilities until the next pulse. A voluntary retreat refunds half the actual paid Tokens, deals the authored 20 HP in its one-tile area and applies the authored two-second freeze to Technological enemies in that area.
- Strike Team starts at 16 Tokens with a 16-second cooldown. Each voluntary retreat increases the next drop cost by four Tokens, capped at 24 before modifiers. Both ground tiles are reserved immediately. After two combat seconds it selects up to 1/2/3 targetable ground enemies by Danger, dealing the GDD's trial 80/120/160 HP. The rank is captured at deployment and resets between battles. The existing Calltower discount applies after Strained Logistics rounds the full cost. There is no Records chapter for Strike Team.

### C31-C late Campaign and education · 2026-11-24

- D-006 and D-008. C2-08 has 36 seconds of preparation and 2.80/2.15/1.70-second ordinary arrival spacing. The 100-point Heat meter uses a 0.32 stage multiplier before existing effects. An overflow still costs 10 Integrity. The Foreman keeps the 65% phase trigger, 600 temporary HP for five seconds, extra Heat and the existing 50-Integrity ordinary escape trial.
- D-006. C2-09 has 52 seconds of preparation and 3.80/2.80/2.20/1.50 seconds between arrivals by wave. The four waves retain the original 138 enemies, their routes and the E15 fatal escape. The revised opening gives the free Post time to generate Tokens before the first wave. The original C30 pacing remains in the source as the comparison baseline.
- D-009 remains open for permanent Firebreak ownership. The isolated test awarded the Beacon through a legal C2-07 clear. C2-08 still lost with the Beacon alone and original Heat gain. A combined Beacon and 0.55 Heat profile produced a normal and a perfect clear at 10 Integrity, with one of the three profiles still losing. Ship the owned-equipment option with the mission-local Heat adjustment. C2-07 retains its mission supply. Existing Campaign Funds fields remain pending.
- D-004, D-014 and D-016. The owner-requested content pass installs revision 2 for playable testing. It uses the 20 W18 Outreach scenarios, four ten-question Records chapters, the W18 citations and two distinct adaptations from the supplied hornbill quiz. The Records first-correct value uses the GDD's 30,000 Funds trial amount. Four chapter bonuses remain pending at the result screen. Actual correct answers, quiz completion and enhancements retain their existing save flags. Any future credit for already-recorded perfect chapters requires a separate settlement decision. Distribution sign-off remains open.

### C32 economy proposal and validation · 2026-11-24

- D-006 and D-018. C1-01 first clear stays at the approved 10,000. The C32 review proposes the other 45 Campaign values and four Records bonuses. Ordinary-only Campaign receipts would total 6.60M including the finale, and a six-perfect scenario reaches the GDD's 7.42M. The shipped values keep their current statuses. [Owner review table](../production/C32_ECONOMY_PROPOSAL.md)
- D-005, D-016 and D-017. The 60-day evidence isolates recurring Outreach income, the short Chaos loop and the Garden ceiling. Retain the prototype cap while testing recurring-income changes. The lower Outreach upper tiers and positive Chaos modifier allowance are sensitivity inputs only. [Economy evidence](../qa/C32_ECONOMY_AND_PROGRESSION.md)
- D-009 and D-018. Preserve earned flags and recommend keeping Firebreak as C2-07 mission supply. The test demonstrates repeatable funding for legacy Mechanical and Control gates. Any existing-save allowance, permanent Beacon acquisition, new stat growth endpoints or change to recurring rewards requires an owner decision. [Returning profiles and decisions](../production/C32_ECONOMY_PROPOSAL.md#legacy-allowance-comparison)

### C32-B Facility growth trial · 2026-11-24

- D-007 and D-008. Implement the requested reversible trial endpoints for all 13 Facilities using the original linear level formula. Each Facility scales HP and one existing raw output. The Logistics Post adds HP and continues the existing 10-to-15 Token curve. Relays retain full-precision seconds through the effective spec. Construction and deployment cooldown durations, costs, footprints, secondary effects and stacking use the original rules. Trial endpoints remain open for playtest tuning. [Exact endpoint and runtime matrix](../qa/C32_B_FACILITY_GROWTH.md#before-and-after)
- D-009 and D-018. Owned levels apply through Story and Chaos. C2-07's Firebreak and C1-01's Starter Post remain Lv.1 supplies. Permanent Firebreak recruitment and the separate C32 economy proposals remain pending. Mechanical shows the effective outputs and the existing purchase quotes from the saved profile. [Progression and device checks](../qa/C32_B_FACILITY_GROWTH.md#runtime-checks)

### C32-C Ranger growth trial · 2026-11-24

- D-007 and D-008. Apply the requested reversible Lv.100 Ranger trial endpoints, approximately +25% HP and +20% per scaled raw effect. Use the live Lv.1 resources, linear interpolation and one integer round per authored property. The GDD's attacks, healing and repair inform the audit. The new endpoint fields cover Emergency Treatment's heal, Specialist field damage and Strike Team's arrival escalation. Howl and Scan retain their existing status outputs, and the Barricade shove and Medic timing ideas remain outside this scope. Owner approval of final endpoints is pending. [Before and after](../qa/C32_C_RANGER_GROWTH.md#before-and-after)
- D-018. The existing paid level track applies in ordinary Story and Chaos. C1-01 uses its authored supplies. Records grants remain separate and apply after purchased growth. C32-B Facility growth and the original prices, gates and save schema stay in use. [Combat and persistence checks](../qa/C32_C_RANGER_GROWTH.md#live-combat-and-progression)

### C32-D economy and Firebreak activation · 2026-11-25

- D-005, D-006 and D-016. Activate the exact C32 Campaign schedule and Records first-perfect payouts for live playtesting. Keep the 9,999,999 wallet cap and the existing 30,000 Records first-correct credit. Keep the current Outreach and Chaos payout rules. The measured Outreach table and Chaos credit cap require separate approval. [Approved values](../production/C32_ECONOMY_PROPOSAL.md) · [Recurring comparisons](../qa/C32_D_ECONOMY_REWARDS.md#recurring-income-and-owner-decisions)
- D-009 and D-018. Award the permanent Firebreak after any successful C2-07 first clear or replay. C2-07 uses the single mission-provided Lv.1 offer after recruitment as well. C2-08 retains its stage-local Heat tuning. Earned one-time flags remain consumed across the update. A replay may earn its approved repeat payout and any new eligible perfect or recruit. Historical compensation requires separate approval. [Progression and cutover checks](../qa/C32_D_ECONOMY_REWARDS.md)

### C32-E recurring economy playtest · 2026-11-25

- D-011 and D-017. Cap positive eligible debuff score credit at the greater of 200 points or the configured enemy base score. Apply the same effective total to configuration, modifier previews, battle settlement and the receipt. Slot and buff deductions use their original values. Existing personal bests, trophy tiers and Facility ownership carry forward. [Chaos evidence](../qa/C32_E_RECURRING_ECONOMY.md#chaos-scoring)
- D-005, D-010 and D-016. The existing Outreach schedule, Garden rules, 9,999,999 Funds cap and approved Campaign and Records awards remain installed. Both Outreach alternatives and a revised Garden planning target are recommendations for separate owner approval. [Model and recommendations](../qa/C32_E_RECURRING_ECONOMY.md#outreach-and-the-60-day-budget)

### C33 production presentation · 2026-11-25

- D-011 and D-017. Chaos uses the shared W29 board registrations and the Headquarters trophy artwork. Projected score and trophy, actual receipts and the earned record use the existing C32-E calculations. Eligibility and wallet clipping remain based on the settled run. [Native gameplay and receipt evidence](../qa/C33_PRODUCTION_PRESENTATION.md)
- C1-02 and C1-03 now use the full W29 field catalogue on legal replay loadouts. First Contact keeps its original supply presentation. Outreach consumes the four approved grade expressions and Records uses the existing chapter and article assets. These bindings use the current save and battle state. [Presentation audit](../qa/C33_PRODUCTION_PRESENTATION.md#audit-and-implementation)

### C34 Android interaction and layout · 2026-11-25

- The anchor tile is selected by a validated drag. Direction-dependent Rangers require explicit left/right selection and Deploy. The existing placement transaction owns cost, cooldown, footprints and locked direction. Pending input clears on restart, combat interruption, focus loss or Android Back. The combat clock continues during the choice. [C34 issue register and test evidence](../qa/C34_ANDROID_STABILIZATION.md)
- Android browsing uses larger, scrollable touch surfaces and fixed high-priority actions. Short moves inside a scroll deadzone can still register taps. Existing W29 art, Campaign/Chaos rules and the local save schema stay in use. Physical handset crash acceptance requires a reproducible trace and a repeated drag test. [Android verification procedure](../../export/README.md#c34-android-deployment-and-performance-checks)

### C35 Chapter 1 and Headquarters onboarding · 2026-11-26

- Chapter 1 uses five operation-specific planning lessons and default-on in-battle coaching. The player may turn off live prompts per plan and reread the current lesson from Pause → Controls. Tutorial cues share the existing combat clock and impose no placement or progression gates. Headquarters uses a repeatable tutorial with room links and the usual purchase confirmations. These choices require no save migration.
- Chapter 1 positive inter-wave breaks change from 25 to 18 seconds in C1-01 through C1-03 and from 22 to 16 in C1-04 and C1-05. Opening preparation and each enemy's within-wave spawn interval keep their existing values. [Measured Campaign comparison](../qa/C35_PLAYER_ONBOARDING.md#pacing-and-actual-combat)

### Stable Android baseline and C36-A SFX preparation · 2026-11-26

- The owner makes preservation of the current stable Android build the primary constraint for all remaining milestones. Keep a known-good compatible APK available and verify candidates against it. Record handset evidence separately from host and payload checks. [Repository operating rules](../../AGENTS.md)
- C36-A specifies future one-shot SFX and preserves all 16 legacy cue IDs through direct replacement and procedural fallback. Batch A is interface, progression and activity feedback. Batch B is combat. The production manifest is outside the shipping preset. Asset production, instrumentation, and device approval belong to subsequent integration. [Brief and runtime hook audit](../production/audio/C36_SFX_PRODUCTION_BRIEF.md)

### C36-D accepted SFX integration · 2026-11-27

- Both revision 2 deliveries are accepted for the debug candidate. The 133 clips preserve their manifest identities and original mono PCM16 sources. Use PCM import for 121 clips and QOA for twelve longer boss/result clips. Keep the sixteen procedural fallback IDs and the existing background music. [Acceptance and storage evidence](../qa/C36_AUDIO_INTEGRATION.md)
- Eight Android SFX voices, two reserved for critical feedback, use per-group retrigger rules, gain and a bounded stream cache. Presentation consumes existing combat and committed-save events. C35 remains the rollback baseline pending physical speaker and update testing. [Candidate procedure](../../export/README.md#c36-d-sound-effects-candidate)

### C36 revision 3 SFX replacement · 2026-11-27

- Both revision 3 deliveries are accepted for the Android candidate at their existing cue identities and import settings. The 110 ms Continue/Skip click retains its supplied PCM and has a hash-specific 69 ms quiet-tail limit. The stable APKs remain available pending handset review. [Revision 3 acceptance evidence](../qa/C36_SFX_REVISION_3.md)

### C38 soundtrack and music mix · 2026-11-27

- Use the six supplied, loop-edited 32 kHz stereo OGGs at zero loop offset. Keep their bytes and dynamics. Store fixed playback gains in the soundtrack manifest to reach −18 LUFS-I ±0.5 and at most −1.5 dBTP per track at unity. Keep the 450 ms mode fade separate from each track's baked loop. [Mix evidence](../qa/C38_AUDIO_MIXING.md)
- Music and SFX use separate buses feeding Master. Use a 1.5-power Music slider, independent hard mutes, and a −1.5 dBFS Master safety limiter. Keep the existing SFX cue balance and priorities. The soundtrack candidate keeps the revision 3 APK available and retains its Android package and signer. Physical audio-focus and listening acceptance are open. [Integration and build evidence](../qa/C38_SOUNDTRACK_INTEGRATION.md)

### C37 unified brand · 2026-11-27

- Use the owner-supplied C37 GDD-inspired hornbill as the project and launcher icon. The mark uses cream `#F6EAD0` on the menu and startup, and olive `#354621` on the pale Headquarters reception wall. The two vectors share geometry. The Main Menu title layout and the HQ building composition retain their approved treatments. [Asset and native evidence](../qa/C37_UNIFIED_BRANDING.md)
- Use explicit Android classic, adaptive foreground, background and monochrome preset fields. The signed candidate retains the development identity and signer and keeps the signed C38 APK available. Phone launcher and themed appearance acceptance remain open. [Device procedure](../../export/README.md#c37-branding-candidate)

### Android deployment and Headquarters tips · 2026-11-28

- Start an upward card drag after 4 logical pixels and retain the 14-pixel dead zone for scrolling. A card tap also permits a tile tap. Both methods use the same placement validation and explicit melee confirmation. [Touch and save evidence](../qa/ANDROID_QUICK_DEPLOY_AND_HQ_TIPS.md)
- Use **Start here · HQ tips** as the first full-width action before Mechanical is built. The first tip names the Mechanical unlock and shows **Open Mechanical** above lesson navigation.

### Main Menu Exit and Developer endgame · 2026-11-29

- Expose **Exit Game** on the Main Menu and use normal shutdown. **Unlock endgame profile** applies once to the local Campaign profile through the normal save transaction. It grants access to every Story operation, maximum room and deployable levels, full ownership, and Records enhancements. Mission and quiz completions, Funds, and all Chaos trophy and score records continue to use their respective play and settlement rules. [Verification](../qa/EXIT_AND_DEVELOPER_ENDGAME.md)

### Specialist melee and direct skill targeting · 2026-11-30

- Woods Tracker, Saboteurist and Strike Team deploy without choosing a facing. Their ground basic attacks reach their footprint and every adjacent tile, including diagonals, with their existing target restrictions, damage and cadence. Patrolman, Guard Veteran and Barricade Ops keep their directional placement and forward coverage.
- Tapping a deployed unit arms its targeted skill. A clean tap on an eligible tile immediately casts it. The **Cancel** button dismisses targeting without spending the charge or kit. The normal skill validator checks the target at the time of the tap. [Verification](../qa/SPECIALIST_MELEE_AND_TARGETING.md)

### Combat balance · 2026-12-10

- Add 10 combat seconds to non-Specialist Ranger and Facility redeploy cooldowns. The free first Logistics Post still skips its cooldown. Melee deploys directly and hits every eligible enemy on the closest target tile in radial range.
- K9 Ranger blocks two. Guard Veteran's Stun prod lasts 0.5 s. Woods Tracker, Saboteurist and Strike Team gain basic damage. Tracker's net must catch at least three foes for the retreat refund. Saboteurist must reach radius four at six combat seconds.
- An active Outpost Mechanic grants +15% Facility output within repair range. Use the strongest Mechanic effect. Output includes damage, slow, healing, Token yield, cooldown reduction, detection, Heat control, discounts and zone strengths. Build times, pulse intervals and placement footprints retain their authored values.
- Scout Sniper alone mounts Sentry Tower for +1 attack range and 90% attack rate. Siege destruction defeats the mounted Scout.
- Trail Reconnaissance halves the maximum HP of the first ten arrivals after other enemy HP tuning, including reinforcements in arrival order. Safe Extraction Plan absorbs three ordinary escape or Heat losses, one shield per event. Fatal escape objectives still end the operation. Field Endurance raises Ranger HP by 25%. Emergency Requisition supplies 75 extra starting Tokens with the existing Post yield penalty.
