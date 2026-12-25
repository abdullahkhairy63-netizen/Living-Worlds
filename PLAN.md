# Living Worlds — Development Plan

Workflow: **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**

The owner has authorized continuous implementation within the approved product direction. Work remains staged for validation and safe delivery.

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
- [x] Persist simulation time and total world age.
- [x] Periodic autosave.
- [x] Touch-friendly terrain editing and save controls.
- [x] Deterministic procedural tree placement and persistent entity mutations.
- [x] Touch drag camera pan and pinch zoom.
- [x] Four-season cycle and seasonal tree colors.
- [x] Growth scaling for procedural and player-planted trees.
- [ ] Run the updated seasonal growth regression suite.
- [ ] Add player avatar and character controller.
- [ ] Add richer environment interactions and profile performance.

## Stage 4 — Multiplayer readiness

- [x] Stable world identifier and serializable state.
- [x] Entity identifiers and explicit entity mutations.
- [x] Revisioned command envelope and authority-ready revision checks.
- [x] Duplicate command protection and stale-revision rejection.
- [x] Local edits routed through the command processor.
- [x] Command protocol regression suite passed in CI.
- [ ] Add local multi-instance synchronization tests.
- [ ] Design transport and authentication separately; no paid hosting assumed.

## Stage 5 — Presentation and platform builds

- [x] Basic generated terrain material, lighting, and day/night presentation.
- [ ] Establish final stylized art direction and environment.
- [ ] Complete touch-first controls and accessibility.
- [ ] Create Android, Windows, and Linux export presets.
- [ ] Run platform-specific builds and device tests.
- [ ] Prepare release checklist and documentation.

## Delivery rules

- Do not claim a test passed unless its result is observed.
- Keep dependencies minimal and avoid paid services.
- Do not change credentials, signing keys, or legal licensing decisions automatically.
- Update `PROJECT_STATE.md` whenever progress or architecture changes.
