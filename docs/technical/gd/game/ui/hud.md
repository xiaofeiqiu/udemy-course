# hud.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/ui/hud.gd` |
| Class name | none for first implementation; optional `HUD` later |
| Extends | `CanvasLayer` |
| Extends contract | Godot built-in. |
| Introduced in | Feedback chapter. |
| Implementation status | target contract. |

## Responsibility

Display demo player status and gameplay feedback.

## Does Not Own

gameplay authority or reusable feedback mapping.

## Exported Fields

`player_path: NodePath`, `event_bus_path: NodePath`.

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `bind_player(actor)` | `Node` | `void` | Connects HUD to player state. |
| `on_health_changed(...)` | signal args | `void` | Updates health display. |
| `on_gameplay_event(...)` | event args | `void` | Updates feedback display. |

## Inputs

player state and events.

## Outputs

visible UI updates.

## Side Effects

changes UI controls.

## Code Example

```gdscript
hud.bind_player(player)
```

## Validation

health or pickup feedback appears without combat code referencing HUD.

## Common Mistakes

Do not let HUD change health or inventory state.
