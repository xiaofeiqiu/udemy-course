# gk_saveable_adapter.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/save/gk_saveable_adapter.gd` |
| Class name | GKSaveableAdapter |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | Save/load chapter. |
| Implementation status | target contract, deferred. |

## Responsibility

Provide an optional adapter node for objects that expose state but do not implement the full save contract directly.

## Does Not Own

file IO, save-slot UI, component inheritance, or knowledge of other saveable internals.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `save_id` | `StringName` | Stable id used as the save-data key when the target does not provide one. |
| `restore_order` | `int` | Lower values restore first when state dependencies exist. |
| `target_path` | `NodePath` | Optional node whose state this adapter saves/loads. Empty means the parent node. |
| `auto_register` | `bool` | Adds this adapter to the saveable group during setup. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `get_save_id()` | none | `StringName` | Returns configured id with a safe fallback when allowed. |
| `get_restore_order()` | none | `int` | Returns the configured restore order for `GKSaveService` sorting. |
| `save_state()` | none | `Dictionary` | Returns save data from the target or this component. |
| `load_state(state, resolver := null)` | `Dictionary`, `GKDefinitionRegistry` or `null` | `void` | Restores target or local state, passing a definition resolver when needed. |

## Inputs

save state dictionary and optional definition resolver.

## Outputs

stable save id and captured state.

## Side Effects

may register with `GKSaveService` or a saveable group; delegates save/load state calls to its target when possible.

## Code Example

```gdscript
var state = saveable_adapter.save_state()
save_data[saveable_adapter.get_save_id()] = state
```

## Validation

inventory, quest, health, and nodes that own run state can either implement `save_state/load_state/get_save_id` directly or expose `save_state/load_state(state, resolver := null)` and use this adapter with unique ids.

## Common Mistakes

Do not perform file writes from saveable adapters, do not force saved objects to inherit this class, and do not generate random `save_id` values at runtime.
