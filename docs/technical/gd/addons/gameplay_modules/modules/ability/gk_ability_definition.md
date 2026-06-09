# gk_ability_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/ability/gk_ability_definition.gd` |
| Class name | GKAbilityDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Ability definitions chapter. |
| Implementation status | target contract. |

## Responsibility

Configure an ability with cooldown, optional costs, targeting rules, an action scene, and effects.

## Does Not Own

runtime cooldown state, resource storage, or player input.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `cooldown` | `float` | Cooldown seconds. |
| `costs` | `Dictionary` | Resource costs such as mana/stamina. |
| `target_mode` | `StringName` | Teaching-friendly target rule such as `&"self"`, `&"actor"`, or `&"point"`. |
| `action_scene` | `PackedScene` | Action scene to instantiate. |
| `effects` | `Array[GKEffect]` | Effects used by the ability/action. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `instantiate_action()` | none | `GKAction` | Creates the configured action instance. |
| `can_pay_cost(actor)` | `GKActor` | `bool` | Checks whether actor can pay costs. |
| `pay_cost(actor)` | `GKActor` | `bool` | Consumes costs from the actor/resource provider when available. |
| `build_context(actor, target)` | `GKActor`, `Node` | `Dictionary` | Creates the action context used by `GKAbilityComponent` and `GKActionRunner`. |

## Inputs

actor state, target, and configured Resource fields.

## Outputs

action instance, cost permission, or action context dictionary.

## Side Effects

may consume actor resources when `pay_cost(actor)` is called.

## Code Example

```gdscript
if ability_def.can_pay_cost(actor):
    ability_def.pay_cost(actor)
    var context = ability_def.build_context(actor, target)
    action_runner.try_start(ability_def.instantiate_action(), context)
```

## Validation

changing the ability Resource changes runtime ability behavior.

An ability with `cooldown > 0` and a non-empty `costs` dictionary can be used by `GKAbilityComponent` without adding player-controller-specific code.

`build_context(actor, target)` should populate the shared action context keys documented in [Implementation Order](../../../../../implementation-order.md#action-context-contract), including `ability_id`, `target`, `effects`, and `effect_context` when effects are configured.

## Common Mistakes

Do not store cooldown timers inside the definition.
