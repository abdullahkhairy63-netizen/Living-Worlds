# Living Worlds

A stylized 3D sandbox prototype built with Godot 4 for Android, Windows, and Linux.

## Current prototype

- Deterministic 32×32 terrain generated from a world seed.
- Procedural trees with stable per-world IDs; plant and remove them persistently.
- Harvest trees near the player to collect wood in a saved inventory.
- Trees grow over world time and change color with the four seasons.
- Day/night lighting, visible world clock, and periodic autosave.
- Terrain-aware player capsule with WASD and on-screen directional movement.
- Player position and inventory are saved and restored between sessions.
- Touch drag camera pan and pinch zoom; mouse wheel zoom on desktop.
- Revisioned world commands with duplicate protection and stale-revision rejection.
- Headless import, regression, and startup checks through GitHub Actions.

## Core direction

- Stylized 3D presentation designed with mobile constraints in mind.
- Hybrid world model: procedural baseline plus separately persisted player changes.
- Multiplayer-ready state and command boundaries; online multiplayer is not yet implemented.
- No paid backend, hosted server, ads, or external runtime service.

## Repository layout

- `godot/` — Godot project, scenes, scripts, and regression tests.
- `SPEC.md` — product and architecture requirements.
- `PLAN.md` — staged development roadmap.
- `PROJECT_STATE.md` — current progress, decisions, and validation status.
- `MULTIPLAYER_PROTOCOL.md` — local command and future authority rules.
- `.github/workflows/` — automated Godot validation.

## Run locally

1. Install Godot 4.3 or a compatible Godot 4 release.
2. Open `godot/project.godot`.
3. Run the main scene.
4. Move with WASD or the on-screen pad. Harvest a nearby tree to collect wood. Use edit buttons to change terrain and trees; the world autosaves periodically.

## Workflow

We use **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**. The project owner has authorized continued implementation within the existing project direction. Paid infrastructure, credentials, signing keys, and legal licensing choices remain outside automatic changes.

## License

No reuse license has been selected yet. See `LICENSE`.
