# Godot 4 Modular Gameplay GK Course

This repository contains the course-owner production documents for a Udemy course about building reusable Godot 4 gameplay modules through an Action RPG project.

The Action RPG is the teaching vehicle. The durable course outcome is a set of reusable gameplay modules that students can move into their own RPG, roguelite, survivor-like, dungeon crawler, or similar 2D game.

The goal is not to write student-facing lessons first. The goal is to give the course owner a clear, staged plan for designing the course, building the paired Godot reference project, writing lessons, validating each checkpoint, and keeping module scope under control.

## Current Stage

The project is in the planning stage.

The paired Godot project is expected to live beside this repository at:

```text
../rpg-kit/
```

Do not start full Godot implementation until the course roadmap and technical documentation are stable enough to protect the teaching sequence and reusable module boundaries from large rewrites.

## Document Map

```text
udemy-course/
  README.md
  docs/
    course-brief.md
    course-roadmap.md
    production-workflow.md
    chapter-template.md
    technical/
  .agents/
    README.md
    skills/
  .codex/
    agents/
```

### Required Reading Order

1. [Course Brief](docs/course-brief.md)
   - Course positioning, target student, outcomes, teaching principles, and scope limits.
2. [Course Roadmap](docs/course-roadmap.md)
   - Course parts, chapter sequence, visible results, new concepts, and checkpoints.
3. [Technical Documentation](docs/technical/README.md)
   - Script-level Godot architecture, target addon shape, implementation order, and `.gd` API contracts.
4. [Target Architecture](docs/technical/architecture.md)
   - Final intended shape of the reusable gameplay module addon and demo game.
5. [Production Workflow](docs/production-workflow.md)
   - How the course owner should move from planning to prototype, lesson scripts, recording, and release checks.
6. [Chapter Template](docs/chapter-template.md)
   - The required structure for future chapter scripts and implementation guides.

## Project Decision

Use a documentation-first workflow before building the Godot project.

The course should be framed as reusable gameplay module development, not only as a single project build.

The course should introduce abstractions only after students have seen the concrete gameplay problem:

```text
visible game problem
  -> name the concept
  -> extract the boundary
  -> define the module
  -> reuse the system
```

Each major gameplay feature should graduate into a module with this pattern:

```text
build the feature in the game
  -> clean the scripts into reusable pieces
  -> define the module boundary
  -> use the module in a second place
  -> add one extension exercise
```

The beginner-visible concept core should stay small:

```text
Actor
Component
Action
Effect
Definition
Event
```

The course should produce these reusable modules over time:

```text
CombatModule
AbilityModule
EffectModule
InventoryModule
LootModule
QuestModule
FeedbackModule
SaveModule
RoomRunModule
```

Services, save architecture, content databases, and roguelite run systems are advanced course material. They should appear after the combat, skills, items, loot, quests, and feedback loops are already playable.

## Next Work

1. Review the target architecture for final kit and demo shape.
2. Review the roadmap for teaching flow and module graduation order.
3. Review the technical documentation for Godot feasibility and module boundaries.
4. Draft the first three chapters only after the roadmap and implementation order agree.
5. Initialize `../rpg-kit/` only when Chapter 1 has a clear target scene, file structure, and validation checkpoint.

## Role Workflow

Use the project-local roles for reviews:

1. Project Lead: scope, risks, acceptance criteria, and go / no-go decisions.
2. Udemy Instructor: lesson flow, student followability, exercises, and scripts.
3. Godot Expert: Godot architecture, implementation order, scene/script structure, and validation.

Repository documents should be written in English. Conversation with the course owner may use Chinese.
