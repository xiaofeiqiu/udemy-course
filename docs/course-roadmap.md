# Course Roadmap

This roadmap is a course-owner planning artifact. It is not a final lesson script.

Each chapter should be written later as a script and implementation guide only after its visible result, technical point, abstraction, and checkpoint are agreed.

## Roadmap Rules

Every chapter must satisfy this contract:

```text
visible result
technical point
new abstraction or extension
module boundary decision when relevant
checkpoint
```

If a chapter cannot produce a visible result, merge it into a neighboring chapter or move it to an instructor-only technical note.

Major gameplay features should follow this module graduation path:

```text
concrete feature
  -> reusable scripts
  -> named module boundary
  -> second use case
  -> extension exercise
```

The Action RPG project supplies the concrete feature. The course outcome is the reusable module.

## Module Track

| Module | First Gameplay Need | Reuse Proof |
| --- | --- | --- |
| CombatModule | Enemy and player can take damage and die | Both player and enemy use the same health/damage path. |
| AbilityModule | Player needs more than one attack behavior | Melee and ranged or dash ability use the same action path. |
| EffectModule | Damage and healing share a result shape | Damage, heal, give item, and quest progress use the same effect interface. |
| InventoryModule | Player picks up and uses items | Pickup and consumable item use the same inventory path. |
| LootModule | Enemies need configurable drops | Enemy drops and room rewards share reward selection logic. |
| QuestModule | Combat or pickup should advance objectives | Multiple objective types report progress through the same quest path. |
| FeedbackModule | UI, audio, and VFX react to gameplay | Damage, death, pickup, and quest events trigger feedback without direct references. |
| SaveModule | Inventory and quest state must survive restart | Multiple modules contribute saveable state. |
| RoomRunModule | Roguelite rooms and rewards need session state | Room flow, rewards, and temporary upgrades share run state. |

## Part 0: Course and Project Setup

| Chapter | Visible Result | Technical Point | Abstraction | Checkpoint |
| --- | --- | --- | --- | --- |
| 0.1 Course Setup | Empty Godot project opens and runs | Project settings, folder structure, test scene | Project contract | The main scene launches with a visible placeholder world. |
| 0.2 First Playable Scene | Player node appears in a small arena | Scene composition and input map | Game scene | The player can be selected and inspected in the running scene. |

## Part 1: Build the Game Loop

| Chapter | Visible Result | Technical Point | Abstraction | Checkpoint |
| --- | --- | --- | --- | --- |
| 1.1 Player Movement | Player moves in four directions | CharacterBody2D movement | Actor, first introduced informally | The player moves smoothly and stays inside the arena. |
| 1.2 Camera and World Bounds | Camera follows the player | Camera2D and simple bounds | Game world | The camera follows without exposing empty space. |
| 1.3 Enemy and Health | Enemy appears with hit points | Nodes, exported variables, simple damage function | Health as component candidate | Enemy health changes in a visible debug label or bar. |
| 1.4 Player Attack | Player can hit the enemy | Area2D hit detection and timing | Attack as concrete behavior | An attack reduces enemy health once per swing. |
| 1.5 Enemy Chase | Enemy follows and hurts the player | Basic steering and collision | Enemy behavior state | The enemy chases, attacks, and can be avoided. |
| 1.6 Death and Restart | Enemy and player can die | Signals and scene reset | Combat outcome | Death triggers visible feedback and a restart path. |
| 1.7 Clean Combat Boundaries | Combat code is split into clear nodes/scripts | Extracting repeated state and behavior | Actor, Component | The game plays the same after cleanup. |

## Part 2: Turn Features Into Reusable Modules

| Chapter | Visible Result | Technical Point | Abstraction | Checkpoint |
| --- | --- | --- | --- | --- |
| 2.1 Combat Module | Player and enemy share health, damage, and death rules | Extracting shared combat scripts | CombatModule | Both player and enemy use the same damage path. |
| 2.2 Action Runner | Attack becomes a reusable action | Timed behavior object or node | Action, AbilityModule seed | The same runner can drive melee and a dash/test action. |
| 2.3 Damage and Heal Effects | Attacks and healing share one result path | Data-driven effect execution | EffectModule | Damage and healing are triggered through the same interface. |
| 2.4 Ability Definitions | Dash or fireball is configured in the Inspector | Resource files and exported references | Definition, AbilityModule | A new ability can be created without editing player combat code. |
| 2.5 Cooldowns and Costs | Abilities have cooldowns or resource costs | Timers and state checks | Ability state | The UI or debug output shows ability readiness. |
| 2.6 Items and Inventory | Player picks up and uses an item | Arrays/dictionaries and item resources | InventoryModule | Pickup, storage, and use are all visible. |
| 2.7 Loot Tables | Enemy drops configured rewards | Weighted selection | LootModule | Changing a Resource changes the drop result. |
| 2.8 Quests and Objectives | A simple quest updates from combat or pickup | Signals and objective state | QuestModule | Quest progress updates without hard-coding enemy scripts. |
| 2.9 UI, Audio, and VFX Events | Combat has feedback without tight coupling | Event dispatch and listeners | FeedbackModule | UI, audio, and VFX react to gameplay events. |

## Part 3: Compose and Extend Modules

| Chapter | Visible Result | Technical Point | Abstraction | Checkpoint |
| --- | --- | --- | --- | --- |
| 3.1 Save and Load | Player progress survives restart | Serialization and restore order | SaveModule | Combat, inventory, and quest state can be saved and loaded. |
| 3.2 Room Definitions | Player enters multiple rooms | Scene loading and room metadata | RoomDefinition | A room can be swapped by changing data. |
| 3.3 Run State | A roguelite run starts and ends | Runtime session state | RoomRunModule | Starting a run resets temporary progress only. |
| 3.4 Random Rewards | Player chooses a reward after clearing a room | Reward selection and apply effects | RewardDefinition | Rewards reuse loot and effect module ideas. |
| 3.5 Module Composition | Related modules work together | Folder and API organization | Module | Inventory, combat, quest, save, and run code have clear boundaries. |
| 3.6 Services | Cross-object coordination is centralized | Service lookup or dependency passing | Service | Save, content, and run coordination do not depend on scene paths. |
| 3.7 Custom Extension Module | Add a small new feature | Extending existing abstractions | Extension module | A new feature uses existing Actions, Effects, Definitions, Events, and module boundaries. |
| 3.8 Capstone Review | Final kit demo is playable | Integration and cleanup | Complete kit slice | A new skill, item, enemy, room, or quest can be added from data. |

## Deferred Script Work

Full lesson scripts should wait until this roadmap and the technical implementation order agree on:

1. The exact Godot project folder structure.
2. The scene names used in early chapters.
3. The first three reusable script names.
4. The validation method for each chapter.
5. The point where code moves from demo-specific scripts into reusable module folders.
