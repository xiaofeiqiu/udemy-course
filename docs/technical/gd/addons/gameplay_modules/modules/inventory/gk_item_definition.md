# gk_item_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/inventory/gk_item_definition.gd` |
| Class name | GKItemDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Items chapter. |
| Implementation status | target contract. |

## Responsibility

Configure static item data and optional use effects.

## Does Not Own

runtime stack counts or inventory storage.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `stackable` | `bool` | Whether multiple copies can share one stack. |
| `max_stack` | `int` | Maximum quantity in one stack. |
| `consume_on_use` | `bool` | Whether `GKInventoryComponent.use_item()` removes quantity after successful use. |
| `consume_quantity` | `int` | Quantity removed on successful use when `consume_on_use` is true. |
| `use_effects` | `Array[GKEffect]` | Effects applied when the item is used. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `can_use(context)` | `GKEffectContext` | `bool` | Checks whether item can be used. |
| `use(context)` | `GKEffectContext` | `Array` | Applies use effects. |

## Inputs

item use context.

## Outputs

effect results.

## Side Effects

effects may modify target state.

## Code Example

```gdscript
if potion.can_use(context):
    potion.use(context)
```

## Validation

a potion can heal without player code knowing heal details.

Consumable items remove `consume_quantity` only after `can_use(context)` passes and `use(context)` succeeds.

## Common Mistakes

Do not store quantity on the item definition.
