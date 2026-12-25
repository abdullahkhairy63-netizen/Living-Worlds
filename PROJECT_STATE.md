# Project State

**Project:** Living Worlds  
**Engine:** Godot 4.3-compatible  
**Targets:** Android, Windows, Linux  
**Active stage:** World core prototype  
**Working branch:** `world-core`  
**Base branch:** `main`

## Approved direction

- Stylized 3D art direction.
- Hybrid world model: deterministic procedural generation plus durable persistence of meaningful changes.
- Multiplayer-ready architecture with stable world identity and serializable state; online networking is a later implementation task.
- Cross-platform structure for Android, Windows, and Linux, with mobile performance as a constraint.

## Authorization and boundaries

The project owner has authorized continued implementation without pausing for each stage review. Continue through the planned project work where repository/tool permissions allow. Do not purchase services, add paid infrastructure, expose or rotate credentials, alter signing keys, or choose a legal license on the owner's behalf.

## Completed foundation

- [x] Repository README, specification, plan, and project state.
- [x] Godot project configuration and main scene.
- [x] Repository ignore rules.
- [x] Foundation merged into `main` through PR #1.

## World core prototype

- [x] Deterministic 32×32 terrain generator driven by a world seed.
- [x] Stable world identifier and schema-versioned serializable state.
- [x] Local save/load using Godot `user://` storage.
- [x] Terrain height edits stored separately from generated baseline.
- [x] Backup-assisted save replacement and schema v1-to-v2 default migration.
- [x] Day/night time simulation persisted with the world.
- [x] Keyboard and on-screen raise/lower/save controls.
- [x] GitHub Actions workflow for headless import, regression tests, and startup.
- [ ] Confirm latest regression-test workflow result.
- [ ] Verify visuals and runtime behavior in the Godot editor.
- [ ] Validate Android, Windows, and Linux exports on real toolchains/devices.

## Architecture decisions

1. The seed deterministically reconstructs the baseline terrain.
2. Player changes are stored separately as keyed height deltas.
3. Save files carry a schema version, stable world identifier, and simulation time.
4. Runtime data is written to `user://`, never to the exported read-only project.
5. Multiplayer readiness means stable IDs and serializable state; no hosted service is assumed.
6. Keep generation bounded and lightweight for mobile.

## Known limitations

- This is a prototype, not a finished sandbox game.
- There is no player avatar, touch camera navigation, entity ecosystem, or full gameplay loop yet.
- Day/night currently changes directional light and clock only; it is not a full weather or climate simulation.
- Multiplayer networking and online hosting are not implemented.
- CI has previously passed project import and main-scene startup on an earlier world-core commit; the latest regression suite is still running.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation initialized and merged to `main`.
- 2026-12-26: Added deterministic terrain, local persistence, day/night cycle, touch edit controls, save recovery, regression tests, and CI workflow on `world-core`.
