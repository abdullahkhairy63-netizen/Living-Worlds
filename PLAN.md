# Living Worlds — Development Plan

Workflow: **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**

The owner has authorized continued implementation within the approved product direction. Work remains staged for validation and safe delivery.

## Stage 1 — Foundation

- [x] Repository documentation and scope.
- [x] Godot 4 project configuration and entry scene.
- [x] Git ignore rules.
- [x] Merged to `main` via PR #1.
- [ ] Select a project license.
- [x] Headless project import and main-scene startup passed in CI.

## Stage 2 — World data and generation

- [x] Stable world identity and seed model.
- [x] Versioned serializable world-state schema.
- [x] Deterministic terrain generation.
- [x] Separate generated baseline from persisted terrain mutations.
- [x] Local save/load using `user://` with backup-assisted replacement.
- [x] Save migrations through schema v7.
- [x] Automated deterministic terrain and save/load regression suite passed in CI.

## Stage 3 — Simulation and interaction

- [x] World clock, day/night cycle, and four seasons.
- [x] Persist simulation time and total world age.
- [x] Periodic autosave.
- [x] Deterministic procedural trees and persistent entity mutations.
- [x] Seasonal tree colors and scale-based growth.
- [x] Touch-friendly terrain/entity editing and camera controls.
- [x] Terrain-aware player capsule with WASD and on-screen directional controls.
- [x] Persist player position and wood inventory.
- [x] Harvest nearby trees and build wooden fences.
- [ ] Add full physics/collision, jumping, and player interaction.
- [ ] Add more structures, resources, and interactions.
- [ ] Profile generation and simulation cost.

## Stage 4 — Multiplayer readiness

- [x] Stable world identity and serializable state.
- [x] Entity identifiers and explicit entity mutations.
- [x] Revisioned command envelope and authority-ready revision checks.
- [x] Duplicate command protection and stale-revision rejection.
- [x] Local edits, harvesting, and construction routed through the command processor.
- [x] Command protocol regression suite passed in CI.
- [ ] Add local multi-instance synchronization tests.
- [ ] Design transport and authentication separately; no paid hosting assumed.

## Stage 5 — Presentation and platform builds

- [x] Basic generated terrain, lighting, seasons, player, and fence representation.
- [x] Windows Desktop and Linux/X11 export presets.
- [x] Android arm64 unsigned export preset.
- [x] Automated Windows, Linux, and Android export job configured.
- [ ] Confirm all three exported artifacts are produced successfully.
- [ ] Sign Android build with owner-provided signing credentials.
- [ ] Install and test on Android, Windows, and Linux.
- [ ] Establish final stylized art direction and prepare release checklist.

## Delivery rules

- Do not claim a test passed unless its result is observed.
- Keep dependencies minimal and avoid paid services.
- Do not change credentials, signing keys, or legal licensing decisions automatically.
- Update `PROJECT_STATE.md` whenever progress or architecture changes.
