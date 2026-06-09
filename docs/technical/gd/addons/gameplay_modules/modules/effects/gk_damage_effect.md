# gk_damage_effect.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/effects/gk_damage_effect.gd` |
| Class name | GKDamageEffect |
| Extends | [`GKEffect`](../../core/effects/gk_effect.md) |
| Extends contract | [gk_effect.md](../../core/effects/gk_effect.md) |
| Introduced in | Effect extraction chapter. |
| Implementation status | target contract. |

## Responsibility

Apply damage to a target actor or health component.

## Does Not Own

hit detection, health storage, or UI feedback.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `amount` | `int` | Base damage amount. |
| `damage_tags` | `PackedStringArray` | Tags such as `melee`, `fire`, or `projectile`. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Dictionary` | Applies damage and returns `{applied, amount}`. |

## Inputs

effect context with target and optional event bus.

## Outputs

result dictionary.

## Side Effects

calls the target health component, and emits `GKGameplayEvents.DAMAGE_APPLIED` through `context.event_bus` when available.

## Code Example

```gdscript
damage_effect.amount = 10
damage_effect.apply(context)
```

## Validation

damage effect can damage player or enemy through the same path.

If `context.target` is a `GKActor`, the effect should resolve `target.get_component(&"health")`; if it is already a health component, it may apply directly.

## Common Mistakes

Do not make this effect search the whole scene tree.
