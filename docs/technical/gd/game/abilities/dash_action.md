# dash_action.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/abilities/dash_action.gd` |
| Class name | none for first implementation; optional `DashAction` later. |
| Extends | [`GKAction`](../../addons/gameplay_modules/core/actions/gk_action.md) |
| Extends contract | [gk_action.md](../../addons/gameplay_modules/core/actions/gk_action.md) |
| Introduced in | Ability reuse proof after `GKActionRunner` exists. |
| Implementation status | target demo contract; optional until the Ability chapter needs a second action. |

## Responsibility

Provide a second concrete demo action that proves ability reuse without introducing a projectile system.

## Does Not Own

continuous walking movement, reusable input bindings, damage effects, or enemy AI.

## Exported Fields

| Field | Type | Purpose | Introduced in |
| --- | --- | --- | --- |
| `dash_speed` | `float` | Temporary movement speed during the dash. | Ability reuse proof |
| `dash_time` | `float` | Duration in seconds. | Ability reuse proof |
| `stop_on_wall` | `bool` | Whether collision should end the dash early. | Ability reuse proof |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose | Introduced in |
| --- | --- | --- | --- |
| `elapsed` | `float` | Tracks dash time. | Ability reuse proof |
| `direction` | `Vector2` | Normalized direction captured from action context. | Ability reuse proof |

## Public Signals

Inherited from `GKAction`.

## Public Functions

| Function | Input | Output | Purpose | Introduced in |
| --- | --- | --- | --- | --- |
| `can_start(actor, context)` | `GKActor`, `Dictionary` | `bool` | Requires a movable controller or movement adapter in the context. | Ability reuse proof |
| `start(actor, context)` | `GKActor`, `Dictionary` | `void` | Captures dash direction and starts timing. | Ability reuse proof |
| `tick(delta)` | `float` | `void` | Moves the controller for the dash window. | Ability reuse proof |
| `finish()` | none | `void` | Ends action and emits inherited completion. | Ability reuse proof |

## Inputs

actor, action context dictionary, dash direction, delta time.

By the Ability chapter, the context should include `direction` from the player controller or ability targeting rule. It may include a demo `controller` node when the action needs to move a `CharacterBody2D`.

## Outputs

temporary dash movement and action completion.

## Side Effects

moves the demo player or enemy controller during the dash window.

## Code Example

```gdscript
var context = {
    "actor": actor,
    "direction": player.last_move_direction,
    "controller": player
}
action_runner.try_start(dash_action_scene.instantiate(), context)
```

## Validation

Dash and melee can both run through `GKActionRunner`, and dash can be configured through `GKAbilityDefinition` without editing reusable ability code.

Dash remains an Action because it has a start, a short execution window, cooldown eligibility, and an end. Ordinary four-direction walking remains player locomotion, not an Action.

## Common Mistakes

Do not replace normal movement with dash actions, and do not make `GKAbilityComponent` read project input names.
