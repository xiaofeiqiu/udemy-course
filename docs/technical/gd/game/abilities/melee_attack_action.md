# melee_attack_action.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/abilities/melee_attack_action.gd` |
| Class name | none for first implementation; optional `MeleeAttackAction` later. |
| Extends | [`GKAction`](../../addons/gameplay_modules/core/actions/gk_action.md) |
| Extends contract | [gk_action.md](../../addons/gameplay_modules/core/actions/gk_action.md) |
| Introduced in | Player attack chapter. |
| Implementation status | target demo contract. |

## Responsibility

Provide the first concrete demo action that proves `GKAction` and `GKActionRunner`.

## Does Not Own

reusable ability definitions, damage math, or input mapping.

## Exported Fields

| Field | Type | Purpose | Introduced in |
| --- | --- | --- | --- |
| `hitbox_path` | `NodePath` | Hitbox activated by the attack. | Player attack |
| `windup_time` | `float` | Delay before hitbox activation. | Player attack |
| `active_time` | `float` | How long the hitbox remains active. | Player attack |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose | Introduced in |
| --- | --- | --- | --- |
| `elapsed` | `float` | Tracks action time. | Player attack |

## Public Signals

Inherited from `GKAction`.

## Public Functions

| Function | Input | Output | Purpose | Introduced in |
| --- | --- | --- | --- | --- |
| `start(actor, context)` | `GKActor`, `Dictionary` | `void` | Starts attack timing. | Player attack |
| `tick(delta)` | `float` | `void` | Activates/deactivates hitbox at the configured times. | Player attack |
| `finish()` | none | `void` | Ends action and emits inherited completion. | Player attack |

## Inputs

actor, hitbox path, delta time.

## Outputs

hitbox activation and action completion.

## Side Effects

activates/deactivates a demo hitbox.

## Code Example

```gdscript
var action = melee_attack_scene.instantiate()
action_runner.try_start(action, {"target": target})
```

## Validation

melee attack proves `GKActionRunner` with one concrete action.

## Common Mistakes

Do not put player input checks inside the action.
