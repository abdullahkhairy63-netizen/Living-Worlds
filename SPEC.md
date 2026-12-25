# Living Worlds — Product Specification

## 1. Vision

Create a stylized 3D sandbox in which environments are generated procedurally, evolve through simulation, and retain meaningful changes between sessions.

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

- Save world identity, seed, schema version, daily time, world age, player position, inventory, and meaningful mutations.
- Loading reconstructs the baseline and reapplies saved changes.
- Save data is versioned for future migration.
- Runtime persistence uses Godot's `user://` storage.
- The prototype includes day/night and four seasons; world age is distinct from the repeating daily clock.

### 3.4 Player interaction and resources

- A terrain-aware player representation moves across the bounded world.
- Keyboard and touch directional controls use the same movement logic.
- Camera pan and zoom are supported on touch and desktop.
- Player position and inventory are persisted with the world.
- Nearby trees can be harvested into wood through revisioned world commands.
- Two wood units can be spent to construct a persistent fence on an empty tile.

### 3.5 Multiplayer-ready architecture

- Worlds and important entities use stable identifiers.
- State changes are explicit, serializable commands.
- Commands include a world ID, actor ID, sequence, base revision, operation kind, and payload.
- A future authority assigns revisions and rejects stale commands; duplicate command IDs are idempotent.
- Simulation rules are separate from presentation and local input.
- No paid server or external backend is assumed.

## 4. Current prototype acceptance

- Godot recognizes and imports the project.
- The main scene generates seeded terrain and deterministic entities.
- Repeated generation with the same seed and state yields the same baseline.
- Terrain and entity edits are serialized separately from generated baseline.
- Save/load restores world identity, revision, world age, player position, inventory, and mutations.
- Player movement follows generated terrain height and works with keyboard/touch input.
- Harvesting removes a nearby tree and increments wood exactly once.
- Fence construction consumes two wood and persists the structure.
- Stale commands are rejected and duplicate commands do not apply twice.
- Headless CI runs import, regression tests, main-scene startup, and platform exports.

## 5. Non-goals until their stages

- No production-scale world streaming or infinite-world claim.
- No online accounts, matchmaking, chat, or hosted servers.
- No monetization, ads, paid infrastructure, or external runtime backend.
- Android release signing remains owner-controlled.
- No claim of platform support until export and device tests pass.
- No license choice on behalf of the project owner.

## 6. Quality requirements

- Keep systems modular, typed where practical, and documented.
- Avoid unnecessary dependencies.
- Prefer deterministic and testable simulation logic.
- Keep memory, frame time, and storage growth in view.
- Preserve decisions and validation status in `PROJECT_STATE.md`.
