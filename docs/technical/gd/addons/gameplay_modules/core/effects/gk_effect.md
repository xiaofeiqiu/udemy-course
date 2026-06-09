# gk_effect.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/effects/gk_effect.gd` |
| Class name | GKEffect |
| Extends | `Resource` |
| Extends contract | Godot built-in. |
| Introduced in | Effect extraction chapter. |
| Implementation status | target contract. |

## Responsibility

Provide a base contract for immediate gameplay results.

## Does Not Own

action timing, UI feedback, or concrete target lookup.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `effect_id` | `StringName` | Stable effect id for debugging/content. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Dictionary` | Applies the effect and returns result data. |
| `preview(context)` | `GKEffectContext` | `Dictionary` | Returns expected result without applying it. |

## Inputs

effect context.

## Outputs

result dictionary such as `{ "applied": true }`.

## Side Effects

defined by derived effects.

## Code Example

```gdscript
var result = effect.apply(effect_context)
```

## Validation

damage and heal can share the same `apply(context)` shape.

## Common Mistakes

Do not put long-running cast/attack timing in an Effect.
