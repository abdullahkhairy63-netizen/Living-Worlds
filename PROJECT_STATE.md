# Project State

**Project:** Living Worlds  
**Engine:** Godot 4.3-compatible  
**Targets:** Android, Windows, Linux  
**Active stage:** Ecosystem prototype  
**Working branch:** `ecosystem`  
**Base branch:** `main`

## Approved direction

- Stylized 3D art direction.
- Hybrid world model: deterministic procedural generation plus durable persistence of meaningful changes.
- Multiplayer-ready architecture with stable world identity and serializable state; online networking is a later implementation task.
- Cross-platform structure for Android, Windows, and Linux, with mobile performance as a constraint.

## Authorization and boundaries

The project owner has authorized continued implementation without pausing for each stage review. Continue through the planned project work where repository/tool permissions allow. Do not purchase services, add paid infrastructure, expose or rotate credentials, alter signing keys, or choose a legal license on the owner's behalf.

## Completed foundation and world core

- [x] Repository documentation, Godot project, and ignore rules.
- [x] Foundation merged into `main` through PR #1.
- [x] Deterministic 32×32 terrain generator driven by a world seed.
- [x] Stable world identifier and schema-versioned serializable state.
- [x] Local save/load using Godot `user://` with backup-assisted replacement.
- [x] Schema v1/v2 data defaults and schema v3 entity fields.
- [x] Terrain height edits stored separately from generated baseline.
- [x] Day/night time simulation persisted with the world.
- [x] Keyboard and on-screen terrain edit/save controls.
- [x] Godot 4.3 headless import, world-core regression suite, and main-scene startup passed in CI on the previous world-core revision.

## Ecosystem prototype in progress

- [x] Deterministic procedural tree placement from the world seed.
- [x] Stable tree identifiers within each world.
- [x] Persist removal of generated trees.
- [x] Persist player-planted trees.
- [x] Align tree placement to generated and edited terrain height.
- [x] Touch drag camera pan and pinch zoom, with mouse-wheel zoom on desktop.
- [ ] Add entity lifecycle tests and run the updated CI suite.
- [ ] Add more environment interactions and simple ecology rules.

## Architecture decisions

1. The seed deterministically reconstructs baseline terrain and baseline entities.
2. Player changes are stored separately as keyed terrain deltas and entity mutations.
3. Save files carry a schema version, stable world identifier, and simulation time.
4. Runtime data is written to `user://`, never to the exported read-only project.
5. Multiplayer readiness means stable IDs and serializable state; no hosted service is assumed.
6. Keep generation bounded and lightweight for mobile.

## Known limitations

- This is a prototype, not a finished sandbox game.
- There is no player avatar or full character controller yet.
- Tree visuals are simple procedural primitives; no animation, growth, or ecological simulation yet.
- Day/night changes directional light and clock only; it is not full weather or climate.
- Multiplayer networking and online hosting are not implemented.
- Android, Windows, and Linux exports still need real toolchain/device validation.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation initialized and merged to `main`.
- 2026-12-26: Added deterministic terrain, local persistence, day/night, touch edit controls, save recovery, and regression tests.
- 2026-12-26: Added deterministic trees, persistent entity mutations, and touch camera navigation on `ecosystem`.
