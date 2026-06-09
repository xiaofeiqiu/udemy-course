# gk_hierarchical_state_machine.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.gd` |
| Class name | GKHierarchicalStateMachine |
| Extends | [`GKStateMachine`](gk_state_machine.md) |
| Extends contract | [gk_state_machine.md](gk_state_machine.md) |
| Introduced in | after a flat actor FSM grows repeated parent behavior such as alive/combat/disabled groups. |
| Implementation status | target contract. |

## Responsibility

Coordinate a hierarchical finite state machine for actor controller flow when multiple child states share parent permissions, enter/exit behavior, or interruption rules.

This is the HFSM version: the active state is a path, parent states can own shared behavior, and transitions exit/enter only the changed part of the hierarchy.

## Does Not Own

damage math, hit detection, action timing, animation implementation, inventory, quest progress, loot rolling, save/load, room flow, behavior trees, or input action names.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `initial_state_path` | `PackedStringArray` | Hierarchical path entered when the machine starts, such as `["alive", "grounded", "idle"]`. |
| `auto_start` | `bool` | Starts the machine in `_ready()` when true. |
| `tick_in_physics` | `bool` | Uses `_physics_process` for `tick(delta)` when true; otherwise uses `_process`. |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `state_tree` | `Dictionary` | Nested state definitions keyed by `StringName`. |
| `parent_path_by_path` | `Dictionary` | `{ state_path_key: parent_state_path }` lookup for ancestry checks. |

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_state_path` | `PackedStringArray` | Active path from root parent to leaf state. |
| `current_leaf_state` | `StringName` | Active leaf state id. |
| `previous_state_path` | `PackedStringArray` | Last active path before the current transition. |
| `is_started` | `bool` | Whether the machine is accepting ticks and transitions. |

## Public Signals

`state_path_entered(state_path, previous_path)`, `state_path_exited(state_path, next_path)`, `leaf_state_changed(previous_leaf, current_leaf)`, `transition_rejected(from_path, to_path, reason)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `add_state_path(state_path, callbacks := {})` | `PackedStringArray`, `Dictionary` | `void` | Registers a hierarchical state path and optional callbacks. |
| `allow_transition(from_path, to_path)` | `PackedStringArray`, `PackedStringArray` | `void` | Adds one legal transition between hierarchical paths. |
| `can_transition_to_path(to_path)` | `PackedStringArray` | `bool` | Checks whether the current active path may transition to `to_path`. |
| `start_path(start_path := PackedStringArray())` | `PackedStringArray` | `void` | Starts the machine at an explicit path or `initial_state_path`. |
| `transition_to_path(to_path, context := {})` | `PackedStringArray`, `Dictionary` | `bool` | Transitions by exiting old states and entering new states around their common ancestor. |
| `is_in_state(state_id)` | `StringName` | `bool` | Returns true when the active path contains `state_id`. |
| `get_common_ancestor_path(from_path, to_path)` | `PackedStringArray`, `PackedStringArray` | `PackedStringArray` | Finds the shared parent path used to order exits and enters. |
| `tick(delta)` | `float` | `void` | Runs parent-to-leaf tick callbacks for the active path. |

## Inputs

state paths, transition requests, optional transition context, and delta time.

## Outputs

active state path, active leaf state, transition success, and hierarchical lifecycle signals.

## Side Effects

updates active path fields; calls exit callbacks from leaf toward the common ancestor; calls enter callbacks from the common ancestor toward the new leaf; ticks shared parent behavior before leaf behavior; emits lifecycle and rejection signals.

## Code Example

```gdscript
hfsm.add_state_path(PackedStringArray(["alive"]))
hfsm.add_state_path(PackedStringArray(["alive", "grounded"]))
hfsm.add_state_path(PackedStringArray(["alive", "grounded", "idle"]))
hfsm.add_state_path(PackedStringArray(["alive", "grounded", "attack"]))
hfsm.add_state_path(PackedStringArray(["dead"]))

hfsm.start_path(PackedStringArray(["alive", "grounded", "idle"]))

if hfsm.is_in_state(&"alive"):
    hfsm.transition_to_path(PackedStringArray(["alive", "grounded", "attack"]))
```

## Validation

HFSM is justified only when parent states remove meaningful duplication. Examples include `alive` gating all input-capable states, `grounded` sharing movement checks, or `disabled` sharing hit-stun interruption rules.

Flat player/enemy state flow should use `GKStateMachine` first. Do not introduce HFSM before the course has a visible nested-state problem.

## Common Mistakes

Do not use HFSM as a replacement for behavior trees or planners, and do not hide gameplay side effects in parent state callbacks.
