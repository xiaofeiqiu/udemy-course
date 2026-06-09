# gk_quest_component.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/quest/gk_quest_component.gd` |
| Class name | GKQuestComponent |
| Extends | [`GKComponent`](../../core/components/gk_component.md) |
| Extends contract | [gk_component.md](../../core/components/gk_component.md) |
| Introduced in | Quest runtime chapter. |
| Implementation status | target contract. |

## Responsibility

Track active quest progress, completion, and serializable quest runtime state.

## Does Not Own

quest definitions, event dispatch, Resource loading, or HUD layout.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `event_bus_path` | `NodePath` | Optional event bus to bind after the feedback/event chapter. |
| `auto_bind_event_bus` | `bool` | When true, connects `GKEventBus.gameplay_event` to `handle_event(name, payload)` during setup. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Schema |
| --- | --- | --- |
| `active_quests` | `Dictionary` | Runtime map `{ quest_id: { "definition": GKQuestDefinition, "objectives": Dictionary } }`. Save data must store quest ids and objective counts. |
| `completed_quests` | `Dictionary` | `{ quest_id: true }` |

## Public Signals

`quest_started(id)`, `quest_progress_changed(id)`, `quest_completed(id)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `start_quest(def)` | `GKQuestDefinition` | `bool` | Starts a quest. |
| `handle_event(name, payload)` | `StringName`, `Dictionary` | `void` | Advances matching objectives. |
| `get_progress(id)` | `StringName` | `Dictionary` | Returns runtime progress. |
| `save_state()` | none | `Dictionary` | Serializes quest ids and objective progress. |
| `load_state(data, resolver := null)` | `Dictionary`, `GKDefinitionRegistry` or `null` | `void` | Restores quest definitions and progress from ids. |
| `bind_event_bus(bus)` | `GKEventBus` | `void` | Connects gameplay events to quest progress handling. |

## Inputs

quest definition and gameplay events.

## Outputs

progress state, signals, and serializable state.

## Side Effects

updates active/completed quest dictionaries; emits quest signals; may bind to a gameplay event bus; may emit `QUEST_PROGRESS` through an event bus when configured.

## Code Example

```gdscript
quests.start_quest(slay_slimes)
quests.handle_event(GKGameplayEvents.ACTOR_DIED, {"actor": slime_actor, "amount": 1})
```

## Validation

combat and pickup events can both update quests.

Quest save data should contain quest ids and objective counts, not direct `GKQuestDefinition` Resource instances.

If this component is saved through `GKSaveService`, either add a stable `get_save_id()` or wrap it with `GKSaveableAdapter`; `load_state` should accept the optional resolver passed by the save service.

In the teaching project, the event bus connection should be visible in the scene or setup code. Do not rely on a hidden autoload connection.

## Common Mistakes

Do not make the quest component play UI animations directly.
