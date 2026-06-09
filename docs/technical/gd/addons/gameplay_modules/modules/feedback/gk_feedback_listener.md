# gk_feedback_listener.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/feedback/gk_feedback_listener.gd` |
| Class name | GKFeedbackListener |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Feedback module chapter. |
| Implementation status | candidate contract, not frozen; prototype feedback should start in `game/`. |

## Responsibility

Map gameplay events to UI, audio, and VFX feedback actions.

## Does Not Own

gameplay authority or event creation.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `event_bus_path` | `NodePath` | Event bus to bind to. |
| `event_map` | `Dictionary` | Maps event names to feedback entries. |

## Public Fields

None.

## Runtime Public State

None.

Event map schema:

```gdscript
{
    &"damage_applied": [
        {"type": "ui", "target": NodePath("DamageNumbers")},
        {"type": "audio", "id": &"hit"}
    ]
}
```

## Public Signals

None in the first contract.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `bind(bus)` | `GKEventBus` | `void` | Connects to event bus. |
| `handle_event(name, payload)` | `StringName`, `Dictionary` | `void` | Receives event and chooses feedback. |
| `play_feedback(entry)` | `Dictionary` | `void` | Plays configured feedback. |

## Inputs

event bus, event name, payload, feedback entries.

## Outputs

none.

## Side Effects

plays UI/audio/VFX.

## Code Example

```gdscript
feedback_listener.bind(event_bus)
```

## Validation

damage and pickup can trigger feedback without direct combat/UI references.

## Common Mistakes

Do not change gameplay state from feedback listeners.
