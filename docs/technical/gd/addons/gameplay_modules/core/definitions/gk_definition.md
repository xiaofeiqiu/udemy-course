# gk_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/definitions/gk_definition.gd` |
| Class name | GKDefinition |
| Extends | `Resource` |
| Extends contract | Godot built-in. |
| Introduced in | ability definition chapter. |
| Implementation status | target contract. |

## Responsibility

Provide shared metadata and validation for static Resource definitions.

## Does Not Own

runtime state or live gameplay execution.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `id` | `StringName` | Stable content id. |
| `display_name` | `String` | Name shown to the player. |
| `description` | `String` | Short UI/instructor-facing description. |
| `icon` | `Texture2D` | Optional UI icon. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `validate()` | none | `PackedStringArray` | Returns configuration errors. |
| `get_display_name()` | none | `String` | Returns display text with fallback to `id`. |

## Inputs

Inspector-configured Resource fields.

## Outputs

validation errors and display text.

## Side Effects

none.

## Code Example

```gdscript
var errors = ability_def.validate()
if errors.is_empty():
    label.text = ability_def.get_display_name()
```

## Validation

an ability or item Resource can report missing id/display data.

## Common Mistakes

Do not store cooldown runtime state in a Definition.
