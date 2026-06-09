# gk_quest_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/quest/gk_quest_definition.gd` |
| Class name | GKQuestDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Quests chapter. |
| Implementation status | target contract. |

## Responsibility

Configure static quest objectives and rewards.

## Does Not Own

runtime progress, UI layout, or story dialogue.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `objectives` | `Array[GKQuestObjectiveDefinition]` | Objective definitions used to build runtime progress. |
| `rewards` | `Array[GKRewardDefinition]` | Rewards applied when the quest completes. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `create_runtime_state()` | none | `Dictionary` | Creates initial progress state. |
| `validate()` | none | `PackedStringArray` | Returns configuration errors. |

## Inputs

static Resource fields.

## Outputs

runtime state or validation errors.

## Side Effects

none.

## Code Example

```gdscript
var state = quest_def.create_runtime_state()
```

## Validation

a quest Resource can define multiple objectives without runtime state.

Quest runtime save data should reference this definition by inherited `id`.

## Common Mistakes

Do not mutate the Resource to track progress.
