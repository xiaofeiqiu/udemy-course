# gk_actor.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/actors/gk_actor.gd` |
| Class name | GKActor |
| Extends | `Node2D` |
| Extends contract | Godot built-in. |
| Introduced in | after player and enemy both need shared actor identity. |
| Implementation status | target contract. |

## Responsibility

Provide a lightweight actor identity and deterministic component lookup point for gameplay modules.

## Does Not Own

movement input, enemy AI, health rules, action execution, or save/load.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `actor_id` | `StringName` | Stable runtime/content id for this actor. |
| `team` | `StringName` | Team/faction tag used by combat checks. |
| `display_name` | `String` | Human-readable name for UI/debug output. |
| `auto_collect_child_components` | `bool` | Registers child `GKComponent` nodes during `_ready()` when true. |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `components` | `Dictionary` | `{ component_id: GKComponent }` lookup table. |

## Runtime Public State

None.

## Public Signals

`component_registered(component_id, component)`, `component_unregistered(component_id)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `register_component(component)` | `GKComponent` | `void` | Adds a component to the actor lookup table. |
| `unregister_component(component)` | `GKComponent` | `void` | Removes a component from the actor lookup table. |
| `get_component(component_id)` | `StringName` | `GKComponent` or `null` | Finds a component by stable id. |
| `has_component(component_id)` | `StringName` | `bool` | Checks whether a component exists. |
| `collect_child_components()` | none | `void` | Registers direct child `GKComponent` nodes in scene-tree order. |

## Inputs

child components, action/effect contexts.

## Outputs

component references and identity data.

## Side Effects

stores registered component references and emits component registration signals.

## Code Example

```gdscript
var health = actor.get_component(&"health")
if health:
    health.apply_damage(10, attacker, {})
```

## Validation

player and enemy can both expose health through the same actor lookup, and duplicate `component_id` values produce a clear error in validation/debug output.

## Common Mistakes

Do not turn `GKActor` into a large inheritance framework, and do not search the whole scene tree for components.
