# chaser_enemy_controller.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/actors/enemies/chaser_enemy_controller.gd` |
| Class name | none for first implementation; optional `ChaserEnemyController` later |
| Extends | `CharacterBody2D` |
| Extends contract | Godot built-in. |
| Introduced in | Enemy chase chapter. |
| Implementation status | target contract. |

## Responsibility

Provide simple demo enemy chase and attack behavior.

## Does Not Own

reusable combat, action, or ability systems.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `target_path` | `NodePath` | Player/actor target to chase. |
| `move_speed` | `float` | Enemy movement speed. |
| `attack_range` | `float` | Distance at which `try_attack()` may run. |
| `attack_cooldown` | `float` | Seconds between demo attack attempts. |
| `contact_damage` | `int` | Simple Part 1 damage value before reusable effects are introduced. |
| `state_machine_path` | `NodePath` | Optional `GKStateMachine` or `GKHierarchicalStateMachine` child after controller state is extracted. |
| `attack_action_scene` | `PackedScene` | Optional `GKAction` scene used after Action Runner exists. |
| `definition` | `Resource` | Optional demo enemy definition that configures these fields after enemy definitions are introduced. |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `attack_cooldown_remaining` | `float` | Runtime cooldown before the next demo attack can start. |

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_state` | `StringName` | Local controller state such as `&"idle"`, `&"chase"`, `&"attack"`, `&"hit"`, or `&"dead"`. |

## Public Signals

`state_changed(old_state, new_state)` after the local state-machine lesson.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `set_target(actor)` | `Node` | `void` | Assigns chase target. |
| `_physics_process(delta)` | `float` | `void` | Updates chase behavior. |
| `try_attack()` | none | `void` | Attempts demo attack when in range. |
| `apply_definition(definition)` | `Resource` | `void` | Copies demo enemy definition values into controller fields. |
| `set_state(next_state)` | `StringName` | `void` | Changes local controller state and emits `state_changed`. |
| `can_chase()` | none | `bool` | Returns whether the current state allows chase movement. |
| `can_attack()` | none | `bool` | Returns whether the current state allows attack attempts. |

## Inputs

target actor and delta time.

## Outputs

enemy movement/attack attempts.

## Side Effects

moves enemy, advances attack cooldown, updates local controller state, and may trigger direct demo damage or a later reusable action.

## Code Example

```gdscript
enemy.set_target(player)
```

## Validation

enemy can chase the player without being part of addon code.

In Part 1, `try_attack()` may apply `contact_damage` directly to prove the loop. After Combat/Action extraction, it should use hitboxes/effects or `attack_action_scene` instead of hard-coded damage.

The local state machine should keep chase, attack, hit, and dead behavior readable without becoming a reusable behavior-tree framework.

After the player controller duplicates the same flat transition shape, this local state can graduate into [`GKStateMachine`](../../../addons/gameplay_modules/core/state_machine/gk_state_machine.md). Use [`GKHierarchicalStateMachine`](../../../addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.md) only when nested parent states such as `alive`, `combat`, or `disabled` remove real duplication.

## Common Mistakes

Do not generalize this into a behavior-tree system, and do not put loot, quest, or save rules in the enemy state machine.
