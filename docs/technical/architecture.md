# Architecture

This document defines the intended final shape of the reusable gameplay module addon and the demo game that teaches it.

It is a north-star architecture, not the Chapter 1 implementation plan. Early chapters should implement only the smallest slice needed for the visible result, then grow toward this shape.

## Course Product

The course product has two parts:

```text
rpg-kit/
  addons/gameplay_modules/  Reusable gameplay module addon.
  game/                     Action RPG demo that proves the modules.
```

The demo game teaches why each module exists. The addon contains the reusable code students can move into their own projects.

## Architecture Rule

Every reusable module should graduate from a concrete game need:

```text
game feature
  -> repeated shape
  -> small reusable boundary
  -> second use case
  -> extension exercise
```

Do not build the addon as a complete framework before the game needs it.

## Final Folder Shape

```text
rpg-kit/
  project.godot
  addons/
    gameplay_modules/
      core/
        actors/
        components/
        actions/
        state_machine/
        effects/
        definitions/
        events/
      modules/
        combat/
        ability/
        effects/
        inventory/
        loot/
        quest/
        feedback/
        save/
        room_run/
      services/
  game/
    scenes/
      main.tscn
      arena.tscn
      rooms/
    actors/
      player/
      enemies/
      npcs/
    content/
      abilities/
      items/
      enemies/
      loot_tables/
      quests/
      rooms/
      rewards/
    ui/
    audio/
    vfx/
  tests/
```

## Addon Boundary

`addons/gameplay_modules/` owns reusable gameplay code.

It should not know:

1. The demo world's story.
2. Concrete enemy names.
3. Concrete item names.
4. UI layout details.
5. Audio clip paths.
6. VFX scene paths.
7. Input action names from the demo project.

`game/` owns concrete content and presentation:

1. Player and enemy scenes.
2. Demo arena and room scenes.
3. Ability, item, quest, enemy, loot, and room resources.
4. UI panels.
5. Audio and VFX assets.
6. Input mapping from keys/buttons to player intent.

## Core Layer

The `core/` folder contains primitives shared by multiple modules.

Core should stay small.

```text
core/actors        actor identity, actor movement helpers, actor context
core/components    base component lifecycle only after multiple components exist
core/actions       runtime behavior process contracts
core/state_machine actor controller state flow after flat or nested reuse pressure appears
core/effects       result execution contracts
core/definitions   Resource definition base patterns
core/events        event payloads or signal bridge after feedback needs appear
```

Core is not a feature module. It should not own gameplay rules such as damage, inventory, quests, or room rewards.

## Module Layer

Each module owns one feature area and should expose a small API.

| Module | Owns | First Proof |
| --- | --- | --- |
| CombatModule | health, damage, hit detection, death rules | player and enemy share health/damage/death path |
| AbilityModule | action execution, cooldowns, costs, ability definitions | melee and one non-melee ability use the same action path |
| EffectModule | reusable gameplay results | damage and healing share one effect interface |
| InventoryModule | item storage, pickup, use, consume | pickup and consumable item share inventory path |
| LootModule | loot tables, random drops, reward selection | enemy drop and room reward share reward selection logic |
| QuestModule | objectives, progress, completion state | combat and pickup can both advance objectives |
| FeedbackModule | event-to-UI/audio/VFX reactions | damage, death, pickup, and quest events trigger feedback |
| SaveModule | saveable state contracts and restore flow | combat, inventory, and quest modules contribute state |
| RoomRunModule | room flow, run state, temporary rewards | room clear, reward choice, and run reset share session state |

## Demo Game Shape

The final demo should be a compact Action RPG slice:

```text
player movement
enemy chase
health and death
basic attack
one extra ability such as dash
pickup item
inventory use
loot drop
quest progress
feedback UI/audio/VFX
save/load
room transition
run reward
custom extension example
```

The demo should stay small enough that students can understand the whole project.

## Concept Boundaries

### Actor

An Actor is a game object that can act or be acted on.

Early course use:

```text
Player and enemy are actors.
```

Final reusable shape:

```text
GKActor or actor context
  identity
  access to components
  optional movement helper
  action/effect target context
```

Do not create a heavy inheritance tree.

### Movement

Movement is an Actor locomotion capability, not an Action.

Movement includes:

```text
reading move intent
velocity
speed
move_and_slide
arena bounds or collision
```

Movement may live in:

```text
core/actors
```

or in the player script until there is enough reuse pressure.

Dash can become an Action later because it has a start, execution window, cooldown, and ending.

### State Machine

A state machine is useful for actor controller flow, but it is not a first-version reusable module.

The course has two reusable state-machine targets:

| Target | Use When | Shape |
| --- | --- | --- |
| `GKStateMachine` | player and enemy duplicate a flat transition shape | one active state such as `idle`, `move`, `attack`, `hit`, or `dead` |
| `GKHierarchicalStateMachine` | the flat FSM grows repeated parent behavior | active state path such as `alive/grounded/attack` |

Early course use:

```text
Player controller: idle, move, attack, dash, hit, dead.
Enemy controller: idle, chase, attack, hit, dead.
```

The state machine owns controller permissions and transitions:

```text
can move
can start attack
can accept input
can be interrupted
```

It should not own damage math, inventory, quest progress, loot rolling, save/load, or room flow.

Teaching rule:

```text
Start with a simple local state enum/StringName in the player or enemy controller.
Extract GKStateMachine only after both player and enemy duplicate the same flat transition shape.
Extract GKHierarchicalStateMachine only after the flat FSM needs shared parent states.
```

`GKActionRunner` and actor states should work together. The state machine decides whether the actor may start an action; the action runner owns the timing of the current action; effects own the immediate gameplay result.

### Action

An Action is a time-bounded behavior process.

Good Action examples:

```text
attack
cast spell
dash
use item
interact
```

Plain continuous walking is not an Action in this course.

### Effect

An Effect is an immediate gameplay result.

Examples:

```text
deal damage
heal
give item
spawn scene
advance quest
apply reward
```

Effects should be extracted only after at least two result shapes make the shared pattern visible.

### Definition

A Definition is static data configured as a Godot Resource.

Runtime state should live in Nodes or plain runtime objects. Static configuration should live in Resources.

This rule prevents ability, item, quest, and room logic from mixing persistent configuration with live gameplay state.

### Component

A Component is an Actor child node or helper with one clear responsibility.

Teaching rule:

```text
Do not teach Component as an ECS.
Teach it as Godot-friendly composition under an Actor.
```

Health can be introduced as a component candidate before the formal base component exists.

## Actor Placement

The target scene pattern is controller root plus a child or referenced `GKActor`:

```text
Player (CharacterBody2D, player_controller.gd)
  Actor (Node2D, GKActor)
  Components
```

Do not make `GKActor` extend `CharacterBody2D`. The controller owns movement physics; `GKActor` owns identity and component lookup.

## Final Scene Composition

The final Godot project should use one teachable scene-tree pattern rather than scattered implicit lookups. The detailed node shapes live in [Scene Contracts](scene-contracts.md).

The target pattern is:

```text
Main
  Services
    EventBus
    DefinitionRegistry
    SaveService
    RoomRunService
  World
    Arena or RoomContainer
  UI
    HUD
    RewardScreen
```

Actors keep physics and reusable gameplay identity separate:

```text
Player (CharacterBody2D, player_controller.gd)
  Actor (Node2D, GKActor)
    Health (GKHealthComponent)
    ActionRunner (GKActionRunner)
    Abilities (GKAbilityComponent)
    Inventory (GKInventoryComponent)
    Quests (GKQuestComponent)
  Hitboxes
```

This keeps player input in `game/`, reusable gameplay state in `addons/gameplay_modules/`, and service/event references explicit.

## Ability Reuse Proof

The final design must prove `GKActionRunner` and `GKAbilityComponent` with at least two concrete actions:

```text
melee_attack_action.gd
dash_action.gd
```

`melee_attack_action.gd` proves hit timing and effect delivery. `dash_action.gd` proves that a different time-bounded behavior can use the same runner, cooldown, and ability definition path without becoming a movement system.

Projectile/fireball behavior is a valid later variation, but it is not required for the first course version because it adds projectile lifetime, collision, and VFX scope.

## Final API Direction

Reusable addon classes should use the `GK` prefix to avoid polluting student projects while staying readable in course code:

```text
GKActor
GKComponent
GKAction
GKEffect
GKDefinition
GKHealthComponent
```

Demo-specific scripts should not use the `GK` prefix:

```text
player_controller.gd
chaser_enemy_controller.gd
melee_attack_action.gd
dash_action.gd
```

File names should stay `snake_case.gd`. Node names should use Godot-style PascalCase.

Early demo-specific scripts should avoid `class_name` unless a clear Inspector or type annotation need appears.

## Initialization Constraints

Chapter 1 should not create the final addon structure.

Allowed in Chapter 1:

```text
project.godot
res://game/scenes/main.tscn
res://game/scenes/arena.tscn
minimal visible arena
input map
```

Allowed in Chapter 2:

```text
player scene
player movement
minimal actor movement boundary if it directly serves movement
```

If `core/actors` is introduced in Chapter 2, it must be limited to movement needs. It must not include health, combat, actions, effects, services, events, or module APIs.

Forbidden before the gameplay need appears:

```text
addons/gameplay_modules/modules/
CombatModule
AbilityModule
EffectModule
GKComponent base class
Action runner
Effect executor
Definition framework
Event bus
Service locator
EditorPlugin
```

## Target Godot Settings

Use these as the initial technical target unless the course intentionally changes art direction:

```text
Godot: Godot 4.x, locked to a concrete patch before recording
Renderer: Compatibility
Window size: 1280x720
Stretch mode: canvas_items
Stretch aspect: expand
Language: GDScript
```

Initial input actions:

```text
player_move_up
player_move_down
player_move_left
player_move_right
player_attack
player_interact
player_dash
ability_1
ability_2
debug_damage
```

Reusable module code must not depend directly on these project input action names.

## Target Validation

Each module must be proven by:

1. One visible demo use.
2. One second use case or extension exercise.
3. A clear statement of what remains game-specific.
4. A checkpoint that the project still runs.

The final capstone should prove that a student can add at least one of these without changing module internals:

```text
new skill
new item
new enemy
new loot table
new quest objective
new room reward
small custom module
```
