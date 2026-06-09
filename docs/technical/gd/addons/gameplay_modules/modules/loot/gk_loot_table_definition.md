# gk_loot_table_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/loot/gk_loot_table_definition.gd` |
| Class name | GKLootTableDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Loot tables chapter. |
| Implementation status | target contract. |

## Responsibility

Roll configured reward entries from a static Resource.

## Does Not Own

spawning pickups or applying rewards.

## Exported Fields

`entries: Array[GKLootTableEntry]`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `roll(rng)` | `RandomNumberGenerator` | `Array[GKRewardDefinition]` | Selects rewards. |
| `validate()` | none | `PackedStringArray` | Returns configuration errors. |

## Inputs

random source.

## Outputs

reward definitions.

## Side Effects

advances RNG state.

## Code Example

```gdscript
for reward in loot_table.roll(rng):
    reward.apply(context)
```

## Validation

changing Resource weights changes drop distribution.

## Common Mistakes

Do not use global random implicitly when a testable RNG is available.
