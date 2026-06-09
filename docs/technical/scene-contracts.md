# Scene Contracts

This document turns the final `.gd` contracts into concrete Godot scene shapes.

It is still a target design, not a Chapter 1 requirement. Early chapters should build smaller scenes and graduate toward these shapes only when the visible gameplay need exists.

## Purpose

The script contracts in `docs/technical/gd/` are sufficient only when students can see where each script lives in the scene tree.

This document prevents hidden assumptions about:

1. Where reusable services live.
2. How actors find components.
3. How actions instantiated from `PackedScene` can resolve `NodePath` fields.
4. How events reach UI, feedback, and quests.
5. Which nodes belong in `game/` versus `addons/gameplay_modules/`.

## Main Scene Target

```text
Main (Node, game/scenes/main.gd)
  Services (Node)
    EventBus (GKEventBus)
    DefinitionRegistry (GKDefinitionRegistry)
    SaveService (GKSaveService)
    RoomRunService (GKRoomRunService)
  World (Node2D)
    Arena (Node2D, game/scenes/arena_controller.gd)
      SpawnPoints
      Enemies
      Pickups
      RoomContainer
  UI (CanvasLayer or Control tree)
    HUD (game/ui/hud.gd)
    RewardScreen (game/ui/reward_screen.gd)
```

Services are scene nodes for the first course version. Do not use hidden autoload singletons as the first teaching path.

## Player Target

```text
Player (CharacterBody2D, game/actors/player/player_controller.gd)
  StateMachine (optional GKStateMachine or GKHierarchicalStateMachine after extraction)
  Actor (GKActor, actor_id=&"player", team=&"player")
    Health (GKHealthComponent, component_id=&"health")
    ActionRunner (GKActionRunner, component_id=&"actions")
    Abilities (GKAbilityComponent, component_id=&"abilities")
    Inventory (GKInventoryComponent, component_id=&"inventory")
    Quests (GKQuestComponent, component_id=&"quests")
  Hurtbox (GKHurtbox2D)
  Hitboxes
    MeleeHitbox (GKHitbox2D)
```

`Player` owns physics and input. `Actor` owns reusable identity and component lookup.

Chapter 2 should start with only `Player`. Add `Actor` and reusable components later when the visible feature needs them.

The player controller may own a local flat state machine:

```text
idle -> move -> attack
idle -> dash -> idle
any alive state -> hit -> idle
any state -> dead
```

This state machine gates input and movement. It does not replace `GKActionRunner`; attack and dash timing still belong to actions once the action system exists.

After player and enemy duplicate the same flat transition shape, this can graduate into [`GKStateMachine`](gd/addons/gameplay_modules/core/state_machine/gk_state_machine.md). If that flat FSM later grows repeated parent behavior such as `alive`, `grounded`, or `disabled`, it can graduate into [`GKHierarchicalStateMachine`](gd/addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.md).

## Enemy Target

```text
ChaserEnemy (CharacterBody2D, game/actors/enemies/chaser_enemy_controller.gd)
  StateMachine (optional GKStateMachine or GKHierarchicalStateMachine after extraction)
  Actor (GKActor, actor_id=&"chaser", team=&"enemy")
    Health (GKHealthComponent, component_id=&"health")
    LootDropper (GKLootDropperComponent, component_id=&"loot")
  Hurtbox (GKHurtbox2D)
  Hitboxes
    ContactHitbox or AttackHitbox (GKHitbox2D)
```

Enemy chase behavior remains demo-specific. Combat state and hit receiving can become reusable after player and enemy share the same path.

The enemy controller may own a local flat state machine:

```text
idle -> chase -> attack -> chase
any alive state -> hit -> chase
any state -> dead
```

Do not extract a reusable `GKStateMachine` until both player and enemy make the duplicated flat transition shape obvious. Do not extract `GKHierarchicalStateMachine` until nested parent behavior is visible.

## Action Parenting Contract

`GKActionRunner` must support two action sources:

1. Actions already present in the actor scene, such as a hand-authored melee action node.
2. Actions instantiated from `GKAbilityDefinition.action_scene`.

When an action instance has no parent, `GKActionRunner.prepare_action_instance(action)` parents it before `start(actor, context)`.

Default target:

```text
Actor/ActionRunner
  CurrentTransientAction
```

This keeps `NodePath` resolution predictable for action scripts and avoids hidden global action managers.

## Action Context Target

By the Ability chapter, action context should follow the schema in [Implementation Order](implementation-order.md#action-context-contract).

Minimum examples:

```gdscript
{
    "actor": actor,
    "target": enemy_actor,
    "effects": ability.effects,
    "effect_context": GKEffectContext.from(actor, enemy_actor, {}, event_bus),
    "event_bus": event_bus
}
```

```gdscript
{
    "actor": actor,
    "direction": player.last_move_direction,
    "controller": player,
    "ability_id": &"dash"
}
```

The first context supports melee or targeted effects. The second context supports dash without turning normal movement into an Action.

## Event Wiring Target

After the feedback chapter, event wiring should be explicit:

```text
EventBus.gameplay_event
  -> HUD.on_gameplay_event
  -> FeedbackListener.handle_event
  -> QuestComponent.handle_event
```

Combat, inventory, ability, loot, quest, and room-run modules may emit events through an optional `event_bus_path` or context value. They should still expose local signals for nearby scene logic.

## Save Wiring Target

Saveable state should be explicit and id-based:

```text
SaveService
  saveable_group=&"gk_saveable"
  definition_registry_path=Services/DefinitionRegistry
```

Directly registered saveable nodes or adapters must expose:

```text
get_save_id()
save_state()
load_state(state, resolver := null)
```

Gameplay components may expose only `save_state()` and `load_state(state, resolver := null)` when a `GKSaveableAdapter` supplies the stable save id and registers with `GKSaveService`.

Runtime save data stores stable ids and primitive values. `GKDefinitionRegistry` resolves ids back into Resources during restore.

## Course Readiness Check

The final `.gd` design is course-ready only when:

1. The first playable chapters can run without any reusable module folder.
2. Player and enemy later share `GKActor`, `GKHealthComponent`, hitboxes, and hurtboxes without changing the visible game loop.
3. Melee and dash both run through `GKActionRunner`.
4. Ability definitions can create action instances and action context without player-controller-specific reusable code.
5. Effects can be applied to actors or components without searching the whole scene tree.
6. Events have one visible scene location before UI/audio/VFX/quest decoupling lessons.
7. Save/load uses stable ids and deterministic restore order.
8. Room rewards reuse loot and effect contracts.
