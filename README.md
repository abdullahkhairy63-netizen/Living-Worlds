# Living Worlds

A stylized 3D sandbox prototype built with Godot 4 for Android, Windows, and Linux.

## Current prototype

- Deterministic 32×32 terrain generated from a world seed.
- Procedural trees with stable per-world IDs.
- Plant and remove trees; changes persist between sessions.
- Trees grow over world time and change color with the seasons.
- Four-season cycle and day/night lighting with a visible clock.
- Versioned local world saves with backup-assisted replacement and periodic autosave.
- On-screen terrain/entity editing and save controls.
- Touch drag to pan the camera and pinch to zoom; mouse wheel zoom on desktop.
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
4. Use on-screen buttons to edit terrain and trees. Drag to pan the view and pinch to zoom. The world autosaves periodically.

## Workflow

We use **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**. The project owner has authorized continued implementation within the existing project direction. Paid infrastructure, credentials, signing keys, and legal licensing choices remain outside automatic changes.

## License

No reuse license has been selected yet. See `LICENSE`.
