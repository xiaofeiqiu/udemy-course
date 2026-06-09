# gk_room_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/room_run/gk_room_definition.gd` |
| Class name | GKRoomDefinition |
| Extends | [`GKDefinition`](../../core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../core/definitions/gk_definition.md) |
| Introduced in | Rooms chapter. |
| Implementation status | target contract. |

## Responsibility

Configure a room scene, reward table, and optional next-room choices.

## Does Not Own

runtime run state, room clear detection, or procedural map generation.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `scene` | `PackedScene` | Room scene to instantiate. |
| `reward_table` | `GKLootTableDefinition` | Rewards offered when the room is cleared. |
| `next_rooms` | `Array[GKRoomDefinition]` | Optional explicit next-room choices for a small teaching run. |
| `difficulty` | `int` | Lightweight teaching value for sorting or filtering rooms. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `instantiate_room()` | none | `Node` | Instantiates the configured room scene. |
| `roll_rewards(rng)` | `RandomNumberGenerator` | `Array[GKRewardDefinition]` | Rolls reward choices from the configured reward table. |
| `validate()` | none | `PackedStringArray` | Returns configuration errors. |

## Inputs

Resource fields.

## Outputs

room node, reward options, or validation errors.

## Side Effects

instantiates a scene when requested; rolling rewards may advance the provided RNG.

## Code Example

```gdscript
var room = room_def.instantiate_room()
var rewards = room_def.roll_rewards(rng)
```

## Validation

changing the room definition swaps the loaded room scene and reward set without editing `GKRoomRunService`.

## Common Mistakes

Do not store current room clear state in the definition.
