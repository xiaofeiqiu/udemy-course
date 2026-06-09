# gk_definition_registry.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/definitions/gk_definition_registry.gd` |
| Class name | GKDefinitionRegistry |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Save/load or module composition chapter, after item/quest/room definitions exist. |
| Implementation status | deferred support contract; introduce only when save/restore needs id-to-Resource lookup. |

## Responsibility

Resolve stable definition ids to Resource definitions for save/load, inventory restore, quest restore, room loading, and debug validation.

## Does Not Own

editor tooling, a full content database UI, concrete story content, or runtime gameplay state.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `definitions` | `Array[GKDefinition]` | Definitions registered directly in the Inspector. |
| `resource_paths` | `PackedStringArray` | Optional `.tres` paths or folders loaded during setup. |
| `fail_on_duplicate_ids` | `bool` | Reports duplicate ids as validation errors when true. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `by_id` | `Dictionary` | `{ definition_id: GKDefinition }` registry built from exported definitions and resource paths. |

## Public Signals

`definition_registered(id, definition)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `register_definition(definition)` | `GKDefinition` | `bool` | Adds one definition by stable id. |
| `get_definition(id)` | `StringName` | `GKDefinition` or `null` | Resolves a definition id. |
| `has_definition(id)` | `StringName` | `bool` | Checks whether an id is known. |
| `load_resource_paths()` | none | `void` | Loads configured resources into `by_id`. |
| `validate()` | none | `PackedStringArray` | Reports missing ids, invalid definitions, and duplicates. |

## Inputs

definition Resources and resource paths.

## Outputs

definition references and validation errors.

## Side Effects

loads Resource files and builds an id lookup table.

## Code Example

```gdscript
var item_def = definition_registry.get_definition(&"potion")
inventory.load_state(save_data.inventory, definition_registry)
```

## Validation

inventory, quest, reward, and room save data can store ids and restore definitions without serializing Resource instances into JSON.

## Common Mistakes

Do not introduce this as a full database in Chapter 1; it exists to solve definition lookup after multiple Resource types exist.
