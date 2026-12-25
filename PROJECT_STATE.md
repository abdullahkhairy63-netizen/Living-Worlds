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

The project owner has now authorized continued implementation without pausing for each stage review. Continue through the planned project work where repository/tool permissions allow. Do not purchase services, add paid infrastructure, expose or rotate credentials, alter signing keys, or choose a legal license on the owner's behalf.

## Completed foundation

- [x] Repository README, specification, plan, and project state.
- [x] Godot project configuration and main scene.
- [x] Repository ignore rules.
- [x] Foundation merged into `main` through PR #1.

## World core prototype

- [x] Deterministic terrain generator driven by a world seed.
- [x] Stable world identifier and versioned serializable world state.
- [x] Local save/load using Godot `user://` storage.
- [x] Terrain height edits kept separate from generated baseline.
- [x] Keyboard prototype controls and basic HUD.
- [x] GitHub Actions headless import/startup workflow added.
- [ ] Confirm CI result on GitHub Actions.
- [ ] Verify runtime behavior in the Godot editor.
- [ ] Validate Android, Windows, and Linux exports on real toolchains/devices.

## Architecture decisions

1. The seed deterministically reconstructs the baseline terrain.
2. Player changes are stored separately as keyed height deltas.
3. Save files carry a schema version and stable world identifier.
4. Runtime data is written to `user://`, never to the exported read-only project.
5. Multiplayer readiness means stable IDs and serializable state; no hosted service is assumed.
6. Keep generation bounded and lightweight for mobile.

## Known limitations

- The current prototype is a single generated terrain surface, not a finished game.
- Editing is keyboard-based; touch controls and a full player/camera controller are not implemented yet.
- Save format currently supports schema version 1; migration tooling is not implemented.
- Godot runtime validation has not yet been observed in this environment. CI must pass before calling the build verified.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation initialized and merged to `main`.
- 2026-12-26: Started `world-core`; added deterministic terrain, local persistence, prototype editing controls, and CI workflow.
