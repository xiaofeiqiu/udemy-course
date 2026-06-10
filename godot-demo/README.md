# RPG Kit Dry-Run Demo

This is a small Godot 4 feasibility prototype for the course plan. It lives
inside `udemy-course/` because the expected sibling project `../rpg-kit/` is
outside the current writable workspace.

The prototype is intentionally compact. It now proves two things:

1. The course can produce a playable Action RPG slice.
2. The slice can be driven through a small reusable gameplay kit instead of
   hard-coding combat, ability, effect, loot, quest, and save results in the
   scene script.

## Run

```sh
make demo-run
```

The default Godot executable is:

```text
/Applications/Godot.app/Contents/MacOS/Godot
```

Override it when needed:

```sh
make demo-run GODOT=/path/to/Godot
```

## Smoke Check

```sh
make demo-check
```

The dry run starts the main scene headlessly and verifies:

```text
movement
quest accept
village exit
melee damage
skill damage
enemy death
quest combat progress
loot pickup
quest pickup progress
village return
quest reward
shop purchase
weapon upgrade
healing
player death
save/load
background music configuration
kit action runner usage
kit damage/heal/quest effects
kit reward/loot usage
```

## Manual Controls

```text
WASD / arrows  move
E              interact, enter/exit, talk, pickup
J              melee attack
K              spark skill
H              use potion
B              buy potion near shop
U              buy weapon upgrade near shop
F5             save
F9             load
R              restart
```

## Implemented Course Proof

Reusable module code lives under `addons/gameplay_modules/`:

```text
core/actors/gk_actor.gd
core/actions/gk_action.gd
core/actions/gk_action_runner.gd
core/effects/gk_effect.gd
core/effects/gk_effect_context.gd
core/events/gk_event_bus.gd
ability/gk_ability_definition.gd
ability/gk_ability_component.gd
combat/gk_health_component.gd
effects/gk_damage_effect.gd
effects/gk_heal_effect.gd
effects/gk_give_item_effect.gd
effects/gk_quest_progress_effect.gd
inventory/gk_inventory_component.gd
loot/gk_loot_table_definition.gd
loot/gk_reward_definition.gd
quest/gk_quest_definition.gd
quest/gk_quest_objective_definition.gd
quest/gk_quest_component.gd
save/gk_save_service.gd
```

Demo-specific gameplay lives under `game/`:

```text
game/scenes/main.gd
game/actors/player/player_controller.gd
game/actors/enemies/chaser_enemy_controller.gd
game/ui/hud.gd
```

The demo scene still owns demo-specific work: target selection, room switching,
projectile travel, shop proximity, drawing, and input bindings. Gameplay
results run through kit definitions/actions/effects/rewards:

```text
melee damage       -> GKAbilityComponent -> GKActionRunner -> GKDamageEffect
spark damage       -> GKAbilityDefinition -> GKAction -> GKDamageEffect
potion healing     -> GKAbilityComponent -> GKActionRunner -> GKHealEffect
pickup inventory   -> GKGiveItemEffect -> GKInventoryComponent
quest progress     -> GKQuestProgressEffect -> GKQuestComponent
enemy loot         -> GKLootTableDefinition -> GKRewardDefinition
quest reward gold  -> GKRewardDefinition -> GKGiveItemEffect
quest content      -> GKQuestDefinition + GKQuestObjectiveDefinition
save/load          -> GKSaveService
```

This is still not the final polished course architecture, but it is now a
runnable proof that the game can be built through the kit path.
