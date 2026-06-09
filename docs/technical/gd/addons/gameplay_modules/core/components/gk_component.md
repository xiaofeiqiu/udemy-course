# gk_component.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/core/components/gk_component.gd` |
| Class name | GKComponent |
| Extends | `Node` |
| Extends contract | Godot built-in. |
| Introduced in | after at least two reusable component candidates exist. |
| Implementation status | target contract. |

## Responsibility

Provide a small base lifecycle and stable id for Godot-style actor child components.

## Does Not Own

ECS storage, global entity queries, or gameplay-specific rules.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `component_id` | `StringName` | Stable id used by `GKActor.get_component()`, such as `&"health"` or `&"inventory"`. |
| `enabled` | `bool` | Whether the component should respond to gameplay calls. |
| `auto_register` | `bool` | Registers with the nearest parent `GKActor` during setup/ready when true. |

## Public Fields

None.

## Runtime Public State

| Field | Type | Purpose |
| --- | --- | --- |
| `actor` | `GKActor` | Owning actor assigned during setup. |

## Public Signals

`enabled_changed(value)`.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `setup(actor)` | `GKActor` | `void` | Assigns the owning actor. |
| `set_enabled(value)` | `bool` | `void` | Enables or disables component behavior. |
| `get_actor()` | none | `GKActor` or `null` | Returns the owner. |
| `get_component_id()` | none | `StringName` | Returns `component_id` or a class-specific fallback id. |
| `register_with_actor(actor)` | `GKActor` | `void` | Calls `actor.register_component(self)` and stores the owner. |

## Inputs

owning actor.

## Outputs

owner reference.

## Side Effects

updates enabled state and actor reference; may register this component with its owning actor.

## Code Example

```gdscript
component.component_id = &"health"
component.setup(actor)
actor.register_component(component)
```

## Validation

a health-like component can be attached under an actor and initialized without ECS machinery.

The recommended scene shape is:

```text
PlayerActor (GKActor)
  Health (GKHealthComponent, component_id=&"health")
  Abilities (GKAbilityComponent, component_id=&"abilities")
```

## Common Mistakes

Do not teach this as an ECS component.
