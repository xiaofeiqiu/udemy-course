# chaser_enemy_definition.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://game/content/enemies/chaser_enemy_definition.gd` |
| Class name | optional `ChaserEnemyDefinition` for the demo project. |
| Extends | [`GKDefinition`](../../../addons/gameplay_modules/core/definitions/gk_definition.md) |
| Extends contract | [gk_definition.md](../../../addons/gameplay_modules/core/definitions/gk_definition.md) |
| Introduced in | Enemy content configuration after the first enemy works with direct exported fields. |
| Implementation status | demo-specific target contract; not an addon module. |

## Responsibility

Configure one concrete demo enemy's scene, movement, health, attack, and loot defaults.

## Does Not Own

reusable combat rules, enemy AI framework, behavior trees, or addon module boundaries.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `enemy_scene` | `PackedScene` | Scene instantiated for this enemy. |
| `max_health` | `int` | Health value copied into the enemy's health component. |
| `move_speed` | `float` | Movement speed copied into the enemy controller. |
| `attack_range` | `float` | Attack range copied into the enemy controller. |
| `attack_cooldown` | `float` | Attack cooldown copied into the enemy controller. |
| `contact_damage` | `int` | Early demo damage before reusable attack actions are introduced. |
| `loot_table` | `GKLootTableDefinition` | Optional loot table used on death. |

## Public Fields

None.

## Runtime Public State

None.

## Public Signals

None.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `instantiate_enemy()` | none | `Node` | Instantiates `enemy_scene`. |
| `apply_to_enemy(enemy)` | `Node` | `void` | Copies definition values into the spawned enemy scene. |
| `validate()` | none | `PackedStringArray` | Reports missing scene or invalid values. |

## Inputs

demo enemy Resource fields.

## Outputs

enemy node or validation errors.

## Side Effects

instantiates and configures a demo enemy scene.

## Code Example

```gdscript
var enemy = chaser_def.instantiate_enemy()
chaser_def.apply_to_enemy(enemy)
```

## Validation

changing the enemy definition changes spawned enemy health, speed, attack range, and loot without editing addon code.

## Common Mistakes

Do not move this file into `addons/gameplay_modules/`; concrete enemy tuning belongs to the demo game.
