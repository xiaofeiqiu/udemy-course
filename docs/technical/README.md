# Technical Documentation

This folder contains all technical documentation for the paired Godot project.

Technical documents are split into two groups:

```text
docs/technical/
  architecture.md
  implementation-order.md
  scene-contracts.md
  module-boundaries.md
  validation-checkpoints.md
  gd-file-index.md
  gd/
```

High-level documents explain the target architecture and implementation order.

[Scene Contracts](scene-contracts.md) explains the concrete Godot node hierarchy that ties the final script contracts together.

The `gd/` folder mirrors planned Godot script paths. Each planned `.gd` file has one matching `.md` file with the same basename and mirrored directory path.

Example:

```text
Godot script:
res://addons/gameplay_modules/core/actors/gk_actor.gd

Documentation:
docs/technical/gd/addons/gameplay_modules/core/actors/gk_actor.md
```

## Required `.gd` Documentation Template

Each script document must include:

```text
Godot path
Class name
Extends
Extends contract link
Introduced in
Implementation status
Responsibility
Does not own
Exported fields
Public fields
Runtime public state
Public signals
Public functions
Inputs
Outputs
Side effects
Code example
Validation
Common mistakes
```

`Exported fields` are Godot Inspector-facing `@export` configuration fields.

`Public fields` are non-exported script fields that are stable public API, but are not shown in the Godot Inspector.

`Runtime public state` is mutable state that other scripts may read during play, such as `is_running`, `current_health`, or active ids.

## Stage Rule

These script documents describe the target contract. They do not mean every script should be implemented in Chapter 1.

Chapter 1 should create only the minimum project and arena slice.

Chapter 2 may introduce actor movement support only if it directly serves player movement.

Reusable modules should appear only after the demo gameplay creates the need.
