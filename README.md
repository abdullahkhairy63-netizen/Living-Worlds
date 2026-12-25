# Living Worlds

A stylized 3D sandbox prototype built with Godot 4 for Android, Windows, and Linux.

## Current prototype

- Deterministic 32×32 terrain generated from a saved world seed.
- Versioned world-state data with a stable world identifier.
- Persistent terrain edits stored locally in Godot's `user://` directory.
- Keyboard prototype controls: arrows select a terrain cell, + / - raise or lower it, and Ctrl+S saves.
- Headless Godot import and startup checks run through GitHub Actions.

## Core direction

- Stylized 3D presentation designed with mobile constraints in mind.
- Hybrid world model: procedural baseline plus separately persisted changes.
- Multiplayer-ready data boundaries and stable identifiers; online multiplayer is not yet implemented.
- No paid backend, hosted server, ads, or external runtime service.

## Repository layout

- `godot/` — Godot project, scenes, and scripts.
- `SPEC.md` — product and architecture requirements.
- `PLAN.md` — staged development roadmap.
- `PROJECT_STATE.md` — current progress, decisions, and validation status.
- `.github/workflows/` — automated Godot validation.

## Run locally

1. Install Godot 4.3 or a compatible Godot 4 release.
2. Open `godot/project.godot`.
3. Run the main scene.
4. Use arrow keys to select a terrain cell; use + / - to edit its height. Changes are saved locally.

## Workflow

We use **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**. The project owner has authorized continued implementation within the existing project direction. Paid infrastructure, credentials, signing keys, and legal licensing choices remain outside automatic changes.

## License

No reuse license has been selected yet. See `LICENSE`.
