# gk_gameplay_events.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/events/gk_gameplay_events.gd` |
| Class name | GKGameplayEvents |
| Extends | `RefCounted` |
| Extends contract | Godot built-in. |
| Introduced in | Feedback module chapter. |
| Implementation status | target contract. |

## Responsibility

Define stable gameplay event names and payload schemas used by `GKEventBus`.

## Does Not Own

event dispatching, feedback playback, or gameplay authority.

## Exported Fields

None.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

Public constants:

| Constant | Value | Payload schema |
| --- | --- | --- |
| `DAMAGE_APPLIED` | `&"damage_applied"` | `{ "source": Node, "target": Node, "amount": int, "tags": PackedStringArray }` |
| `HEALTH_CHANGED` | `&"health_changed"` | `{ "actor": Node, "old_value": int, "new_value": int }` |
| `ACTOR_DIED` | `&"actor_died"` | `{ "actor": Node, "source": Node }` |
| `ACTION_STARTED` | `&"action_started"` | `{ "actor": Node, "action_id": StringName }` |
| `ACTION_FINISHED` | `&"action_finished"` | `{ "actor": Node, "action_id": StringName, "cancelled": bool }` |
| `ABILITY_USED` | `&"ability_used"` | `{ "actor": Node, "ability_id": StringName, "target": Node }` |
| `ABILITY_FAILED` | `&"ability_failed"` | `{ "actor": Node, "ability_id": StringName, "reason": StringName }` |
| `ABILITY_READY` | `&"ability_ready"` | `{ "actor": Node, "ability_id": StringName }` |
| `ITEM_PICKED_UP` | `&"item_picked_up"` | `{ "actor": Node, "item_id": StringName, "quantity": int }` |
| `ITEM_USED` | `&"item_used"` | `{ "actor": Node, "item_id": StringName, "quantity": int }` |
| `LOOT_DROPPED` | `&"loot_dropped"` | `{ "source": Node, "rewards": Array }` |
| `QUEST_PROGRESS` | `&"quest_progress"` | `{ "actor": Node, "quest_id": StringName, "objective_id": StringName, "amount": int }` |
| `ROOM_LOADED` | `&"room_loaded"` | `{ "room_id": StringName }` |
| `ROOM_COMPLETED` | `&"room_completed"` | `{ "room_id": StringName, "rewards": Array }` |
| `REWARD_CHOSEN` | `&"reward_chosen"` | `{ "actor": Node, "reward_id": StringName }` |

## Public Functions

| Function | Input | Output | Purpose | Introduced in |
| --- | --- | --- | --- | --- |
| `is_known_event(name)` | `StringName` | `bool` | Checks whether an event name is part of the stable schema. | Feedback module |

## Inputs

event names.

## Outputs

schema validation result.

## Side Effects

none.

## Code Example

```gdscript
if GKGameplayEvents.is_known_event(GKGameplayEvents.DAMAGE_APPLIED):
    event_bus.emit_event(GKGameplayEvents.DAMAGE_APPLIED, payload)
```

## Validation

event names used by combat, ability, inventory, loot, quest, feedback, and room rewards match this contract.

## Common Mistakes

Do not add story-specific event names here.
