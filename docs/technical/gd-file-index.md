# `.gd` File Index

This index lists planned Godot scripts and their matching technical documentation.

These are target contracts, not Chapter 1 implementation requirements.

## Core

| Godot Script | Documentation | Introduced |
| --- | --- | --- |
| `res://addons/gameplay_modules/core/actors/gk_actor.gd` | [gk_actor.md](gd/addons/gameplay_modules/core/actors/gk_actor.md) | After actor reuse pressure appears |
| `res://addons/gameplay_modules/core/components/gk_component.gd` | [gk_component.md](gd/addons/gameplay_modules/core/components/gk_component.md) | After multiple component needs exist |
| `res://addons/gameplay_modules/core/definitions/gk_definition.gd` | [gk_definition.md](gd/addons/gameplay_modules/core/definitions/gk_definition.md) | Ability definition chapter |
| `res://addons/gameplay_modules/core/definitions/gk_definition_registry.gd` | [gk_definition_registry.md](gd/addons/gameplay_modules/core/definitions/gk_definition_registry.md) | Save/load or module composition |
| `res://addons/gameplay_modules/core/actions/gk_action.gd` | [gk_action.md](gd/addons/gameplay_modules/core/actions/gk_action.md) | Action Runner chapter |
| `res://addons/gameplay_modules/core/actions/gk_action_runner.gd` | [gk_action_runner.md](gd/addons/gameplay_modules/core/actions/gk_action_runner.md) | Action Runner chapter |
| `res://addons/gameplay_modules/core/state_machine/gk_state_machine.gd` | [gk_state_machine.md](gd/addons/gameplay_modules/core/state_machine/gk_state_machine.md) | After player and enemy duplicate a flat transition shape |
| `res://addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.gd` | [gk_hierarchical_state_machine.md](gd/addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.md) | After flat FSM grows repeated parent behavior |
| `res://addons/gameplay_modules/core/effects/gk_effect.gd` | [gk_effect.md](gd/addons/gameplay_modules/core/effects/gk_effect.md) | Effect extraction chapter |
| `res://addons/gameplay_modules/core/effects/gk_effect_context.gd` | [gk_effect_context.md](gd/addons/gameplay_modules/core/effects/gk_effect_context.md) | Effect extraction chapter |
| `res://addons/gameplay_modules/core/events/gk_event_bus.gd` | [gk_event_bus.md](gd/addons/gameplay_modules/core/events/gk_event_bus.md) | Feedback module chapter |
| `res://addons/gameplay_modules/core/events/gk_gameplay_events.gd` | [gk_gameplay_events.md](gd/addons/gameplay_modules/core/events/gk_gameplay_events.md) | Feedback module chapter |
| `res://addons/gameplay_modules/core/modules/gk_module.gd` | [gk_module.md](gd/addons/gameplay_modules/core/modules/gk_module.md) | Part 3 module composition |
| `res://addons/gameplay_modules/services/gk_service.gd` | [gk_service.md](gd/addons/gameplay_modules/services/gk_service.md) | Part 3 services |

## Modules

| Godot Script | Documentation | Introduced |
| --- | --- | --- |
| `res://addons/gameplay_modules/modules/combat/gk_health_component.gd` | [gk_health_component.md](gd/addons/gameplay_modules/modules/combat/gk_health_component.md) | Combat cleanup |
| `res://addons/gameplay_modules/modules/combat/gk_hitbox2d.gd` | [gk_hitbox2d.md](gd/addons/gameplay_modules/modules/combat/gk_hitbox2d.md) | Player attack |
| `res://addons/gameplay_modules/modules/combat/gk_hurtbox2d.gd` | [gk_hurtbox2d.md](gd/addons/gameplay_modules/modules/combat/gk_hurtbox2d.md) | Player attack |
| `res://addons/gameplay_modules/modules/ability/gk_ability_definition.gd` | [gk_ability_definition.md](gd/addons/gameplay_modules/modules/ability/gk_ability_definition.md) | Ability definitions |
| `res://addons/gameplay_modules/modules/ability/gk_ability_component.gd` | [gk_ability_component.md](gd/addons/gameplay_modules/modules/ability/gk_ability_component.md) | Ability use |
| `res://addons/gameplay_modules/modules/effects/gk_damage_effect.gd` | [gk_damage_effect.md](gd/addons/gameplay_modules/modules/effects/gk_damage_effect.md) | Effect extraction |
| `res://addons/gameplay_modules/modules/effects/gk_heal_effect.gd` | [gk_heal_effect.md](gd/addons/gameplay_modules/modules/effects/gk_heal_effect.md) | Effect extraction |
| `res://addons/gameplay_modules/modules/effects/gk_give_item_effect.gd` | [gk_give_item_effect.md](gd/addons/gameplay_modules/modules/effects/gk_give_item_effect.md) | Inventory effects |
| `res://addons/gameplay_modules/modules/effects/gk_quest_progress_effect.gd` | [gk_quest_progress_effect.md](gd/addons/gameplay_modules/modules/effects/gk_quest_progress_effect.md) | Quest effects |
| `res://addons/gameplay_modules/modules/effects/gk_spawn_scene_effect.gd` | [gk_spawn_scene_effect.md](gd/addons/gameplay_modules/modules/effects/gk_spawn_scene_effect.md) | Scene spawning effects |
| `res://addons/gameplay_modules/modules/inventory/gk_item_definition.gd` | [gk_item_definition.md](gd/addons/gameplay_modules/modules/inventory/gk_item_definition.md) | Items |
| `res://addons/gameplay_modules/modules/inventory/gk_inventory_component.gd` | [gk_inventory_component.md](gd/addons/gameplay_modules/modules/inventory/gk_inventory_component.md) | Inventory |
| `res://addons/gameplay_modules/modules/inventory/gk_pickup2d.gd` | [gk_pickup2d.md](gd/addons/gameplay_modules/modules/inventory/gk_pickup2d.md) | Pickups |
| `res://addons/gameplay_modules/modules/loot/gk_reward_definition.gd` | [gk_reward_definition.md](gd/addons/gameplay_modules/modules/loot/gk_reward_definition.md) | Rewards |
| `res://addons/gameplay_modules/modules/loot/gk_loot_table_entry.gd` | [gk_loot_table_entry.md](gd/addons/gameplay_modules/modules/loot/gk_loot_table_entry.md) | Loot tables |
| `res://addons/gameplay_modules/modules/loot/gk_loot_table_definition.gd` | [gk_loot_table_definition.md](gd/addons/gameplay_modules/modules/loot/gk_loot_table_definition.md) | Loot tables |
| `res://addons/gameplay_modules/modules/loot/gk_loot_dropper_component.gd` | [gk_loot_dropper_component.md](gd/addons/gameplay_modules/modules/loot/gk_loot_dropper_component.md) | Loot drops |
| `res://addons/gameplay_modules/modules/quest/gk_quest_objective_definition.gd` | [gk_quest_objective_definition.md](gd/addons/gameplay_modules/modules/quest/gk_quest_objective_definition.md) | Quests |
| `res://addons/gameplay_modules/modules/quest/gk_quest_definition.gd` | [gk_quest_definition.md](gd/addons/gameplay_modules/modules/quest/gk_quest_definition.md) | Quests |
| `res://addons/gameplay_modules/modules/quest/gk_quest_component.gd` | [gk_quest_component.md](gd/addons/gameplay_modules/modules/quest/gk_quest_component.md) | Quest runtime |
| `res://addons/gameplay_modules/modules/feedback/gk_feedback_listener.gd` | [gk_feedback_listener.md](gd/addons/gameplay_modules/modules/feedback/gk_feedback_listener.md) | Feedback |
| `res://addons/gameplay_modules/modules/save/gk_saveable_adapter.gd` | [gk_saveable_adapter.md](gd/addons/gameplay_modules/modules/save/gk_saveable_adapter.md) | Save/load |
| `res://addons/gameplay_modules/modules/save/gk_save_service.gd` | [gk_save_service.md](gd/addons/gameplay_modules/modules/save/gk_save_service.md) | Save/load |
| `res://addons/gameplay_modules/modules/room_run/gk_room_definition.gd` | [gk_room_definition.md](gd/addons/gameplay_modules/modules/room_run/gk_room_definition.md) | Rooms |
| `res://addons/gameplay_modules/modules/room_run/gk_run_state.gd` | [gk_run_state.md](gd/addons/gameplay_modules/modules/room_run/gk_run_state.md) | Run state |
| `res://addons/gameplay_modules/modules/room_run/gk_room_run_service.gd` | [gk_room_run_service.md](gd/addons/gameplay_modules/modules/room_run/gk_room_run_service.md) | Room run |

## Demo Game

| Godot Script | Documentation | Introduced |
| --- | --- | --- |
| `res://game/scenes/main.gd` | [main.md](gd/game/scenes/main.md) | Chapter 1 |
| `res://game/scenes/arena_controller.gd` | [arena_controller.md](gd/game/scenes/arena_controller.md) | Chapter 1 or 2 |
| `res://game/abilities/melee_attack_action.gd` | [melee_attack_action.md](gd/game/abilities/melee_attack_action.md) | Player attack |
| `res://game/abilities/dash_action.gd` | [dash_action.md](gd/game/abilities/dash_action.md) | Ability reuse proof |
| `res://game/actors/player/player_controller.gd` | [player_controller.md](gd/game/actors/player/player_controller.md) | Chapter 2 |
| `res://game/actors/enemies/chaser_enemy_controller.gd` | [chaser_enemy_controller.md](gd/game/actors/enemies/chaser_enemy_controller.md) | Enemy chapter |
| `res://game/content/enemies/chaser_enemy_definition.gd` | [chaser_enemy_definition.md](gd/game/content/enemies/chaser_enemy_definition.md) | Enemy content configuration |
| `res://game/ui/hud.gd` | [hud.md](gd/game/ui/hud.md) | Feedback chapter |
| `res://game/ui/reward_screen.gd` | [reward_screen.md](gd/game/ui/reward_screen.md) | Room rewards |

## Deferred Files

Do not document or implement these in the first technical pass:

These are deferred reusable addon candidates. They are different from demo-specific scripts such as `res://game/abilities/dash_action.gd`.

```text
gk_stats_component.gd
gk_status_effect_component.gd
gk_equipment_component.gd
gk_affix_definition.gd
gk_shop_service.gd
gk_behavior_tree.gd
gk_projectile_action.gd
gk_dash_action.gd
gk_combo_action.gd
gk_content_database.gd
gk_service_locator.gd
gk_editor_plugin.gd
gk_room_graph_definition.gd
gk_procedural_map_generator.gd
gk_save_slot_ui.gd
gk_combat_module.gd
gk_ability_module.gd
```
