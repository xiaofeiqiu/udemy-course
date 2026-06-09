# gk_action.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/actions/gk_action.gd` |
| Class name | GKAction |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Action Runner chapter after concrete attack exists. |
| Implementation status | target contract. |

## Responsibility

Represent a time-bounded behavior process such as attack, dash, cast, use item, or interact.

## Does Not Own

continuous walking movement, static ability data, or effect implementation details.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `action_id` | `StringName` | Runtime action id. |
| `duration` | `float` | Optional action duration in seconds. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `is_running` | `bool` | Whether the action is active. |
| `elapsed` | `float` | Seconds since `start(actor, context)`; advanced by the runner or action implementation. |

## Public Signals

`finished(action)`, `cancelled(action)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `can_start(actor, context)` | `GKActor`, `Dictionary` | `bool` | Checks preconditions. |
| `start(actor, context)` | `GKActor`, `Dictionary` | `void` | Starts the behavior. |
| `tick(delta)` | `float` | `void` | Advances running behavior. |
| `cancel()` | none | `void` | Cancels the behavior. |
| `finish()` | none | `void` | Ends successfully. |

## Inputs

actor, context, delta time.

By the Ability chapter, `context` should follow the action context schema from [Implementation Order](../../../../../implementation-order.md#action-context-contract). Early direct attacks may use a smaller dictionary, but reusable actions should not invent hidden keys outside that schema.

## Outputs

start permission and runtime state changes.

## Side Effects

may trigger animation, hitbox activation, or effects through derived actions; updates `elapsed`; emits `finished` or `cancelled`.

## Code Example

```gdscript
if action.can_start(actor, context):
    action.start(actor, context)
```

## Validation

attack can be modeled as an action without using this system for walking.

`GKActionRunner` is responsible for calling `tick(delta)` while the action is current; actions should not create hidden global tick loops.

## Common Mistakes

Do not model ordinary four-direction movement as `GKAction`.
