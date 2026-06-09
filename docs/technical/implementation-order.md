# Implementation Order

This document defines the first technical direction for the paired Godot project. It should guide implementation, but it is still a planning artifact until the first playable prototype exists.

For the final intended shape of the reusable addon and demo game, read [Architecture](architecture.md) first.

## Technical Goal

Build a Godot 4 project that teaches reusable gameplay module development through visible Action RPG gameplay.

The implementation should start simple, stay runnable at every chapter, and evolve toward reusable modules without requiring a large rewrite.

## Paired Project Location

The Godot project should live beside this course repository:

```text
rpg-kit-udemy/
  udemy-course/
  rpg-kit/
```

The `udemy-course/` repository owns planning, scripts, course production documents, and review artifacts.

The `rpg-kit/` project owns the Godot implementation students see and build.

## Proposed Godot Structure

```text
rpg-kit/
  project.godot
  addons/
    gameplay_modules/
      core/
        actors/
        components/
        actions/
        effects/
        definitions/
        events/
      modules/
        combat/
        ability/
        inventory/
        loot/
        quest/
        feedback/
        save/
        room_run/
      services/
  game/
    scenes/
    actors/
    abilities/
    items/
    enemies/
    quests/
    rooms/
    ui/
    audio/
    vfx/
  tests/
```

This structure is a target, not a Chapter 1 requirement. The early chapters may start with simpler `game/` scripts, then move stable reusable code into `addons/gameplay_modules/` when the teaching moment is clear.

The `core/` folder contains shared primitives. The `modules/` folder contains reusable feature packages built from those primitives.

## Addon Versus Game Boundary

| Belongs in `addons/gameplay_modules/` | Belongs in `game/` |
| --- | --- |
| Generic Actor and Component contracts | Specific player, enemy, NPC, and room scenes |
| Action and Effect execution rules | Specific abilities, items, enemies, and quests |
| Definition base classes and loaders | Concrete `.tres` content resources |
| Event names, event bus, or signal bridge | UI panels, audio mapping, VFX scenes |
| Save interfaces and restore helpers | Concrete save payload content |
| Module and Service contracts | Course demo bootstrap and debug helpers |

Use this rule:

```text
If it can be reused in a different game without the course demo, it may belong in the module addon.
If it names the course demo's world, characters, items, or content, it belongs in game.
```

## Module Strategy

Do not design modules before gameplay exists.

Each reusable module should pass this graduation test:

1. The feature exists in the concrete Action RPG demo.
2. The repeated or reusable shape is visible.
3. The code can be moved behind a small boundary.
4. A second use case proves the boundary.
5. A student exercise extends the module without changing its core.

Planned modules:

| Module | Owns | Should Not Own |
| --- | --- | --- |
| CombatModule | health, damage, hit detection, death rules | specific enemy AI or level content |
| AbilityModule | action execution, cooldowns, costs, ability definitions | concrete player input bindings |
| EffectModule | reusable gameplay results | quest text, UI layout, concrete VFX scenes |
| InventoryModule | item storage, pickup, use, consume | shop economy or equipment affixes |
| LootModule | loot tables, random drops, reward selection | enemy combat behavior |
| QuestModule | objectives, progress, completion state | story writing or dialogue UI |
| FeedbackModule | event-to-UI/audio/VFX reactions | gameplay authority |
| SaveModule | saveable state contracts and restore flow | save-slot UI polish |
| RoomRunModule | room flow, run state, temporary rewards | large procedural map generation |

## Abstraction Sequence

Introduce concepts in this order:

1. Actor
   - Start as the player and enemy scenes.
   - Later become the shared contract for things that can act.
2. Component
   - Start with Health.
   - Extend to inventory, stats, abilities, or interaction only after the need appears.
3. Action
   - Start with an attack.
   - Extend to casting, item use, and interaction.
4. Effect
   - Start with damage.
   - Extend to healing, item rewards, spawn scene, quest progress, and reward application.
5. Definition
   - Start with ability data.
   - Extend to items, enemies, loot tables, quests, rooms, and rewards.
6. Event
   - Start when UI, audio, and VFX need to react without gameplay scripts knowing them.
7. Save and RunState
   - Start after inventory, quests, and rewards exist.
8. Module
   - Start after a feature has a concrete implementation and a second use case.
9. Service
   - Start after multiple modules need coordination that should not depend on scene paths.

## FSM Position

Finite state machines are useful for Actor behavior:

```text
Idle
Move
Attack
Cast
Hit
Dead
```

FSM should not become the central architecture for inventory, quests, loot, save/load, or room flow.

The course should distinguish two versions:

| Version | Contract | Use |
| --- | --- | --- |
| Normal FSM | [`GKStateMachine`](gd/addons/gameplay_modules/core/state_machine/gk_state_machine.md) | one active state for flat actor flow |
| HFSM | [`GKHierarchicalStateMachine`](gd/addons/gameplay_modules/core/state_machine/gk_hierarchical_state_machine.md) | parent/child states for shared permissions and interruption rules |

Course rule:

```text
Use local controller state first.
Extract a reusable GKStateMachine only after player and enemy duplicate the same flat transition shape.
Extract GKHierarchicalStateMachine only after the flat FSM grows real parent-state duplication.
```

State machines answer questions such as:

```text
Can this actor move right now?
Can this actor start an attack?
Can this actor be interrupted?
Should input be ignored because the actor is dead?
```

Actions answer a different question:

```text
What time-bounded behavior is currently running, and when does it finish?
```

Do not make the state machine apply damage, give items, advance quests, roll loot, or save data.

## Validation Standard

Each technical chapter needs:

1. A visible result in the running Godot project.
2. A concrete manual verification step.
3. A small regression check when practical.
4. A statement of what changed in reusable module code versus game-specific code.
5. A no-rewrite check: the next chapter should not require throwing away the previous chapter.

## First Prototype Gate

Do not build the complete module kit first.

The first prototype should prove only:

1. A player can move.
2. One enemy can be damaged and killed.
3. The combat code has enough boundary to be cleaned into Actor and Component later.
4. The project can run from the main scene without setup tricks.

After this gate passes, the course owner can decide whether to script Part 1 or adjust the technical shape.

## Early Decision: Movement Is Not Action

Movement is an Actor locomotion capability, not an Action.

Plain four-direction walking belongs to the player actor or a minimal actor movement helper. It should not use the Action system.

Use this distinction:

```text
Movement = continuous actor locomotion
Action   = time-bounded behavior with start, execution, and end
Effect   = immediate gameplay result caused by an action or rule
```

Examples:

| Behavior | Category |
| --- | --- |
| four-direction walking | Actor locomotion |
| arena boundary handling | Actor/world movement rule |
| dash | Action candidate |
| attack | Action |
| cast spell | Action |
| use item | Action |

Chapter 2 may introduce `core/actors` only if it directly supports movement. It must not introduce combat, health, effects, services, events, or module APIs.

## Action Context Contract

When the course reaches `GKActionRunner` and `GKAbilityDefinition`, action context should stay as a plain `Dictionary` so students can inspect it easily.

Use these keys as the final teaching target:

| Key | Type | Purpose |
| --- | --- | --- |
| `actor` | `GKActor` | Actor performing the action. |
| `target` | `Node` or `null` | Target chosen by input, AI, or ability rules. |
| `direction` | `Vector2` | Aim or dash direction when no target is used. |
| `ability_id` | `StringName` | Ability that created this action, if any. |
| `effects` | `Array[GKEffect]` | Effects supplied by the ability definition or action scene. |
| `effect_context` | `GKEffectContext` | Source/target/payload wrapper used by hitboxes and effects. |
| `event_bus` | `GKEventBus` or `Node` | Optional event bridge introduced in the feedback chapter. |

Early direct attacks may omit most keys. By the Ability chapter, `GKAbilityDefinition.build_context(actor, target)` should populate this schema and `GKActionRunner.try_start(action, context)` should pass it unchanged into `GKAction.start(actor, context)`.

## Ability Reuse Gate

The first AbilityModule proof should not require a projectile system.

Required proof:

1. `melee_attack_action.gd` still works through `GKActionRunner`.
2. `dash_action.gd` uses the same runner and cooldown path.
3. Both actions can be launched from `GKAbilityDefinition` data through `GKAbilityComponent.use_ability(id, target)`.
4. Player input maps buttons to ability ids or slots; reusable ability code never reads project input names.

Optional later variation:

```text
fireball or projectile action
```

That variation can reuse `GKSpawnSceneEffect`, but it is not part of the first reusable action proof.
