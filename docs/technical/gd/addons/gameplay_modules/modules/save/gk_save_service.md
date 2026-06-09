# gk_save_service.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/save/gk_save_service.gd` |
| Class name | GKSaveService |
| Extends | [`GKService`](../../services/gk_service.md) |
| Extends contract | [gk_service.md](../../services/gk_service.md) |
| Introduced in | Save/load chapter. |
| Implementation status | deferred candidate contract; saveable discovery/registration must be proven before freezing. |

## Responsibility

Collect saveable state, write save data, read save data, and restore saveables in a deterministic order.

## Does Not Own

gameplay state internals, content-specific payloads, or save-slot UI polish.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `save_path` | `String` | Save file path. |
| `saveable_group` | `StringName` | Group used to discover saveable nodes. |
| `schema_version` | `int` | Save payload schema version for course migrations. |
| `definition_registry_path` | `NodePath` | Optional registry used by saveables that restore definitions from ids. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `registered_saveables` | `Array[Node]` | Explicitly registered nodes/adapters that expose `get_save_id`, `save_state`, and `load_state(state, resolver := null)`. Gameplay components without `get_save_id` must be wrapped by `GKSaveableAdapter`. |

## Public Signals

`save_completed(path)`, `load_completed(path)`, `save_failed(path, reason)`, `load_failed(path, reason)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `save_game()` | none | `bool` | Writes saved state to disk. |
| `load_game()` | none | `Dictionary` | Reads save data. |
| `register_saveable(saveable)` | `Node` | `void` | Registers one node or adapter that implements `get_save_id`, `save_state`, and `load_state(state, resolver := null)`. |
| `unregister_saveable(saveable)` | `Node` | `void` | Removes one saveable node or adapter. |
| `save_state()` | none | `Dictionary` | Collects all saveable data without writing a file. |
| `load_state(data)` | `Dictionary` | `void` | Loads save data into saveable objects. |
| `get_ordered_saveables()` | none | `Array[Node]` | Returns discovered/registered saveables sorted by `restore_order`. |

## Inputs

save file path and save data.

## Outputs

success flag, loaded data, or ordered saveable list.

## Side Effects

performs file IO, emits save/load signals, and restores state through stable saveable ids.

## Code Example

```gdscript
save_service.save_path = "user://save.json"
if save_service.save_game():
    print("saved")
```

## Validation

combat, inventory, quest, and run state can be saved and restored through either group discovery or explicit registration, with dependencies handled by `restore_order`, without requiring multiple inheritance.

## Common Mistakes

Do not let SaveService know concrete quest or item story content, and do not require every saved component to implement `get_save_id()` directly when `GKSaveableAdapter` can supply the stable id.
