# gk_quest_progress_effect.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/effects/gk_quest_progress_effect.gd` |
| Class name | GKQuestProgressEffect |
| Extends | [`GKEffect`](../../core/effects/gk_effect.md) |
| Extends contract | [gk_effect.md](../../core/effects/gk_effect.md) |
| Introduced in | Quest effects chapter. |
| Implementation status | target contract. |

## Responsibility

Advance quest progress through a quest component or event.

## Does Not Own

quest definition content or UI text layout.

## Exported Fields

`quest_id: StringName`, `objective_id: StringName`, `amount: int`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Dictionary` | Advances quest progress and reports result. |

## Inputs

context with quest owner or event bus.

## Outputs

progress result dictionary.

## Side Effects

updates quest runtime state or emits event.

## Code Example

```gdscript
quest_progress_effect.apply(context)
```

## Validation

combat and pickup can both advance objectives.

## Common Mistakes

Do not hard-code story text in this effect.
