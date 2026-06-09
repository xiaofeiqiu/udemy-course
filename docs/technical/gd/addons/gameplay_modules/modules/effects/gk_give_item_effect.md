# gk_give_item_effect.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/effects/gk_give_item_effect.gd` |
| Class name | GKGiveItemEffect |
| Extends | [`GKEffect`](../../core/effects/gk_effect.md) |
| Extends contract | [gk_effect.md](../../core/effects/gk_effect.md) |
| Introduced in | Inventory effects chapter. |
| Implementation status | target contract. |

## Responsibility

Add an item to a target inventory.

## Does Not Own

inventory storage rules or pickup visuals.

## Exported Fields

`item: GKItemDefinition`, `quantity: int`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Dictionary` | Gives item and reports success/remaining quantity. |

## Inputs

target with inventory component.

## Outputs

result dictionary.

## Side Effects

modifies inventory.

## Code Example

```gdscript
give_item_effect.apply(GKEffectContext.from(chest, player, {}))
```

## Validation

loot and quests can grant items through the same effect.

## Common Mistakes

Do not spawn pickup scenes in this effect.
