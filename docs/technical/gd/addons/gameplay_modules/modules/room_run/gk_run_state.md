# gk_run_state.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/room_run/gk_run_state.gd` |
| Class name | GKRunState |
| Extends | `RefCounted` |
| Extends contract | Godot built-in. |
| Introduced in | Run state chapter. |
| Implementation status | target runtime object contract; not a Resource definition. |

## Responsibility

Track one roguelite run's temporary runtime state separately from permanent profile/save state.

## Does Not Own

room scene loading, reward application, permanent inventory, or static room definitions.

## Exported Fields

None.

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `run_id` | `StringName` | Current run id. |
| `current_room_id` | `StringName` | Active room id. |
| `cleared_room_ids` | `PackedStringArray` | Rooms cleared during this run. |
| `temporary_rewards` | `Array[GKRewardDefinition]` | Rewards/upgrades active only for this run. |
| `pending_reward_ids` | `PackedStringArray` | Reward choices offered but not selected. |

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `start()` | none | `void` | Initializes run state. |
| `enter_room(room_id)` | `StringName` | `void` | Sets the active room. |
| `clear_room()` | none | `void` | Marks current room clear. |
| `add_reward(reward)` | `GKRewardDefinition` | `void` | Records a temporary run reward. |
| `reset()` | none | `void` | Clears temporary run progress. |
| `save_state()` | none | `Dictionary` | Serializes run state. |
| `load_state(data, resolver := null)` | `Dictionary`, `GKDefinitionRegistry` or `null` | `void` | Restores run state from save data when the course chooses to persist active runs. |

## Inputs

runtime events.

## Outputs

serializable state and current run ids.

## Side Effects

changes run progress and temporary reward state.

## Code Example

```gdscript
run_state.start()
run_state.enter_room(&"arena_01")
run_state.clear_room()
```

## Validation

starting a new run resets temporary rewards but not permanent profile data.

Restoring a saved run should restore ids and state only; `GKRoomRunService` remains responsible for loading actual room scenes.

## Common Mistakes

Do not use Resource definitions as mutable run state.
