# Kit Path Acceptance Review

This review records the current acceptance state for the playable dry-run demo after the kit-path refactor.

## Current Result

The demo now uses a minimal real kit under:

```text
godot-demo/addons/gameplay_modules/
```

The demo scene still owns demo-specific concerns such as input mapping, target selection, projectile travel, room transitions, placeholder drawing, and shop proximity checks. Gameplay results now route through addon APIs.

Latest validation:

```text
make demo-check
[DRY_RUN] PASS all 22 checks
```

The smoke run includes explicit kit-route checks:

```text
kit action runner used
kit damage effect used
kit heal effect used
kit quest effect used
kit reward/loot used
```

## Implemented Kit Surface

Core:

```text
core/actors/gk_actor.gd
core/actions/gk_action.gd
core/actions/gk_action_runner.gd
core/effects/gk_effect.gd
core/effects/gk_effect_context.gd
core/events/gk_event_bus.gd
```

Modules:

```text
modules/ability/gk_ability_definition.gd
modules/ability/gk_ability_component.gd
modules/combat/gk_health_component.gd
modules/effects/gk_damage_effect.gd
modules/effects/gk_heal_effect.gd
modules/effects/gk_give_item_effect.gd
modules/effects/gk_quest_progress_effect.gd
modules/inventory/gk_inventory_component.gd
modules/loot/gk_loot_table_definition.gd
modules/loot/gk_reward_definition.gd
modules/quest/gk_quest_definition.gd
modules/quest/gk_quest_objective_definition.gd
modules/quest/gk_quest_component.gd
modules/save/gk_save_service.gd
```

## Verified Kit Paths

| Demo behavior | Current kit route |
| --- | --- |
| Melee attack | `GKAbilityComponent -> GKActionRunner -> GKAction -> GKDamageEffect -> GKHealthComponent` |
| Spark skill | `GKAbilityDefinition -> GKActionRunner` for cast/cooldown, then `GKAction -> GKDamageEffect` on projectile hit |
| Enemy contact damage | Enemy `GKActionRunner -> GKAction -> GKDamageEffect` |
| Potion healing | `GKAbilityComponent -> GKActionRunner -> GKAction -> GKHealEffect -> GKHealthComponent` |
| Pickup inventory | `GKGiveItemEffect -> GKActor -> GKInventoryComponent` |
| Combat quest progress | `GKQuestProgressEffect -> GKActor -> GKQuestComponent` |
| Pickup quest progress | `GKQuestProgressEffect -> GKActor -> GKQuestComponent` |
| Quest content | Demo-created `GKQuestDefinition` and `GKQuestObjectiveDefinition` registered with `GKQuestComponent` |
| Enemy drops | `GKLootTableDefinition -> GKRewardDefinition` |
| Quest reward gold | `GKRewardDefinition -> GKGiveItemEffect -> GKInventoryComponent` |
| Save/load | `GKSaveService` with explicit registered saveables |

## Remaining Prototype Limits

1. Quest definitions are created in code for the dry run. The next course step is to move them into visible `.tres` resources under `game/content/quests/`.
2. Projectile movement is still demo-specific. That is acceptable for this dry run because the reusable proof is ability/action/effect routing, not a projectile framework.
3. Shop economy and XP/weapon upgrade remain game-specific. They are not currently part of the reusable kit surface.
4. The project is still inside `godot-demo/` because the expected sibling `../rpg-kit/` project is outside this workspace's writable root.

## Acceptance

This dry run now supports the narrower claim:

```text
The course gameplay loop can be implemented through a minimal reusable kit path.
```

It does not yet support the broader claim:

```text
The final course kit architecture is complete.
```

The next step for course production is to migrate this proven slice into the real `../rpg-kit/` project and move the in-code demo definitions into visible Godot resources.
