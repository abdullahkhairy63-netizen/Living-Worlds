# Living Worlds — Development Plan

Workflow: **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**

The owner has authorized continuous implementation within the approved product direction. This plan remains staged so each subsystem can be validated before the next is layered on.

## Stage 1 — Foundation

- [x] Repository documentation and scope.
- [x] Godot 4 project configuration and entry scene.
- [x] Git ignore rules.
- [x] Merged to `main` via PR #1.
- [ ] Select a project license.
- [ ] Confirm a successful Godot editor/runtime validation.

## Stage 2 — World data and generation

- [x] Stable world identity and seed model.
- [x] Versioned serializable world-state schema.
- [x] Deterministic terrain generation interface.
- [x] Separate generated baseline from persisted terrain mutations.
- [x] Local save/load boundary using `user://`.
- [ ] Add automated tests for deterministic output and save/load round trips.
- [ ] Add safe schema migration and backup recovery.

## Stage 3 — Simulation and interaction

- [ ] Add a bounded simulation tick and time model.
- [ ] Add entity identity and lifecycle boundaries.
- [ ] Add a small set of environment interactions.
- [ ] Add mobile touch controls and camera navigation.
- [ ] Profile generation and simulation cost.

## Stage 4 — Multiplayer readiness

- [x] Stable world identifier and serializable state foundation.
- [ ] Define authority and conflict-resolution rules.
- [ ] Add local multi-instance synchronization tests.
- [ ] Only implement online transport after protocol design and explicit infrastructure review; no paid hosting assumed.

## Stage 5 — Presentation and platform builds

- [ ] Establish consistent stylized materials, lighting, and environment.
- [ ] Add responsive UI and touch-first controls.
- [ ] Create Android, Windows, and Linux export presets.
- [ ] Run platform-specific builds and device tests.
- [ ] Prepare release checklist and documentation.

## Delivery rules

- Do not claim a test passed unless its result is observed.
- Keep dependencies minimal and avoid paid services.
- Do not change credentials, signing keys, or legal licensing decisions automatically.
- Update `PROJECT_STATE.md` whenever progress or architecture changes.
