# Living Worlds

A stylized 3D sandbox prototype built with Godot 4 for Android, Windows, and Linux.

## Current prototype

- Deterministic 32×32 terrain generated from a world seed.
- Stable world identity and versioned world-state storage.
- Terrain edits saved locally in Godot's `user://` directory, with backup-assisted replacement.
- Day/night cycle with a visible clock and changing sunlight.
- On-screen Raise, Lower, and Save buttons, plus keyboard editing controls.
- Headless import, regression, and startup checks through GitHub Actions.

## Core direction

- Stylized 3D presentation designed with mobile constraints in mind.
- Hybrid world model: procedural baseline plus separately persisted changes.
- Multiplayer-ready data boundaries and stable identifiers; online multiplayer is not yet implemented.
- No paid backend, hosted server, ads, or external runtime service.

## Repository layout

- `godot/` — Godot project, scenes, scripts, and regression tests.
- `SPEC.md` — product and architecture requirements.
- `PLAN.md` — staged development roadmap.
- `PROJECT_STATE.md` — current progress, decisions, and validation status.
- `.github/workflows/` — automated Godot validation.

## Run locally

1. Install Godot 4.3 or a compatible Godot 4 release.
2. Open `godot/project.godot`.
3. Run the main scene.
4. Use the on-screen buttons or arrow keys and + / - to edit terrain. Changes are saved locally.

## Workflow

We use **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**. The project owner has authorized continued implementation within the existing project direction. Paid infrastructure, credentials, signing keys, and legal licensing choices remain outside automatic changes.

## License

No reuse license has been selected yet. See `LICENSE`.
