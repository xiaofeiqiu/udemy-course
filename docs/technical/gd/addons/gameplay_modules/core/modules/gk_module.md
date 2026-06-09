# gk_module.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/modules/gk_module.gd` |
| Class name | GKModule |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Part 3 module composition. |
| Implementation status | deferred candidate contract; do not freeze before Part 3 module composition. |

## Responsibility

Represent an optional module lifecycle when multiple modules need coordinated install/enable/disable behavior.

## Does Not Own

feature implementation details or global service lookup.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `module_id` | `StringName` | Stable module id. |
| `dependencies` | `PackedStringArray` | Other module ids this module expects. |
| `enabled` | `bool` | Whether the module is active. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None in first contract.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `install(context)` | `Dictionary` | `void` | Registers module dependencies/resources. |
| `enable()` | none | `void` | Enables module behavior. |
| `disable()` | none | `void` | Disables module behavior. |

## Inputs

module context.

## Outputs

lifecycle state.

## Side Effects

may register services or listeners in Part 3.

## Code Example

```gdscript
combat_module.install({"event_bus": event_bus})
combat_module.enable()
```

## Validation

only needed when Part 3 has real module composition pressure.

## Common Mistakes

Do not create empty module manager scripts for every module early.
