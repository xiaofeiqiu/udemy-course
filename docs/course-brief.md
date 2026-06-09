# Course Brief

## One-Line Positioning

Build reusable Godot 4 gameplay modules through an Action RPG project.

## Course Positioning

This course teaches students to build a playable 2D Action RPG in Godot 4 and gradually turn its features into reusable gameplay modules.

The Action RPG is the teaching vehicle. The module set is the durable product students can reuse in their own games.

The course should feel practical first and architectural second. Each abstraction and module boundary must be introduced because the current playable game has a visible problem that needs a clearer reusable shape.

## Target Student

This course is for students who:

1. Know basic Godot operations: scenes, nodes, scripts, and the editor.
2. Know basic GDScript: variables, functions, signals, arrays, dictionaries, and classes.
3. Want to build 2D RPGs, Action RPGs, roguelites, survivor-like games, or dungeon crawlers.
4. Want to learn how to organize a playable game demo into reusable gameplay modules.

This course is not for students who:

1. Have no Godot experience.
2. Only want art, level design, or publishing instruction.
3. Expect a complete MMORPG, complex economy, networking stack, or editor plugin toolchain.

## Student Outcomes

By the end of the course, students should be able to:

1. Build a playable 2D Action RPG combat loop.
2. Turn concrete gameplay features into reusable modules.
3. Use Components to manage Actor state and local capabilities.
4. Use Actions to represent attacks, casting, item use, and interactions.
5. Use Effects to compose damage, healing, item rewards, scene spawning, and quest progress.
6. Use Resource Definitions to configure skills, items, enemies, loot tables, quests, and rooms.
7. Use Events to connect UI, audio, VFX, quests, and loot without tight coupling.
8. Implement basic save/load.
9. Implement a minimal roguelite run loop.
10. Add a custom extension such as crafting, status effects, shrine rewards, or a new enemy type.

## Teaching Principles

Every chapter must include:

```text
one visible game result
one new technical point
one new abstraction or a natural extension of an existing abstraction
one clear module boundary decision when relevant
the project still runs at the end
```

Avoid:

```text
building a messy demo and rewriting it later
teaching a full framework at the start
introducing multiple core abstractions in one chapter
```

Use this pattern:

```text
show the game problem
name the problem
extract a clear boundary
define the reusable module
reuse the result
```

## Main Course Concepts

```text
Actor       An object in the game that can act.
Component   Actor state or a local capability.
Action      A behavior process the Actor performs.
Effect      An immediate result caused by an Action or rule.
Definition  Static data configured in the Inspector.
Event       A notification between systems.
Module      A reusable feature package with a clear boundary.
Service     A coordinator for cross-object behavior.
```

## Module Graduation Rule

Students should not start with abstract modules. Each module should graduate from a concrete gameplay feature:

```text
build the feature in the game
clean the scripts into reusable pieces
define the module boundary
use the module in a second place
add one extension exercise
```

Planned reusable modules:

```text
CombatModule     health, damage, hitboxes, death
AbilityModule    actions, cooldowns, costs, ability definitions
EffectModule     damage, heal, give item, spawn scene, quest progress
InventoryModule  items, pickup, use, consume
LootModule       loot tables, random drops, rewards
QuestModule      objectives, progress, completion
FeedbackModule   UI, audio, VFX event reactions
SaveModule       saveable state and restore flow
RoomRunModule    rooms, run state, roguelite rewards
```

## Course Parts

### Part 1: Build the Game Loop

Students first see a playable game while the code keeps simple boundaries from the start.

Expected output:

```text
player movement
enemy
health
attack
death
enemy chase behavior
```

### Part 2: Turn Features Into Modules

The course turns playable features into reusable gameplay modules.

Expected output:

```text
skills
items
inventory
loot tables
quests
UI, audio, and VFX feedback
combat, ability, effect, inventory, loot, quest, and feedback modules
```

### Part 3: Compose and Extend Modules

The course adds structure needed for maintainable projects, save/load, module composition, and roguelite extensions.

Expected output:

```text
save/load
room definitions
run state
random rewards
module organization
custom extension module
```

## Course Selling Points

1. The course builds transferable gameplay modules, not only a one-off demo.
2. Each chapter changes the game on screen.
3. Students learn how Godot Resources, Scenes, Nodes, and Signals work together.
4. RPG and roguelite features share the same Action and Effect mental model.
5. The final module set can become a starting point for a student's own game.

## First-Version Scope Limits

The first version does not include:

1. Networking.
2. Complex equipment affixes.
3. A full shop economy.
4. Large procedural map generation.
5. Editor plugins.
6. Complex behavior trees.
7. Multi-save-slot UI.
8. Commercial publishing workflow.
9. 3D.
10. A complete art pipeline.
