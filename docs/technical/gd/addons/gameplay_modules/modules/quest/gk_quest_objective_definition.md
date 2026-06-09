# gk_quest_objective_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/quest/gk_quest_objective_definition.gd` |
| Class name | GKQuestObjectiveDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Quests chapter. |
| Implementation status | target contract. |

## Responsibility

Define one objective's event matching, payload matching, increment rules, and display text.

## Does Not Own

runtime progress storage, event dispatch, or quest rewards.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `event_name` | `StringName` | Stable `GKGameplayEvents` event this objective listens for. |
| `target_key` | `StringName` | Payload key used for target matching, such as `&"actor"` or `&"item_id"`. |
| `target_id` | `StringName` | Optional id/value expected at `target_key`. Empty means any target. |
| `amount_key` | `StringName` | Payload key used as progress amount; empty means `1`. |
| `required_count` | `int` | Amount required to complete this objective. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `matches_event(name, payload)` | `StringName`, `Dictionary` | `bool` | Checks whether an event advances this objective. |
| `get_progress_amount(payload)` | `Dictionary` | `int` | Reads increment amount from payload or returns `1`. |
| `get_progress_text(current)` | `int` | `String` | Returns progress display text. |

## Inputs

gameplay event and current progress.

## Outputs

match result, progress increment amount, and text.

## Side Effects

none.

## Code Example

```gdscript
if objective.matches_event(GKGameplayEvents.ACTOR_DIED, payload):
    progress += objective.get_progress_amount(payload)
```

## Validation

pickup and combat objectives can use the same matching contract.

Combat objectives should use stable events such as `ACTOR_DIED` rather than story-specific event names like `enemy_killed`.

## Common Mistakes

Do not store current progress in the definition.
