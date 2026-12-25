# Living Worlds — Product Specification

## 1. Vision

Create a stylized 3D living-world sandbox in which environments are generated procedurally, continue to evolve through simulation, and retain meaningful changes between sessions.

## 2. Platforms and engine

- Engine: Godot 4.
- Initial target platforms: Android, Windows, and Linux.
- Rendering and input must be designed with mobile constraints in mind.

## 3. Core pillars

### 3.1 Stylized 3D
A coherent, readable stylized visual language. The foundation must remain lightweight enough to support mobile hardware. Final art assets and exact palette are intentionally not fixed in this stage.

### 3.2 Hybrid world generation
- A world seed determines the reproducible generated baseline.
- Generation should be split into bounded systems rather than one monolithic generator.
- Generated baseline data must be distinguishable from later world mutations.

### 3.3 Persistent simulation
- Save the world seed and versioned player/simulation changes.
- Loading the same world must reconstruct the baseline and reapply saved changes.
- Save data must be versioned to allow future migration.
- Use `user://` for runtime persistence.

### 3.4 Multiplayer-ready foundations
- Give worlds and important entities stable identifiers.
- Keep world state changes explicit and serializable.
- Separate simulation rules from presentation and local input.
- Do not add a networking stack or multiplayer gameplay during Foundation.

## 4. Non-goals for Foundation

- No completed gameplay loop.
- No online servers, matchmaking, accounts, or chat.
- No monetization, ads, paid infrastructure, or external backend.
- No large content catalogue or final asset production.
- No claim of tested Android/Windows/Linux exports before builds are actually run.

## 5. Quality requirements

- Keep systems modular and documented.
- Avoid unnecessary dependencies.
- Prefer deterministic, testable simulation logic.
- Keep mobile performance and memory usage in view.
- Preserve project decisions in `PROJECT_STATE.md`.

## 6. Acceptance criteria for Foundation

- Godot recognizes the project file.
- The main scene opens and runs without script errors.
- The repository contains the specification, plan, project state, starter scene, and ignore rules.
- The next stage remains blocked pending explicit user approval.
