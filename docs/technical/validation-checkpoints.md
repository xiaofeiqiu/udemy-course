# Validation Checkpoints

This document defines how technical work should be checked.

## Chapter Checkpoint Contract

Every technical chapter needs:

1. A visible result in the running Godot project.
2. A manual play check.
3. A file or resource state check.
4. A scope guard check.
5. A no-rewrite check for the next chapter.

## Chapter 1 Gate

Chapter 1 may pass only when:

1. `project.godot` opens in Godot 4.x.
2. The main scene launches directly.
3. The player sees a minimal arena.
4. No reusable module API is created.
5. No combat, health, action, effect, definition, event bus, or service framework exists.

## Chapter 2 Gate

Chapter 2 may pass only when:

1. The player appears in the arena.
2. The player moves with configured input.
3. Movement is treated as Actor locomotion, not Action.
4. Any `core/actors` code directly supports movement only.
5. There is no combat or module extraction.

## Module Gate

A reusable module may be extracted only when:

1. The concrete gameplay feature already exists.
2. A repeated shape is visible.
3. A second use case or extension exercise proves the boundary.
4. The module's game-specific exclusions are documented.
5. The project still runs after extraction.

## Script API Gate

Each `.gd` implementation should match its file-level `.md` contract:

1. Public fields exist or are intentionally revised in the doc.
2. Public functions have matching input and output behavior.
3. Signals are documented.
4. Example usage still compiles conceptually.
5. Common mistakes are still accurate for the lesson stage.

## Action and Ability Gate

The AbilityModule is ready only when:

1. `GKActionRunner` can run an action already in the scene and an action instantiated from a `PackedScene`.
2. Transient action instances are parented before `start(actor, context)` so NodePaths can resolve.
3. `GKAbilityDefinition.build_context(actor, target)` creates the documented action context keys used by actions, hitboxes, and effects.
4. Melee and dash/test actions can both be launched through `GKAbilityComponent`.
5. No reusable ability code reads project input action names.

## Actor State Gate

Actor state handling is ready only when:

1. Player and enemy controllers can express `idle`, `move/chase`, `attack`, `hit`, and `dead` without scattered boolean checks.
2. State gates movement and action starts, but does not apply damage, roll loot, advance quests, or save data.
3. `GKActionRunner` remains responsible for ticking timed actions.
4. `GKStateMachine` is deferred until both player and enemy duplicate the same flat transition shape.
5. `GKHierarchicalStateMachine` is deferred until the flat FSM has visible parent-state duplication such as `alive`, `grounded`, or `disabled`.

## Scene Contract Gate

Reusable script contracts must be backed by a teachable scene shape before implementation is considered ready:

1. Actor components live under a `GKActor` or register with one explicit actor reference.
2. Each `GKComponent` has a stable `component_id`; duplicate ids are rejected or logged clearly.
3. `GKActionRunner` is the only caller that ticks current `GKAction` instances.
4. Hitboxes collide with hurtboxes, hurtboxes resolve an owning actor, and effects target the actor or component rather than a raw `Area2D`.
5. `GKEventBus` has one explicit location in the demo scene or service tree before feedback/quest event lessons.
6. Saveable nodes either implement `get_save_id/save_state/load_state(state, resolver := null)` directly or use `GKSaveableAdapter` to supply the save id and registration; multiple inheritance is not required.
7. Runtime save data stores ids and primitive values; `GKDefinitionRegistry` resolves ids back to definitions during restore.
