# Living Worlds — Product Specification

## 1. Vision

Create a stylized 3D living-world sandbox in which environments are generated procedurally, evolve through simulation, and retain meaningful changes between sessions.

## 2. Platforms and engine

- Engine: Godot 4.3-compatible.
- Initial targets: Android, Windows, and Linux.
- Rendering, input, memory, and simulation must account for mobile hardware.

## 3. Core pillars

### 3.1 Stylized 3D

Use a coherent, readable stylized visual language. Prefer lightweight geometry and materials. Final art direction may be refined as the prototype matures.

### 3.2 Hybrid world generation

- A world seed determines the reproducible generated baseline.
- Generation is split into bounded systems.
- Generated baseline data is distinct from later world mutations.
- Generation must be deterministic for the same seed and generator version.

### 3.3 Persistent simulation

- Save world identity, seed, schema version, and meaningful mutations.
- Loading reconstructs the baseline and reapplies saved changes.
- Save data is versioned for future migration.
- Runtime persistence uses Godot's `user://` storage.

### 3.4 Multiplayer-ready architecture

- Worlds and important entities use stable identifiers.
- State changes are explicit and serializable.
- Simulation rules are separate from presentation and local input.
- Authority and conflict resolution must be designed before network transport.
- No paid server or external backend is assumed.

## 4. Current prototype acceptance

- Godot recognizes the project and imports scripts.
- The main scene generates a seeded 32×32 terrain.
- Repeated generation with the same seed and state yields the same terrain.
- Height edits are stored separately from the generated baseline.
- Save/load restores the same seed, world ID, and edits.
- Headless CI runs import and main-scene startup.

## 5. Non-goals until their stages

- No production-scale world streaming or infinite-world claim.
- No online accounts, matchmaking, chat, or hosted servers.
- No monetization, ads, paid infrastructure, or external runtime backend.
- No claim of Android/Windows/Linux export support before actual builds and device tests.
- No license choice on behalf of the project owner.

## 6. Quality requirements

- Keep systems modular, typed where practical, and documented.
- Avoid unnecessary dependencies.
- Prefer deterministic and testable simulation logic.
- Keep memory, frame time, and storage growth in view.
- Preserve decisions and validation status in `PROJECT_STATE.md`.
