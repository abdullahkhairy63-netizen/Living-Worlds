# Living Worlds

**Living Worlds** is a stylized 3D sandbox focused on persistent, evolving worlds.

The project is built with **Godot 4** and targets **Android, Windows, and Linux**.

## Core direction

- **Stylized 3D** presentation.
- **Hybrid world simulation:** procedural generation creates the initial world; saved state preserves meaningful player and simulation changes.
- **Multiplayer-ready foundation:** world identity, ownership boundaries, and simulation systems are designed so networking can be added without replacing the core architecture.
- **Persistence-first:** generated content is reproducible from a world seed, while player-made changes are stored separately.

## Repository layout

- `docs/` — project specification and development plan.
- `godot/` — Godot project and its starter scene.
- `PROJECT_STATE.md` — current scope, progress, and decisions.

## Getting started

1. Install Godot 4 (Forward+ or Mobile renderer as appropriate for your device).
2. Open `godot/project.godot` in the Godot editor.
3. Run the main scene.

## Project workflow

We use **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**. Work is delivered in bounded stages and reviewed before moving forward.

## Current stage

Foundation only. See [PROJECT_STATE.md](PROJECT_STATE.md), [SPEC.md](docs/SPEC.md), and [PLAN.md](docs/PLAN.md).

## License

The project license is documented in [LICENSE](LICENSE).
