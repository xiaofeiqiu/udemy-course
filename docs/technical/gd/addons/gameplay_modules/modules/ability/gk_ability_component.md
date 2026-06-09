# gk_ability_component.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/ability/gk_ability_component.gd` |
| Class name | GKAbilityComponent |
| Extends | [`GKComponent`](../../core/components/gk_component.md) |
| Extends contract | [gk_component.md](../../core/components/gk_component.md) |
| Introduced in | Ability use chapter. |
| Implementation status | target contract. |

## Responsibility

Store learned abilities, tick cooldowns, pay costs, and coordinate ability use.

## Does Not Own

concrete input bindings, concrete resource bars, or action implementation.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `abilities` | `Array[GKAbilityDefinition]` | Learned/available abilities. |
| `action_runner_path` | `NodePath` | Actor action runner used to start ability actions. |
| `resource_provider_path` | `NodePath` | Optional component used by ability costs such as mana or stamina. |
| `event_bus_path` | `NodePath` | Optional event bus used after the feedback chapter for ability events. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `cooldowns` | `Dictionary` | Remaining cooldown seconds by ability id. |

## Public Signals

`ability_used(ability_id)`, `ability_failed(ability_id, reason)`, `ability_ready(ability_id)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `learn_ability(def)` | `GKAbilityDefinition` | `void` | Adds an ability. |
| `use_ability(id, target)` | `StringName`, `Node` | `bool` | Attempts to use an ability. |
| `is_ready(id)` | `StringName` | `bool` | Checks cooldown/cost readiness. |
| `tick_cooldowns(delta)` | `float` | `void` | Reduces cooldown timers and emits readiness when a cooldown reaches zero. |
| `get_ability(id)` | `StringName` | `GKAbilityDefinition` or `null` | Finds a learned ability by id. |
| `start_cooldown(id)` | `StringName` | `void` | Starts cooldown from the ability definition after successful use. |

## Inputs

ability id, target, definitions.

## Outputs

use success and readiness.

## Side Effects

starts actions through `GKActionRunner`, pays costs through the optional resource provider, updates cooldowns, emits ability signals, and emits optional gameplay events after the feedback chapter.

## Code Example

```gdscript
if abilities.is_ready(&"fireball"):
    abilities.use_ability(&"fireball", target)
```

## Validation

two abilities can be learned and cooldown independently.

Cooldowns must advance from `_process(delta)` or another explicit caller; the component should not rely on a hidden `Timer` per ability in the first teaching version.

`use_ability(id, target)` should call `GKAbilityDefinition.build_context(actor, target)` and pass that dictionary unchanged into `GKActionRunner.try_start(action, context)`.

Cooldowns are transient combat timing and should not be persisted by default. If learned abilities become profile progression, save ability definition ids separately instead of saving `GKAbilityDefinition` Resource instances.

## Common Mistakes

Do not read `Input.is_action_pressed()` in this component.
