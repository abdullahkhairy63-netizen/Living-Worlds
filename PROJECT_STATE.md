# Project State

**Project:** Living Worlds  
**Engine:** Godot 4  
**Targets:** Android, Windows, Linux  
**Active stage:** Foundation  
**Working branch:** `foundation`

## Approved direction

- Stylized 3D art direction.
- Hybrid world model: procedural generation plus durable persistence of meaningful changes.
- Multiplayer-ready architecture from the foundation stage; no multiplayer gameplay implementation yet.
- Cross-platform project structure for Android, Windows, and Linux.

## Stage boundary

The previous approval authorizes **Foundation only**. Do not begin feature implementation, multiplayer networking, content systems, or later production stages until the user explicitly approves the next stage.

## Foundation deliverables

- [x] Repository README.
- [x] Project specification.
- [x] Development plan.
- [x] Godot starter project and main scene.
- [x] Repository ignore rules.
- [ ] Select and approve an open-source license.
- [ ] Open and run the project in Godot; editor/runtime validation remains pending.

## Architecture decisions

1. Procedural generation must be deterministic from a world seed.
2. Generated baseline data and player-created changes must be separable.
3. Persistent data belongs in Godot's `user://` storage, not in the read-only exported `res://` project.
4. Multiplayer readiness means stable world identifiers and clear simulation boundaries, not a premature networking implementation.
5. Platform-specific rendering and input must be validated before promising feature parity.

## Verification

No Godot executable/editor run has been performed in this environment. The starter project is authored but still needs an actual Godot import and run test.

## Change log

- 2026-12-26: Initialized repository documentation and starter Godot project on `foundation`.
