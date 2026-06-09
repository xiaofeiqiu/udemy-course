# gk_hitbox2d.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/combat/gk_hitbox2d.gd` |
| Class name | GKHitbox2D |
| Extends | `Area2D` |
| Extends contract | Godot built-in. |
| Introduced in | Player attack chapter. |
| Implementation status | target contract. |

## Responsibility

Apply configured effects to valid hurtboxes while active.

## Does Not Own

health storage, input handling, animation timing, or target AI.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `effects` | `Array[GKEffect]` | Effects to apply on hit. |
| `active` | `bool` | Whether the hitbox can apply effects. |
| `one_hit_per_activation` | `bool` | Prevents repeated hits during one activation. |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `active_context` | `GKEffectContext` | Context captured by `activate(context)` and cloned/retargeted per hit. |
| `hit_targets` | `Array[Node]` | Canonical actors already hit during the current activation; falls back to the hurtbox node only when no actor can be resolved. |

## Runtime Public State

None.

## Public Signals

`hit_applied(target, results)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `activate(context)` | `GKEffectContext` | `void` | Enables hit application. |
| `deactivate()` | none | `void` | Disables hit application. |
| `apply_to(target)` | `Node` | `Array` | Applies effects and returns results. |
| `_on_area_entered(area)` | `Area2D` | `void` | Collision callback that filters `GKHurtbox2D` and calls `apply_to(area)`. |
| `make_context_for_target(target)` | `Node` | `GKEffectContext` | Clones `active_context` and replaces its target with the hurtbox's actor. |

## Inputs

effect context and collision target/hurtbox.

## Outputs

effect result list.

## Side Effects

stores activation context, tracks one-hit targets, may modify target through effects, and emits `hit_applied`.

## Code Example

```gdscript
hitbox.activate(context)
hitbox.apply_to(enemy_hurtbox)
```

## Validation

an attack only damages once per swing when configured.

`apply_to(target)` should pass effects to `GKHurtbox2D.receive_effects()` when the target is a hurtbox; it should not assume the collided `Area2D` is the health owner.

When `one_hit_per_activation` is true, duplicate filtering should use the hurtbox's owning actor when available. This prevents one actor with multiple hurtboxes from taking repeated damage from one swing.

## Common Mistakes

Do not let hitbox decide player input or cooldowns.
