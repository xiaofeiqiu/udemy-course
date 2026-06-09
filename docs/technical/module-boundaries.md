# Module Boundaries

This document defines what each reusable module owns and what remains game-specific.

## Boundary Rule

A file belongs in `addons/gameplay_modules/` only when it can be reused in a different project without the course demo content.

A file belongs in `game/` when it names the course demo world, reads project input actions, owns demo UI layout, or references concrete content.

## Core Is Not a Module

`addons/gameplay_modules/core/` contains shared primitives:

```text
actors
components
actions
state_machine
effects
definitions
events
modules
```

Core should not own feature rules such as damage, inventory, quests, loot, or room rewards.

## Feature Modules

| Module | Owns | Does Not Own |
| --- | --- | --- |
| CombatModule | health, damage, hitboxes, hurtboxes, death signals | enemy AI, player input, demo arena rules |
| AbilityModule | ability definitions, cooldowns, ability use coordination | concrete input bindings, specific player controls |
| EffectModule | reusable gameplay result execution | UI text, VFX scenes, quest story text |
| InventoryModule | item definitions, storage, pickup, item use | shop economy, equipment affixes |
| LootModule | reward definitions, loot tables, drop components | enemy behavior, room layout |
| QuestModule | quest definitions, objective matching, quest runtime state | dialogue UI, story writing |
| FeedbackModule | event-to-feedback mapping | gameplay authority |
| SaveModule | saveable contracts, save/load orchestration | save slot UI polish |
| RoomRunModule | room definitions, run state, room flow | procedural map generation |

## Demo Game Ownership

`game/` owns:

1. Main scene bootstrap.
2. Arena and room scenes.
3. Player controller input.
4. Enemy controllers.
5. Concrete content resources.
6. UI layout.
7. Audio and VFX asset references.

## Manager File Rule

Do not create empty manager scripts such as:

```text
gk_combat_module.gd
gk_ability_module.gd
```

The module should first be a folder and API boundary. A lifecycle script such as `gk_module.gd` should appear only when Part 3 needs module composition.
