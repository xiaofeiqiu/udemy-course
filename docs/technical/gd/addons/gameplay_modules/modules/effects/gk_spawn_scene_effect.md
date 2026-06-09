# gk_spawn_scene_effect.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/effects/gk_spawn_scene_effect.gd` |
| Class name | GKSpawnSceneEffect |
| Extends | [`GKEffect`](../../core/effects/gk_effect.md) |
| Extends contract | [gk_effect.md](../../core/effects/gk_effect.md) |
| Introduced in | Effect extraction after damage/heal, when pickups, projectiles, VFX, or rewards need scene spawning. |
| Implementation status | target contract; optional until a visible scene-spawn need exists. |

## Responsibility

Instantiate a configured scene at a context position or target parent as a reusable Effect.

## Does Not Own

projectile behavior, VFX timing, room loading, audio playback, or concrete scene art.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `scene` | `PackedScene` | Scene to instantiate. |
| `parent_path` | `NodePath` | Optional parent override. If empty, uses context target/source tree. |
| `use_context_position` | `bool` | Places spawned `Node2D` at `context.position` when possible. |
| `payload_key` | `StringName` | Optional result key used to return the spawned node. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `apply(context)` | `GKEffectContext` | `Dictionary` | Instantiates the scene, parents it, positions it, and returns the spawned node. |
| `preview(context)` | `GKEffectContext` | `Dictionary` | Reports whether the scene can spawn and which parent would receive it. |

## Inputs

effect context, scene Resource, optional parent path.

## Outputs

result dictionary such as `{ "spawned": Node, "success": bool }`.

## Side Effects

adds a new node to the scene tree.

## Code Example

```gdscript
var result = spawn_effect.apply(context)
var spawned = result.get("spawned")
```

## Validation

a pickup, projectile, temporary VFX, or reward scene can be spawned through the same Effect interface used by damage and healing.

## Common Mistakes

Do not use this effect for room transitions; `GKRoomRunService` owns room loading.
