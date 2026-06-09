# gk_reward_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/loot/gk_reward_definition.gd` |
| Class name | GKRewardDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Rewards chapter. |
| Implementation status | target contract. |

## Responsibility

Configure a reusable reward made of effects.

## Does Not Own

inventory storage, room flow, or enemy death logic.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `effects` | `Array[GKEffect]` | Effects applied when this reward is selected. Uses inherited `id` as the stable reward id. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Array` | Applies all reward effects. |

## Inputs

reward context.

## Outputs

effect result list.

## Side Effects

depends on configured effects.

## Code Example

```gdscript
reward.apply(GKEffectContext.from(room, player, {}))
```

## Validation

enemy drops and room rewards can share reward definitions; table-specific weight lives in `GKLootTableEntry`.

Reward selection and save data should refer to the inherited `GKDefinition.id`; do not add a second `reward_id`.

## Common Mistakes

Do not put random selection logic or loot-table-local weight in a single reward.
