# gk_pickup2d.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/inventory/gk_pickup2d.gd` |
| Class name | GKPickup2D |
| Extends | `Area2D` |
| Extends contract | Godot built-in. |
| Introduced in | Pickups chapter. |
| Implementation status | target contract. |

## Responsibility

Represent a world pickup that can add an item to an actor inventory.

## Does Not Own

inventory storage rules or item use behavior.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `item` | `GKItemDefinition` | Item definition added to inventory. |
| `quantity` | `int` | Quantity to add. |
| `auto_pickup` | `bool` | Attempts pickup automatically when an actor enters. |
| `event_bus_path` | `NodePath` | Optional event bus for `ITEM_PICKED_UP`. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

`picked_up(actor)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `try_pickup(actor)` | `GKActor` | `bool` | Adds item to actor inventory and completes pickup. |

## Inputs

actor attempting pickup.

## Outputs

pickup success.

## Side Effects

modifies inventory, emits `picked_up(actor)`, emits `GKGameplayEvents.ITEM_PICKED_UP` when an event bus is configured, and may `queue_free()`.

## Code Example

```gdscript
pickup.try_pickup(player_actor)
```

## Validation

player can collect an item and see inventory change.

## Common Mistakes

Do not hard-code player node paths.
