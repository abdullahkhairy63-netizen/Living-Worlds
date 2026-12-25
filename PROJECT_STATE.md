# Project State

**Project:** Living Worlds  
**Engine:** Godot 4.3-compatible  
**Targets:** Android, Windows, Linux  
**Active stage:** Automated platform builds  
**Working branch:** `platform-builds`  
**Base branch:** `main`

## Approved direction

- Stylized 3D art direction.
- Hybrid world model: deterministic procedural generation plus durable persistence of meaningful changes.
- Multiplayer-ready architecture with stable world identity, serializable state, and revisioned commands; online networking remains separate.
- Cross-platform structure for Android, Windows, and Linux, with mobile performance as a constraint.

## Merged milestones

- [x] Foundation merged through PR #1.
- [x] Deterministic terrain, local persistence, day/night, editing controls, and CI merged through PR #2.
- [x] Procedural trees, persistent entity mutations, and touch camera controls merged through PR #3.
- [x] Revisioned world command protocol, conflict rejection, deduplication, and schema v4 merged through PR #4.
- [x] Four seasons, world age, tree growth, and autosave merged through PR #5.
- [x] Terrain-aware player movement, touch directional pad, and saved player position merged through PR #6.
- [x] Tree harvesting and persistent wood inventory merged through PR #7.
- [x] Wooden fence construction and resource costs merged through PR #8.
- [x] Windows, Linux, and unsigned Android export presets merged through PR #9.

## Automated platform builds in progress

- [x] Windows Desktop export preset.
- [x] Linux/X11 export preset.
- [x] Android arm64 unsigned APK preset.
- [x] CI workflow configured to export all three platforms after validation.
- [ ] Confirm the first successful Windows/Linux/Android export artifacts.
- [ ] Sign Android builds using owner-provided credentials only.
- [ ] Install and test on real Android hardware.
- [ ] Validate Windows and Linux runtime builds.

## Architecture decisions

1. Seeded generation reconstructs baseline terrain and entities.
2. Player mutations, structures, and inventory are stored separately and serialized.
3. Save files carry schema version, world identity, daily time, world age, player position, inventory, revision, and recent command IDs.
4. A future authority orders accepted commands; stale revisions are rejected rather than silently overwritten.
5. Runtime data stays in Godot `user://`.
6. No hosted service or paid infrastructure is assumed.

## Known limitations

- This remains a playable prototype, not a finished game.
- The player is a simple capsule with height sampling, not a full physics/collision controller.
- Fences are visual prototype objects without collision or snapping.
- Wood is the only resource and fences are the only buildable structure.
- Trees are simple procedural primitives with scale-based growth.
- Seasons affect tree color; weather and climate are not implemented.
- Network transport, accounts, matchmaking, authentication, and online hosting are not implemented.
- Android output is unsigned; no signing credentials were created or modified.
- Platform export artifacts and device validation remain outstanding until the workflow succeeds.
- The license placeholder remains until the owner chooses a license.

## Change log

- 2026-12-26: Foundation and world-core milestones merged.
- 2026-12-26: Added persistent procedural entities and mobile camera controls.
- 2026-12-26: Added revisioned command protocol.
- 2026-12-26: Added seasons, world age, tree growth, and autosave.
- 2026-12-26: Added terrain-aware player movement and saved position.
- 2026-12-26: Added wood inventory, harvesting, and fence construction.
- 2026-12-26: Added Windows, Linux, and unsigned Android export presets.
- 2026-12-26: Added automated cross-platform export job on `platform-builds`.
