# RPG Demo Dry-Run Acceptance

This document defines the minimum acceptance target for a Godot 4 dry run of the course demo.

The dry run is not a full course implementation. It is a feasibility build used to prove that the planned module sequence can produce a playable Action RPG slice through a reusable kit path without breaking the addon boundary.

## Current Repository State

The course repository is documentation-first.

The paired Godot project is expected at:

```text
../rpg-kit/
```

At the time of this dry-run review, `../rpg-kit/` contains only `.gitkeep`. There is no `project.godot`, no `.tscn` scene, no `.gd` implementation, and no `.tres` content resource yet.

Because the sibling project is outside the current writable workspace, this dry-run implementation was created inside:

```text
godot-demo/
```

This keeps the feasibility build local to the course repository while preserving the planned `../rpg-kit/` location for the eventual student-facing project.

## Implemented Dry-Run Result

The current dry-run prototype includes:

1. `godot-demo/project.godot` and `game/scenes/main.tscn`.
2. Player movement with camera bounds.
3. A village and field transition.
4. A minimal kit under `godot-demo/addons/gameplay_modules/`.
5. `GKActor`, `GKActionRunner`, `GKAction`, `GKEffectContext`, and `GKEventBus`.
6. Ability definitions/components for melee, spark, and potion use.
7. Damage, heal, give-item, and quest-progress effects.
8. Quest and quest objective definitions registered from demo content.
9. Loot table and reward definitions.
10. Enemy chase, damage, death, loot, and player damage.
11. Melee attack and a spark skill.
12. Player healing, death, restart, XP, level-up, and shop upgrade.
13. Inventory, potion use, herb pickup, quest accept, quest completion, and quest reward.
14. Save/load for world state, player state, health, inventory, and quest state.
15. A generated background music stream for manual play.
16. A headless `--dry-run` smoke path exposed through `make demo-check`.

Latest validation:

```text
make demo-check
[DRY_RUN] PASS all 22 checks
```

The 22 checks include explicit kit-route assertions:

```text
kit action runner used
kit damage effect used
kit heal effect used
kit quest effect used
kit reward/loot used
```

## Minimum Demo Acceptance Checklist

A final course demo is acceptable only when all of these are true:

1. Godot 4 opens the project without import or script errors.
2. The configured main scene launches directly.
3. The player can move in a compact 2D arena and cannot leave the intended play area.
4. A camera follows the player without exposing empty world space.
5. At least one enemy can chase, attack, take damage, die, and be removed or disabled.
6. The player can attack the enemy through an explicit hitbox/hurtbox or equivalent visible collision path.
7. Player death triggers visible feedback and a restart or reset path.
8. Melee attack and one second ability, preferably dash, can run through the same action runner path.
9. Damage and healing can both execute through the same effect interface.
10. The player can pick up one item, store it, and use it through inventory code.
11. An enemy or room reward can produce loot from configurable data.
12. A simple quest can advance from combat or pickup without hard-coding quest logic into the enemy script.
13. UI feedback shows at least health, ability readiness, inventory or pickup state, and quest progress.
14. Audio or VFX feedback reacts to gameplay events without gameplay scripts directly owning presentation details.
15. Save/load can persist and restore at least player health, inventory, and quest progress.
16. The player can move between at least two room scenes or room definitions.
17. A room clear reward can be selected and applied using loot/effect concepts.
18. One new skill, item, enemy, room, or quest can be added mostly from data/resources instead of changing core runtime code.

For this dry run, gameplay result authority must go through the kit:

1. Melee and spark damage use `GKAbilityComponent`, `GKActionRunner`, and `GKDamageEffect`.
2. Potion healing uses `GKAbilityComponent`, `GKActionRunner`, and `GKHealEffect`.
3. Pickups use `GKGiveItemEffect` and `GKInventoryComponent`.
4. Kill and pickup quest progress use `GKQuestProgressEffect` and `GKQuestComponent`.
5. Concrete quest content lives in demo-created `GKQuestDefinition` and `GKQuestObjectiveDefinition` resources.
6. Enemy drops use `GKLootTableDefinition` and `GKRewardDefinition`.
7. Quest reward gold uses `GKRewardDefinition` and `GKGiveItemEffect`.
8. Save/load uses `GKSaveService`.
9. Demo-specific code may still own target selection, projectile travel, drawing, room transitions, and input bindings.

## Required Boundary Checks

The dry run must keep these boundaries intact:

1. Demo-specific player, enemy, room, UI, audio, VFX, and concrete content stay under `game/`.
2. Reusable actor, component, action, effect, definition, event, module, and service code stay under `addons/gameplay_modules/`.
3. Reusable module code does not read project input action names.
4. Enemy AI remains demo-specific unless a second enemy proves a reusable behavior boundary.
5. Movement stays actor locomotion; dash may become an action, but four-direction walking does not.
6. State machines gate actor permissions and transitions, but do not apply damage, roll loot, advance quests, or save data.
7. Services are visible scene nodes for the first teaching version, not hidden autoload singletons.

## Recommended Dry-Run Scope

Build the dry run in this order:

1. Project bootstrap: `project.godot`, `game/scenes/main.tscn`, arena placeholder, player placeholder.
2. Movement slice: player movement, camera, bounds, and manual play check.
3. Combat slice: enemy, health, attack collision, death, reset.
4. Cleanup slice: extract only the reusable actor/component/combat pieces already proven by player and enemy.
5. Ability slice: action runner, melee action through the runner, dash action through the same runner.
6. Effect slice: damage and healing through shared effect execution.
7. Inventory and loot slice: pickup, use, configurable drop or reward.
8. Quest and feedback slice: quest progress plus UI/audio/VFX event listeners.
9. Save and room-run slice: save/load, two rooms, reward choice, run reset.
10. Extension proof: add one extra content resource or scene to prove the kit can grow without rewriting the core.

## Out of Scope for the Dry Run

Do not include these unless they become necessary for a specific acceptance check:

1. Full editor plugin tooling.
2. Large procedural map generation.
3. Deep shop economy, equipment affixes, or deep stat systems.
4. Behavior trees.
5. Complex projectile framework.
6. Polished save slot UI.
7. A global service locator.
8. A complete module framework before the playable feature exists.

## Validation Notes

Each accepted slice needs:

1. A visible result in the running Godot project.
2. A manual Godot play check.
3. A file/resource check confirming the expected scene or resource exists.
4. A boundary check explaining what belongs in `game/` and what belongs in `addons/gameplay_modules/`.
5. A no-rewrite check confirming the next slice can build on the current one.

The first go/no-go gate is much smaller than the final demo:

```text
project opens -> main scene runs -> player moves -> one enemy can be damaged and killed
```

Only after that gate passes should the dry run continue toward inventory, quests, save/load, room flow, and module composition.
