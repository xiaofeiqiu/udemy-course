# gk_action_runner.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/actions/gk_action_runner.gd` |
| Class name | GKActionRunner |
| Extends | [`GKComponent`](../components/gk_component.md) |
| Extends contract | [gk_component.md](../components/gk_component.md) |
| Introduced in | Action Runner chapter. |
| Implementation status | target contract. |

## Responsibility

Coordinate one current action for an actor, tick it every frame, and release it when the action finishes or is cancelled.

## Does Not Own

input mapping, ability definitions, or effect execution.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `tick_in_physics` | `bool` | When true, the runner should call `tick_current(delta)` from `_physics_process`; otherwise from `_process`. |
| `transient_action_parent_path` | `NodePath` | Optional node that receives action instances created from ability definitions. Empty means this runner parents transient actions under itself. |
| `event_bus_path` | `NodePath` | Optional event bus used after the feedback chapter to emit action lifecycle events. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_action` | `GKAction` | Currently running action, if any. |
| `owns_current_action` | `bool` | Whether the runner parented a transient action instance and should free it after finish/cancel. |

## Public Signals

`action_started(action)`, `action_finished(action)`, `action_cancelled(action)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `try_start(action, context)` | `GKAction`, `Dictionary` | `bool` | Starts an action if runner is available. |
| `tick_current(delta)` | `float` | `void` | Ticks the active action and finishes it when its duration has elapsed. |
| `cancel_current()` | none | `void` | Cancels the active action. |
| `is_busy()` | none | `bool` | Returns whether an action is running. |
| `prepare_action_instance(action)` | `GKAction` | `GKAction` | Parents a transient action before start when it is not already in the scene tree. |

## Inputs

action instance and context.

## Outputs

start success and busy state.

## Side Effects

starts/cancels action lifecycle; parents transient action instances when needed; drives `current_action.tick(delta)`; connects to action completion/cancel signals; emits optional gameplay events; clears `current_action`; frees transient instances it owns.

## Code Example

```gdscript
if not action_runner.is_busy():
    action_runner.try_start(attack_action, {"target": target})
```

## Validation

melee and a dash/test action can share the same runner, and `MeleeAttackAction.tick(delta)` has exactly one caller: `GKActionRunner.tick_current(delta)`.

An action instantiated from `GKAbilityDefinition.action_scene` must be parented before `start(actor, context)` so any `NodePath` exported on the action can resolve predictably.

## Common Mistakes

Do not let the runner read player input directly.
