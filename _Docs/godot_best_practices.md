# Godot Best Practices

GenAI's best bet at what we need, feel free to ignore, follow the styleguide

## 1. Project structure and organization

- Keep the project folder clean and predictable:
  - `Scenes/` for main scene files
  - `Scripts/` for reusable scripts and logic
  - `Resources/` for data assets, materials, themes, fonts, and config
  - `Assets/` for art, audio, and 3D models
  - `UI/` for menus and HUD scenes
  - `Tests/` for automated tests
  - `_Docs/` for project documentation
- Use a consistent naming convention for files, scenes, scripts, and nodes.
- Prefer one responsibility per scene or script.
- Avoid placing all logic in a single giant scene script. Split responsibilities into reusable scenes and helper scripts.
- Keep the Godot project root organized so collaborators can understand the structure without extra explanation.

## 2. Scene and node design

- Use a scene tree that reflects the real-world structure of your game or experience.
- Prefer composition over inheritance when the logic is simple and reusable.
- Use small, focused scenes instead of monolithic scenes containing unrelated systems.
- Name nodes clearly and consistently (`Player`, `InteractionZone`, `MuseumDoor`, `UI_Inventory`, etc.).
- Keep node hierarchies deep enough to express structure but shallow enough to remain readable.
- Separate UI from gameplay logic when possible.
- Reuse scenes for repeated objects such as doors, collectibles, NPCs, or interaction prompts.
- Do not rely on hidden nodes for critical behavior; make logic explicit and discoverable.

## 3. Script organization

- Keep scripts focused on one concern: movement, interaction, camera control, state, UI, or data.
- Prefer plain script files over huge inline script blocks attached to every node.
- Use helper methods and dedicated classes for reusable logic.
- Keep logic data-driven where possible: use resources for configuration values, level data, and item definitions.
- Avoid writing logic in `_ready()` that is too complex to follow later; extract it into methods.
- Keep state transitions explicit and readable.
- If a script grows too large, split it into smaller components or dedicated helper classes.

## 4. Signals and communication

- Prefer signals for decoupled communication between nodes and scenes.
- Avoid direct cross-scene spaghetti by using a clear ownership model.
- Use custom signal names that make intent obvious, such as `on_player_interacted` or `inventory_changed`.
- Keep signal payloads small and meaningful.
- When a parent owns a child, keep communication mostly upward via signals rather than direct calls to hidden nodes.
- Use autoloads only for truly global systems, not as a substitute for scene ownership.

## 5. Autoloads and global state

- Use autoloads sparingly and only for systems that are genuinely global:
  - game state
  - save/load manager
  - audio manager
  - input mapping
  - localization
- Do not put gameplay-specific state in autoloads unless it really belongs to the whole project.
- Keep autoload scripts responsible and well-defined.
- If a system can be scoped to a scene or a node tree, do not make it global.
- Centralize global configuration in resources or project settings instead of scattered magic numbers.

## 6. Godot 4 and GDScript conventions

- Prefer typed variables and functions when possible to improve clarity and maintainability.
- Use `@export` for scene-tunable values and design parameters.
- Use `@onready` only when it is truly necessary and clear.
- Avoid repeated magic numbers; use constants or exported settings.
- Keep scripts deterministic and easy to debug.
- Use enums for states and distinct modes, especially when logic branches on multiple modes.
- Write small, descriptive methods rather than large monolithic functions.
- Use `match` statements for state-based logic when it improves readability.

## 7. Resources and data-driven design

- Use `Resource` subclasses for reusable configuration, metadata, and item definitions.
- Store balanced configuration in resources instead of hardcoding values in scripts.
- Keep assets and data separate from runtime logic where possible.
- Use JSON, CSV, or custom resources for content that needs iteration and design changes.
- Avoid duplicating the same values across multiple scripts.
- Use central resource definitions for weapon stats, dialogue data, object properties, and level configuration.

## 8. Input and controls

- Centralize input mapping for clarity and consistency.
- Do not scatter raw input calls across unrelated scripts.
- Use an input layer or player controller to process actions and emit signals.
- Keep input logic separate from movement or interaction logic when possible.
- Normalize input handling so remapping and accessibility features are easy to support.

## 9. Physics, performance, and optimization

- Profile early and often. Godot performance issues are easiest to fix when found before systems are too complex.
- Use physics and scene complexity efficiently:
  - keep collision shapes simple
  - combine static meshes when appropriate
  - avoid overly large numbers of active physics bodies
- Prefer object pooling for enemies, projectiles, visual effects, and other repeated spawnable objects.
- Avoid expensive operations in `_process()` or `_physics_process()` when they can be handled less frequently.
- Cache expensive references instead of repeatedly calling `get_node()` or `find_child()`.
- Be careful with large numbers of nodes in UI and 3D scenes.
- Use visibility and culling techniques where relevant.
- Only optimize after measuring, not prematurely.

## 10. UI and UX

- Keep UI logic independent from world logic.
- Use a clear layout hierarchy for menus, HUD, and notifications.
- Prefer reusable UI components and styles.
- Use signals for UI state changes rather than hard-wired references.
- Make the UI responsive and testable across different screen sizes.
- Avoid hidden dependencies between UI panels and gameplay logic.

## 11. State management

- Represent game states explicitly (e.g., `Menu`, `Playing`, `Paused`, `Ending`, `Cutscene`).
- Use state machines for complex behaviors such as character animation, enemy AI, and interaction flows.
- Keep transitions readable and intentional.
- Avoid deeply nested conditionals without an obvious state model.
- Ensure edge cases are handled cleanly when switching states.

## 12. Testing and validation

- Add tests for gameplay systems, save logic, and data validation whenever practical.
- Test core mechanics independently from full scene setup when possible.
- Validate important flows frequently during development, especially interaction and progression logic.
- Keep debug tools and diagnostic logging available for complex systems.
- Prefer reproducible test scenarios over ad hoc manual debugging only.

## 13. Debugging and maintainability

- Add meaningful debug output only when it helps solve a real issue.
- Use debug overlays, labels, and logging selectively.
- Keep comments focused on intent, not obvious code.
- Document non-obvious systems, edge cases, and assumptions.
- Make scripts readable enough that another developer can understand them without context.
- Use version control consistently and keep commits focused on a single concern.

## 14. Asset pipeline and production decisions

- Use consistent import settings for sprites, audio, and 3D meshes.
- Keep source files organized and avoid random duplicate assets.
- Standardize naming so imported content is predictable and searchable.
- For 3D work, keep collision meshes separate from visual meshes when needed.
- Use texture atlases and efficient asset settings when performance matters.
- Avoid importing large unoptimized assets without validating their effect on the project size and runtime performance.

## 15. Team workflow and collaboration

- Document scene responsibilities and gameplay conventions for the team.
- Agree on naming, folder layout, and state patterns before large features land.
- Use scenes and resources as a collaborative handoff tool between designers and programmers.
- Keep documentation updated as architecture changes.
- Review scenes and scripts for clarity before merging large changes.

## 16. Practical rules of thumb

- Simple is usually better than clever.
- Prefer explicit, readable systems over hidden magic.
- Keep ownership clear: who owns the data, who updates it, and who reacts to it?
- Split big systems early before they become brittle.
- Build with iteration in mind: small, testable, reusable pieces are easier to maintain.
- When in doubt, favor maintainability over micro-optimizations.

## 17. Recommended checklist before shipping

- All critical scenes have clear ownership and responsibilities.
- Input, state, and UI logic are not overly coupled.
- Performance has been checked in the target platform and scene complexity is acceptable.
- Save/load and progression flow have been validated.
- Core interactions work without hidden assumptions.
- Assets and scenes are organized and named consistently.
- The project is documented well enough for another developer to continue working on it.

## 18. Final principle

The strongest Godot projects stay readable, modular, and intentional. Good architecture is not about avoiding complexity entirely; it is about managing complexity clearly so the project remains easier to extend, debug, and ship.
