# gk_health_component.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/combat/gk_health_component.gd` |
| Class name | GKHealthComponent |
| Extends | [`GKComponent`](../../core/components/gk_component.md) |
| Extends contract | [gk_component.md](../../core/components/gk_component.md) |
| Introduced in | Combat cleanup after player/enemy share health needs. |
| Implementation status | target contract. |

## Responsibility

Store health, apply damage/healing, and emit health/death signals.

## Does Not Own

hit detection, enemy AI, UI rendering, or save orchestration.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `max_health` | `int` | Maximum health. |
| `invulnerable` | `bool` | Ignores damage when true. |
| `event_bus_path` | `NodePath` | Optional event bus for health/death events. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_health` | `int` | Current health after damage, healing, and restore operations. |

## Public Signals

`health_changed(old_value, new_value)`, `died(source)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply_damage(amount, source, meta)` | `int`, `Node`, `Dictionary` | `int` | Applies damage and returns actual damage. |
| `heal(amount, source)` | `int`, `Node` | `int` | Applies healing and returns actual healing. |
| `is_alive()` | none | `bool` | Returns whether health is above zero. |
| `save_state()` | none | `Dictionary` | Serializes current health. |
| `load_state(data, resolver := null)` | `Dictionary`, `GKDefinitionRegistry` or `null` | `void` | Restores current health from save data. |

## Inputs

damage/heal amounts, source, metadata.

## Outputs

actual applied amount and signals.

## Side Effects

changes `current_health`; emits local signals; emits `HEALTH_CHANGED` and `ACTOR_DIED` through the optional event bus.

## Code Example

```gdscript
var applied = health.apply_damage(5, attacker, {"tag": "melee"})
```

## Validation

player and enemy can both use this component.

Damage and heal should both update `current_health`, emit `health_changed`, and keep UI/feedback decoupled through events rather than direct HUD references.

If this component is saved through `GKSaveService`, either add a stable `get_save_id()` or wrap it with `GKSaveableAdapter`.

## Common Mistakes

Do not put hitbox collision logic in health.
