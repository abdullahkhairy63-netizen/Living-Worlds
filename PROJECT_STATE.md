# Project State

**Project:** Living Worlds  
**Engine:** Godot 4.3-compatible  
**Targets:** Android, Windows, Linux  
**Active stage:** Seasonal ecology prototype  
**Working branch:** `ecology`  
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
- [x] Revisioned world command protocol, conflict rejection, deduplication, and schema v4 merged through PR #4.
- [x] Godot 4.3 headless import, regression tests, and main-scene startup passed for world core, ecosystem, and command protocol.

## Seasonal ecology in progress

- [x] Persist world age separately from the daily clock (schema v5).
- [x] Four-season cycle with seasonal tree colors.
- [x] Baseline trees scale with world age.
- [x] Player-planted trees record planting age and grow over time.
- [x] Autosave world age and simulation state periodically.
- [ ] Run the updated seasonal growth regression suite and full CI.
- [ ] Add additional environment interactions and resource loops.

## Architecture decisions

1. Seeded generation reconstructs baseline terrain and entities.
2. Player mutations are stored separately and serialized.
3. Save files carry schema version, world identity, daily time, world age, revision, and recent command IDs.
4. A future authority orders accepted commands; stale revisions are rejected rather than silently overwritten.
5. Runtime data stays in Godot `user://`.
6. No hosted service or paid infrastructure is assumed.

## Known limitations

- This is a prototype, not a finished sandbox game.
- There is no player avatar or full character controller yet.
- Trees are simple procedural primitives; growth is scale-based, not a full biological simulation.
- Seasons currently affect tree color; weather, snow accumulation, and climate are not implemented.
- Network transport, accounts, matchmaking, authentication, and online hosting are not implemented.
- Android, Windows, and Linux exports still need real toolchain/device validation.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation and world-core milestones merged.
- 2026-12-26: Added persistent procedural entities and mobile camera controls.
- 2026-12-26: Added revisioned command protocol.
- 2026-12-26: Added persistent world age, seasons, tree growth, and autosave on `ecology`.
