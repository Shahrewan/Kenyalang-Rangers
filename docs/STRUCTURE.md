# Repository structure and placement guide

This guide covers runtime files, editable sources and supporting records.

| Path | Purpose |
|---|---|
| `docs/reference/` | GDD, storyboards, supporting source references (only publish redacted/approved versions) |
| `docs/canon/` | Approved gameplay rules, data contracts, decision log and art/UX specification |
| `docs/production/` | Work plan, source inventory, handoffs and **live Campaign data** in `w13/` |
| `docs/qa/` | Test matrices, Android device results and links to archived captures |
| `data/rangers/`, `facilities/`, `enemies/`, `bosses/` | Data-driven gameplay registries and definitions |
| `data/stages/`, `modifiers/`, `buffs/`, `dialogue/` | Stage/wave configuration and authored content |
| `data/education/`, `garden/`, `economy/` | Educational, planting and currency/economy data |
| `scenes/` | Reusable Godot scenes divided by screen and combat domain |
| `scripts/autoload/` | Shared singleton scripts registered in Godot |
| `scripts/battle/`, `data/`, `game_modes/`, `ui/`, `persistence/` | Domain logic, validation, UX and versioned saves |
| `assets/source-art/` | Editable original art files |
| `assets/imported/` | Validated game-ready parts, spritesheets and exports, **not** Godot `.godot/imported/` cache |
| `assets/audio/` | Runtime music and sound effects |
| `assets/placeholders/` | Clearly labeled temporary media |
| `tests/` | Automated and reproducible manual test fixtures |
| `export/` | Android export configuration and instructions; not generated APK/AAB binaries |

## Compatibility and migration
- Keep `docs/production/w13/campaign.json` and `stages/*.json` in place. Both the game and the Android export preset read these files.
- [The pre-cleanup tree](https://github.com/Shahrewan/Kenyalang-Rangers/tree/b6980b0d3cec2c4b3df5e384696cee98fb7e9087) preserves the original QA captures, simulation logs, art previews and upload JPEGs listed in the historical W21 and W29 audits.
- Folder placeholders (`.gitkeep`) can be removed when real files are added.
- Keep `project.godot`, `AGENTS.md`, and the production documents at their current paths. Do not move scenes/resources once referenced by UID/path without Godot verification.
- `.godot/` is a generated cache and must remain untracked.
