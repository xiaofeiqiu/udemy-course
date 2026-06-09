# gk_room_run_service.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/room_run/gk_room_run_service.gd` |
| Class name | GKRoomRunService |
| Extends | [`GKService`](../../services/gk_service.md) |
| Extends contract | [gk_service.md](../../services/gk_service.md) |
| Introduced in | Room run chapter. |
| Implementation status | deferred candidate contract; room parent and reward target rules must be proven before freezing. |

## Responsibility

Coordinate run start/end, room loading, room completion, reward offering, and reward choice.

## Does Not Own

room art/layout, enemy spawning inside a room, save-slot UI, or large procedural map generation.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `available_rooms` | `Array[GKRoomDefinition]` | Rooms available for the run. |
| `room_parent_path` | `NodePath` | Node that receives instantiated room scenes. |
| `reward_target_path` | `NodePath` | Actor/context target used when applying selected rewards. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `current_state` | `GKRunState` | Active run state. |
| `current_room_node` | `Node` | Instantiated active room node. |
| `pending_rewards` | `Array[GKRewardDefinition]` | Reward choices waiting for player selection. |

## Public Signals

`run_started(run_id)`, `room_loaded(room_id)`, `room_completed(room_id)`, `rewards_offered(rewards)`, `reward_chosen(reward_id)`, `run_finished(result)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `start_run()` | none | `void` | Creates a new run state. |
| `load_room(def)` | `GKRoomDefinition` | `Node` | Instantiates and activates a room. |
| `complete_room()` | none | `Array` | Marks room complete and returns rewards. |
| `offer_rewards(rewards)` | `Array[GKRewardDefinition]` | `void` | Stores pending rewards and emits reward UI signal. |
| `choose_reward(reward)` | `GKRewardDefinition` | `void` | Applies selected reward. |
| `finish_run(result)` | `StringName` | `void` | Ends the current run as win, loss, or abandoned. |
| `save_state()` | none | `Dictionary` | Serializes the active run state and pending reward ids. |
| `load_state(data, resolver := null)` | `Dictionary`, `GKDefinitionRegistry` or `null` | `void` | Restores active run state and reloads the active room when the course persists active runs. |

## Inputs

room definitions and reward choice.

## Outputs

room node, reward options, and run lifecycle signals.

## Side Effects

loads/unloads room nodes, updates run state, emits room/reward events, and applies selected rewards.

## Code Example

```gdscript
room_run.start_run()
room_run.load_room(first_room)
```

## Validation

room clear can produce reward choices, reward selection can apply effects, and the next room can load without losing run state.

If active runs are persisted through `GKSaveService`, this service either needs a stable `get_save_id()` or a `GKSaveableAdapter`; `GKRunState` alone is `RefCounted` and is not discovered as a saveable node.

## Common Mistakes

Do not build procedural graph generation in the first version.
