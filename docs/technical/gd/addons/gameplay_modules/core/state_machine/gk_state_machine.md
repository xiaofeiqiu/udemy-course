# gk_state_machine.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/state_machine/gk_state_machine.gd` |
| Class name | GKStateMachine |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | after player and enemy controllers duplicate the same flat transition shape. |
| Implementation status | target contract. |

## Responsibility

Coordinate a flat finite state machine for actor controller flow.

This is the normal FSM version: one active state id at a time, explicit transition rules, and simple enter/exit/tick hooks.

## Does Not Own

damage math, hit detection, action timing, animation implementation, inventory, quest progress, loot rolling, save/load, room flow, or input action names.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `initial_state` | `StringName` | State entered when the machine starts. |
| `auto_start` | `bool` | Starts the machine in `_ready()` when true. |
| `tick_in_physics` | `bool` | Uses `_physics_process` for `tick(delta)` when true; otherwise uses `_process`. |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `states` | `Dictionary` | `{ state_id: Dictionary }` table of state callbacks and optional metadata. |
| `transitions` | `Dictionary` | `{ from_state: Array[StringName] }` allowed flat transitions. |

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_state` | `StringName` | Active state id. |
| `previous_state` | `StringName` | Last active state id before the current transition. |
| `is_started` | `bool` | Whether the machine is accepting ticks and transitions. |

## Public Signals

`state_entered(state_id, previous_state)`, `state_exited(state_id, next_state)`, `state_changed(previous_state, current_state)`, `transition_rejected(from_state, to_state, reason)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `add_state(state_id, callbacks := {})` | `StringName`, `Dictionary` | `void` | Registers a state and optional `enter`, `exit`, and `tick` callables. |
| `allow_transition(from_state, to_state)` | `StringName`, `StringName` | `void` | Adds one legal transition edge. |
| `can_transition(to_state)` | `StringName` | `bool` | Checks whether the current state may transition to `to_state`. |
| `start(start_state := &"")` | `StringName` | `void` | Starts the machine at an explicit state or `initial_state`. |
| `transition_to(to_state, context := {})` | `StringName`, `Dictionary` | `bool` | Exits the current state and enters `to_state` if the transition is valid. |
| `tick(delta)` | `float` | `void` | Runs the current state's tick callback. |
| `stop()` | none | `void` | Stops ticking without forcing a new state. |

## Inputs

state ids, transition requests, optional transition context, and delta time.

## Outputs

current controller state, transition success, and state lifecycle signals.

## Side Effects

updates `current_state` and `previous_state`; calls registered callbacks; emits lifecycle and rejection signals.

## Code Example

```gdscript
state_machine.add_state(&"idle", {"tick": _tick_idle})
state_machine.add_state(&"attack", {"enter": _enter_attack})
state_machine.allow_transition(&"idle", &"attack")
state_machine.allow_transition(&"attack", &"idle")
state_machine.start(&"idle")

if state_machine.can_transition(&"attack"):
    state_machine.transition_to(&"attack", {"target": target})
```

## Validation

player and enemy controllers can both express flat states such as `idle`, `move` or `chase`, `attack`, `hit`, and `dead` without scattered boolean checks.

`GKActionRunner` remains responsible for ticking attack or dash actions. `GKStateMachine` may decide whether an actor may start an action, but it does not own the timed action process.

## Common Mistakes

Do not use this class as a general gameplay manager, and do not force nested parent/child behavior into the flat FSM when `GKHierarchicalStateMachine` is the clearer fit.
