# gk_loot_dropper_component.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/loot/gk_loot_dropper_component.gd` |
| Class name | GKLootDropperComponent |
| Extends | [`GKComponent`](../../core/components/gk_component.md) |
| Extends contract | [gk_component.md](../../core/components/gk_component.md) |
| Introduced in | Loot drops chapter. |
| Implementation status | target contract. |

## Responsibility

Roll a loot table when triggered and spawn/apply rewards.

## Does Not Own

enemy AI, death rules, or reward definitions.

## Exported Fields

`loot_table: GKLootTableDefinition`, `drop_on_death: bool`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

`loot_dropped(rewards)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `drop_loot(context)` | `GKEffectContext` | `Array` | Rolls and applies/spawns rewards. |

## Inputs

context with source/target/position.

## Outputs

rewards or effect results.

## Side Effects

may spawn pickup scenes or emit event.

## Code Example

```gdscript
loot_dropper.drop_loot(GKEffectContext.from(enemy, player, {}))
```

## Validation

enemy death can trigger drops without enemy code knowing item details.

## Common Mistakes

Do not put weighted roll rules in enemy scripts.
