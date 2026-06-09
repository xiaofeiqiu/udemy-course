# gk_service.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/services/gk_service.gd` |
| Class name | GKService |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Part 3 services. |
| Implementation status | deferred candidate contract; do not freeze before Part 3 services. |

## Responsibility

Provide a small lifecycle base for cross-module coordination services.

## Does Not Own

service locator, unrelated globals, or demo-specific bootstrapping.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `service_id` | `StringName` | Stable service id. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `is_ready` | `bool` | Whether setup completed. |

## Public Signals

None in the base contract.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `setup(context)` | `Dictionary` | `void` | Initializes the service. |
| `shutdown()` | none | `void` | Tears down the service. |

## Inputs

setup context.

## Outputs

ready state.

## Side Effects

service-specific registration or cleanup.

## Code Example

```gdscript
save_service.setup({"save_path": "user://save.json"})
```

## Validation

a save or room-run service can be started without scene-path coupling.

## Common Mistakes

Do not use this as an early service locator.
