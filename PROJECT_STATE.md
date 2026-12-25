# Project State

**Project:** Living Worlds  
**Engine:** Godot 4.3-compatible  
**Targets:** Android, Windows, Linux  
**Active stage:** Revisioned command protocol  
**Working branch:** `command-protocol`  
**Base branch:** `main`

## Approved direction

- Stylized 3D art direction.
- Hybrid world model: deterministic procedural generation plus durable persistence of meaningful changes.
- Multiplayer-ready architecture with stable world identity, serializable state, and revisioned commands; online networking remains separate.
- Cross-platform structure for Android, Windows, and Linux, with mobile performance as a constraint.

## Authorization and boundaries

The project owner has authorized continued implementation without pausing for each stage review. Continue through planned repository work where permissions allow. Do not purchase services, add paid infrastructure, expose or rotate credentials, alter signing keys, or choose a legal license on the owner's behalf.

## Merged milestones

- [x] Foundation merged into `main` through PR #1.
- [x] Deterministic terrain, local persistence, day/night, editing controls, and CI merged through PR #2.
- [x] Procedural trees, persistent entity mutations, and touch camera controls merged through PR #3.
- [x] Godot 4.3 headless import, regression tests, and main-scene startup passed for the world-core and ecosystem code before the command-protocol stage.

## Command protocol in progress

- [x] Serializable command envelope with world, actor, sequence, base revision, kind, and payload.
- [x] Server-authority-ready revision check: reject stale base revisions.
- [x] Idempotent command handling and duplicate protection.
- [x] Command operations for terrain edits and entity planting/removal.
- [x] Persist world revision and recent applied command IDs in schema v4.
- [x] Route local editor actions through the same command processor.
- [ ] Run command protocol regression tests and full CI.
- [ ] Add local multi-instance synchronization tests.

## Architecture decisions

1. Seeded generation reconstructs baseline terrain and entities.
2. Player mutations are stored separately and serialized.
3. Save files carry schema version, world identity, simulation time, world revision, and recent command IDs.
4. A single future authority orders accepted commands; stale revisions are rejected rather than silently overwritten.
5. Runtime data stays in Godot `user://`.
6. No hosted service or paid infrastructure is assumed.

## Known limitations

- This is a prototype, not a finished sandbox game.
- There is no player avatar or full character controller yet.
- Trees are simple procedural primitives without growth or ecological simulation.
- Day/night changes directional light and clock only.
- Network transport, accounts, matchmaking, authentication, and online hosting are not implemented.
- Android, Windows, and Linux exports still need real toolchain/device validation.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation and world-core milestones merged.
- 2026-12-26: Added persistent procedural entities and mobile camera controls.
- 2026-12-26: Added revisioned command protocol and state schema v4 on `command-protocol`.
