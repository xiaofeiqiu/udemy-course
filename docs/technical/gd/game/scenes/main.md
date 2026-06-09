# main.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/scenes/main.gd` |
| Class name | none for first implementation; optional `Main` later |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Chapter 1. |
| Implementation status | target contract. |

## Responsibility

Bootstrap the demo game scene and restart flow.

## Does Not Own

reusable module code, combat rules, or player input logic.

## Exported Fields

`player_scene: PackedScene`, `start_room: PackedScene`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None in the first contract.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `start_new_game()` | none | `void` | Starts the demo from the initial arena/room. |
| `restart_current_room()` | none | `void` | Resets the current demo room. |

## Inputs

configured scenes.

## Outputs

visible running demo.

## Side Effects

instantiates/clears demo nodes.

## Code Example

```gdscript
func _ready() -> void:
    start_new_game()
```

## Validation

pressing Play launches the main scene directly.

## Common Mistakes

Do not make `main.gd` a global service registry.
