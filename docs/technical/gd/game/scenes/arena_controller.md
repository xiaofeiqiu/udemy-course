# arena_controller.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/scenes/arena_controller.gd` |
| Class name | none for first implementation; optional `ArenaController` later |
| Extends | `Node2D` |
| Extends contract | Godot built-in. |
| Introduced in | Chapter 1 or 2. |
| Implementation status | target contract. |

## Responsibility

Control the demo arena's spawns, bounds, and reset behavior.

## Does Not Own

reusable actor or module contracts.

## Exported Fields

`player_spawn: NodePath`, `enemy_spawns: Array[NodePath]`, `bounds: Rect2`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None in the first contract.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `spawn_player()` | none | `Node` | Spawns or positions the player. |
| `spawn_enemy()` | none | `Node` | Spawns a demo enemy. |
| `reset_arena()` | none | `void` | Returns arena to initial state. |

## Inputs

scene references and spawn points.

## Outputs

spawned nodes.

## Side Effects

modifies demo scene tree.

## Code Example

```gdscript
var player = arena.spawn_player()
```

## Validation

arena can reset without changing addon code.

## Common Mistakes

Do not put combat module rules in the arena controller.
