# player_controller.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/actors/player/player_controller.gd` |
| Class name | none for first implementation; optional `PlayerController` later |
| Extends | `CharacterBody2D` |
| Extends contract | Godot built-in. |
| Introduced in | Chapter 2. |
| Implementation status | target contract. |

## Responsibility

Read demo input and drive the player actor.

## Does Not Own

reusable action/effect definitions or enemy AI.

## Exported Fields

| Field | Type | Purpose | Introduced in |
| --- | --- | --- | --- |
| `move_speed` | `float` | Player movement speed. | Chapter 2 |
| `actor_path` | `NodePath` | Optional referenced `GKActor` node. | Actor extraction |
| `state_machine_path` | `NodePath` | Optional `GKStateMachine` or `GKHierarchicalStateMachine` child after controller state is extracted. | State machine extraction |
| `action_runner_path` | `NodePath` | Optional action runner used by basic attack actions. | Action Runner |
| `basic_attack_scene` | `PackedScene` | Optional `GKAction` scene used by `try_attack()`. | Player attack |
| `ability_component_path` | `NodePath` | Optional ability component reference. | Ability use |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `last_move_direction` | `Vector2` | Direction used by attacks or animation when there is no current input. |

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_state` | `StringName` | Local controller state such as `&"idle"`, `&"move"`, `&"attack"`, `&"dash"`, `&"hit"`, or `&"dead"`. |

## Public Signals

`state_changed(old_state, new_state)` after the local state-machine lesson.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `_physics_process(delta)` | `float` | `void` | Updates movement. |
| `read_move_input()` | none | `Vector2` | Reads demo input actions. |
| `try_attack()` | none | `void` | Starts demo attack when available; introduced in Player attack. |
| `try_ability(slot)` | `int` | `void` | Uses an ability slot when available; introduced in Ability use. |
| `set_state(next_state)` | `StringName` | `void` | Changes local controller state and emits `state_changed`. |
| `can_move()` | none | `bool` | Returns whether the current state allows movement. |
| `can_start_action()` | none | `bool` | Returns whether attack/dash/ability input may start an action. |

## Inputs

project input actions.

## Outputs

movement vector and player behavior.

## Side Effects

moves the player, updates local controller state, and may trigger demo actions through `GKActionRunner` later.

## Code Example

```gdscript
var direction = read_move_input()
velocity = direction * move_speed
move_and_slide()
```

## Validation

player moves with configured input and movement is not modeled as Action.

When the Action Runner chapter is reached, `try_attack()` instantiates `basic_attack_scene` and calls `GKActionRunner.try_start()`. Before that chapter, `try_attack()` may directly toggle a demo hitbox for the first visible attack lesson.

The local state machine should gate input and movement, but action timing still belongs to `GKActionRunner` after that chapter.

After the enemy controller duplicates the same flat transition shape, this local state can graduate into [`GKStateMachine`](../../../addons/gameplay_modules/core/state_machine/gk_state_machine.md). Use [`GKHierarchicalStateMachine`](../../../addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.md) only when nested parent states such as `alive`, `grounded`, or `disabled` remove real duplication.

## Common Mistakes

Do not put reusable module APIs directly in player input code, and do not make the local player state machine own damage or inventory rules.
