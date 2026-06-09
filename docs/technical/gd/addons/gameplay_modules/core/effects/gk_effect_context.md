# gk_effect_context.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/effects/gk_effect_context.gd` |
| Class name | GKEffectContext |
| Extends | `RefCounted` |
| Extends contract | Godot built-in. |
| Introduced in | Effect extraction chapter. |
| Implementation status | target contract. |

## Responsibility

Carry source, target, position, payload, and event-bus access between actions and effects.

## Does Not Own

effect behavior or target validation rules.

## Exported Fields

None.

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `source` | `Node` | Actor or object causing the effect. |
| `target` | `Node` | Actor or object receiving the effect. |
| `position` | `Vector2` | World position for spawn/VFX effects. |
| `payload` | `Dictionary` | Extra effect-specific data. |
| `event_bus` | `GKEventBus` or `Node` | Optional event bus for result notifications. |

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `from(source, target, payload, event_bus := null)` | `Node`, `Node`, `Dictionary`, `Node` | `GKEffectContext` | Factory for a basic context. |
| `with_target(target)` | `Node` | `GKEffectContext` | Returns a copy of this context with a new target. |
| `with_payload(extra_payload)` | `Dictionary` | `GKEffectContext` | Returns a copy with merged payload data. |

## Inputs

source, target, payload, and optional event bus.

## Outputs

configured or copied effect context.

## Side Effects

none.

## Code Example

```gdscript
var context = GKEffectContext.from(attacker, target, {"amount": 10}, event_bus)
damage_effect.apply(context)
```

## Validation

an action can pass one context to multiple effects, and a hitbox can retarget the context per hurtbox without mutating the original.

## Common Mistakes

Do not make context responsible for applying the effect.
