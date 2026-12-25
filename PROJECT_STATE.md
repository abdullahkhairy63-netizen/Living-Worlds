# Project State

**Project:** Living Worlds  
**Engine:** Godot 4.3-compatible  
**Targets:** Android, Windows, Linux  
**Active stage:** Player controller prototype  
**Working branch:** `player-controller`  
**Base branch:** `main`

## Approved direction

- Stylized 3D art direction.
- Hybrid world model: deterministic procedural generation plus durable persistence of meaningful changes.
- Multiplayer-ready architecture with stable world identity, serializable state, and revisioned commands; online networking remains separate.
- Cross-platform structure for Android, Windows, and Linux, with mobile performance as a constraint.

## Authorization and boundaries

The project owner has authorized continued implementation without pausing for each stage review. Continue through planned repository work where permissions allow. Do not purchase services, add paid infrastructure, expose or rotate credentials, alter signing keys, or choose a legal license on the owner's behalf.

## Merged milestones

- [x] Foundation merged through PR #1.
- [x] Deterministic terrain, local persistence, day/night, editing controls, and CI merged through PR #2.
- [x] Procedural trees, persistent entity mutations, and touch camera controls merged through PR #3.
- [x] Revisioned world command protocol, conflict rejection, deduplication, and schema v4 merged through PR #4.
- [x] Four seasons, world age, tree growth, and periodic autosave merged through PR #5.
- [x] Godot 4.3 headless import, regression tests, and main-scene startup passed for the seasonal ecology code.

## Player controller in progress

- [x] Terrain-aware player capsule and movement.
- [x] Keyboard WASD movement.
- [x] On-screen directional pad for touch movement.
- [x] Follow camera with touch pan and zoom.
- [x] Persist player position in save schema v6.
- [ ] Run player movement and save/restore regression tests.
- [ ] Validate touch controls on a real Android device.

## Architecture decisions

1. Seeded generation reconstructs baseline terrain and entities.
2. Player mutations are stored separately and serialized.
3. Save files carry schema version, world identity, daily time, world age, player position, revision, and recent command IDs.
4. A future authority orders accepted commands; stale revisions are rejected rather than silently overwritten.
5. Runtime data stays in Godot `user://`.
6. No hosted service or paid infrastructure is assumed.

## Known limitations

- This remains a prototype, not a finished game.
- The player is a simple capsule with height sampling, not a full physics/collision controller.
- There is no terrain collision, jumping, inventory, or interaction animation yet.
- Trees are simple procedural primitives with scale-based growth.
- Seasons affect tree color; weather and climate are not implemented.
- Network transport, accounts, matchmaking, authentication, and online hosting are not implemented.
- Android, Windows, and Linux exports still need real toolchain/device validation.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation and world-core milestones merged.
- 2026-12-26: Added persistent procedural entities and mobile camera controls.
- 2026-12-26: Added revisioned command protocol.
- 2026-12-26: Added seasons, world age, tree growth, and autosave.
- 2026-12-26: Added terrain-aware player movement and saved position on `player-controller`.
