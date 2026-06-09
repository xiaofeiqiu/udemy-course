# gk_event_bus.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/events/gk_event_bus.gd` |
| Class name | GKEventBus |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Feedback module chapter. |
| Implementation status | target contract. |

## Responsibility

Broadcast gameplay events to feedback, UI, audio, VFX, and quest listeners.

## Does Not Own

gameplay authority or business rules.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `debug_enabled` | `bool` | Prints emitted events when teaching/debugging. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

| Signal | Payload | Purpose |
| --- | --- | --- |
| `gameplay_event(name, payload)` | `StringName`, `Dictionary` | Notifies listeners of gameplay events. |

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `emit_event(name, payload)` | `StringName`, `Dictionary` | `void` | Emits `gameplay_event`. |

## Inputs

event name and payload.

## Outputs

signal emission.

## Side Effects

notifies all connected listeners.

Event payload schema: event names and required payload keys are defined in [gk_gameplay_events.md](gk_gameplay_events.md).

## Code Example

```gdscript
event_bus.emit_event(&"damage_applied", {"target": target, "amount": 10})
```

## Validation

HUD and VFX can react to damage without being referenced by combat code.

## Common Mistakes

Do not introduce this before multiple feedback listeners exist.
