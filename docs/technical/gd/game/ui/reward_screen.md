# reward_screen.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/ui/reward_screen.gd` |
| Class name | none for first implementation; optional `RewardScreen` later |
| Extends | `Control` |
| Extends contract | Godot built-in. |
| Introduced in | Room rewards chapter. |
| Implementation status | target contract, deferred. |

## Responsibility

Display run reward choices and pass the selected reward to run flow.

## Does Not Own

reward generation or run state rules.

## Exported Fields

`run_service_path: NodePath`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

`reward_selected(index)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `show_rewards(rewards)` | `Array[GKRewardDefinition]` | `void` | Displays reward choices. |
| `select_reward(index)` | `int` | `void` | Emits selection and/or calls run service. |

## Inputs

reward list and selected index.

## Outputs

selected reward signal.

## Side Effects

updates UI visibility and selection.

## Code Example

```gdscript
reward_screen.show_rewards(rewards)
```

## Validation

choosing a reward applies it without UI knowing reward internals.

## Common Mistakes

Do not generate rewards inside the UI.
