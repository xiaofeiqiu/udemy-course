# gk_inventory_component.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/inventory/gk_inventory_component.gd` |
| Class name | GKInventoryComponent |
| Extends | [`GKComponent`](../../core/components/gk_component.md) |
| Extends contract | [gk_component.md](../../core/components/gk_component.md) |
| Introduced in | Inventory chapter. |
| Implementation status | target contract. |

## Responsibility

Store item stacks, use/remove items, and expose serializable item state.

## Does Not Own

pickup collision, shop pricing, equipment affixes, or content loading.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `capacity` | `int` | Maximum stack slots; `0` means unlimited for early lessons. |
| `event_bus_path` | `NodePath` | Optional event bus for inventory/item events. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Schema |
| --- | --- | --- |
| `items` | `Dictionary` | Runtime map `{ item_id: { "definition": GKItemDefinition, "quantity": int } }`. Save data must store ids/paths, not Resource instances. |

## Public Signals

`inventory_changed()`, `item_added(item_id, quantity)`, `item_removed(item_id, quantity)`, `item_used(item_id)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `add_item(item, qty)` | `GKItemDefinition`, `int` | `int` | Adds items and returns leftover quantity. |
| `remove_item(id, qty)` | `StringName`, `int` | `bool` | Removes items if available. |
| `has_item(id, qty)` | `StringName`, `int` | `bool` | Checks inventory count. |
| `use_item(id, context)` | `StringName`, `GKEffectContext` | `bool` | Uses an item and consumes it when appropriate. |
| `save_state()` | none | `Dictionary` | Serializes item ids and quantities only. |
| `load_state(data, resolver := null)` | `Dictionary`, `GKDefinitionRegistry` or `null` | `void` | Restores stacks by resolving item ids to definitions. |

## Inputs

item definitions, ids, quantities.

## Outputs

success/leftover values and serializable state.

## Side Effects

changes item stacks, emits inventory signals, emits `ITEM_USED` through the optional event bus, and serializes ids instead of Resource instances.

## Code Example

```gdscript
inventory.add_item(potion_def, 1)
inventory.use_item(&"potion", context)
```

## Validation

pickup and consumable use share the same inventory path.

`use_item(id, context)` should remove `GKItemDefinition.consume_quantity` only after the item's effects succeed.

If this component is saved through `GKSaveService`, either add a stable `get_save_id()` or wrap it with `GKSaveableAdapter`; `load_state` should accept the optional resolver passed by the save service.

## Common Mistakes

Do not make inventory depend on UI slots.
