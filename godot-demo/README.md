# RPG Kit Dry-Run Demo

This is a small Godot 4 feasibility prototype for the course plan. It lives
inside `udemy-course/` because the expected sibling project `../rpg-kit/` is
outside the current writable workspace.

The prototype is intentionally compact. It proves the course can produce a
playable Action RPG slice before the full reusable kit is built.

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
combat/gk_health_component.gd
inventory/gk_inventory_component.gd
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

This is not the final course architecture. It is a runnable proof that the
planned gameplay loop is feasible and that the next course build can graduate
features into reusable modules without starting from a blank project.

