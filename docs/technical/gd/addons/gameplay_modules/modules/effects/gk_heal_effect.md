# gk_heal_effect.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/effects/gk_heal_effect.gd` |
| Class name | GKHealEffect |
| Extends | [`GKEffect`](../../core/effects/gk_effect.md) |
| Extends contract | [gk_effect.md](../../core/effects/gk_effect.md) |
| Introduced in | Effect extraction chapter. |
| Implementation status | target contract. |

## Responsibility

Heal a target with a health component.

## Does Not Own

item consumption or health storage.

## Exported Fields

`amount: int`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Dictionary` | Applies healing and returns actual amount. |

## Inputs

effect context with target.

## Outputs

`{ "applied": bool, "amount": int }`.

## Side Effects

changes target health.

## Code Example

```gdscript
var result = heal_effect.apply(context)
```

## Validation

damage and heal share the same effect interface.

## Common Mistakes

Do not make healing exceed health rules owned by health.
