# Living Worlds — Development Plan

Workflow: **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**

The owner has authorized continuous implementation within the approved product direction. This plan remains staged so each subsystem can be validated before the next is layered on.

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
- [x] Version 1 save migration defaults.
- [x] Automated deterministic terrain and save/load regression suite passed in CI.

## Stage 3 — Simulation and interaction

- [x] World clock and bounded day/night cycle.
- [x] Persist simulation time with world state.
- [x] Basic touch-friendly terrain edit and save buttons.
- [x] Deterministic procedural tree placement with stable IDs.
- [x] Persist player-planted and player-removed trees.
- [x] Touch drag camera pan and pinch zoom.
- [ ] Run the updated entity lifecycle regression suite.
- [ ] Add simple growth, resource, or environmental interactions.
- [ ] Add player avatar and character controller.
- [ ] Profile generation and simulation cost.

## Stage 4 — Multiplayer readiness

- [x] Stable world identifier and serializable state foundation.
- [x] Entity identifiers and explicit entity mutations.
- [ ] Define authority and conflict-resolution rules.
- [ ] Add local multi-instance synchronization tests.
- [ ] Only implement online transport after protocol design and infrastructure review; no paid hosting assumed.

## Stage 5 — Presentation and platform builds

- [x] Basic generated terrain material, lighting, and day/night presentation.
- [ ] Establish final stylized art direction and environment.
- [ ] Add responsive UI and complete touch-first controls.
- [ ] Create Android, Windows, and Linux export presets.
- [ ] Run platform-specific builds and device tests.
- [ ] Prepare release checklist and documentation.

## Delivery rules

- Do not claim a test passed unless its result is observed.
- Keep dependencies minimal and avoid paid services.
- Do not change credentials, signing keys, or legal licensing decisions automatically.
- Update `PROJECT_STATE.md` whenever progress or architecture changes.
