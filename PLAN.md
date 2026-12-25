# Living Worlds — Development Plan

Workflow: **SPEC → PLAN → BUILD → TEST → REVIEW → SHIP**

## Stage 1 — Foundation (currently authorized)

- [x] Establish repository documentation.
- [x] Record approved product scope and exclusions.
- [x] Add Godot 4 project configuration.
- [x] Add a minimal 3D entry scene and script.
- [x] Add Git ignore rules.
- [ ] Validate import and startup in the Godot editor.
- [ ] Review Foundation with the user.

**Exit gate:** user reviews Foundation and explicitly approves the next stage.

## Stage 2 — World data architecture (not authorized yet)

Proposed work after approval:
- World identity and seed model.
- Versioned world-state schema.
- Deterministic generation interfaces.
- Save/load boundary and migration strategy.
- Tests for reproducibility and persistence.

## Stage 3 — World simulation (not authorized yet)

Proposed work after approval:
- Modular simulation tick.
- Entity/component boundaries.
- Environmental systems and interactions.
- Performance profiling on target hardware.

## Stage 4 — Multiplayer implementation (not authorized yet)

Proposed work after approval:
- Network authority model.
- Replication-ready state changes.
- Session lifecycle and synchronization tests.
- No paid hosting assumption; infrastructure decisions require separate approval.

## Stage 5 — Presentation and platform builds (not authorized yet)

Proposed work after approval:
- Stylized assets, lighting, and UI.
- Mobile controls and performance pass.
- Windows/Linux/Android export profiles.
- Device testing and release checklist.

## Rules

- Do not silently skip stage gates.
- Do not add paid services or infrastructure without permission.
- Do not claim a test passed unless it was actually run.
- Update `PROJECT_STATE.md` when a decision or stage changes.
