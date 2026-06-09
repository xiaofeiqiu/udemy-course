# gk_loot_table_entry.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/loot/gk_loot_table_entry.gd` |
| Class name | GKLootTableEntry |
| Extends | `Resource` |
| Extends contract | Godot built-in. |
| Introduced in | Loot tables chapter. |
| Implementation status | target contract. |

## Responsibility

Pair one reward with a loot-table-local weight.

## Does Not Own

reward application or random selection.

## Exported Fields

| Field | Type | Purpose | Introduced in |
| --- | --- | --- | --- |
| `reward` | `GKRewardDefinition` | Reward selected by this entry. | Loot tables |
| `weight` | `float` | Relative weight inside this loot table only. | Loot tables |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose | Introduced in |
| --- | --- | --- | --- | --- |
| `validate()` | none | `PackedStringArray` | Returns missing reward or invalid weight errors. | Loot tables |

## Inputs

configured reward and weight.

## Outputs

validation errors.

## Side Effects

none.

## Code Example

```gdscript
var entry = GKLootTableEntry.new()
entry.reward = potion_reward
entry.weight = 2.0
```

## Validation

the same reward can have different weights in different loot tables.

## Common Mistakes

Do not put global reward weight on `GKRewardDefinition`.
