# Chapter Template

Use this template for future chapter scripts and implementation guides.

Each chapter should teach one primary concept, create one visible result, and leave the Godot project runnable.

When the chapter touches a reusable gameplay module, it must explain whether the module is being discovered, extracted, reused, or extended.

## Chapter Metadata

```text
Chapter:
Part:
Working title:
Primary role owner:
Related roadmap row:
Related Godot branch or checkpoint:
Module status: none / candidate / extracted / reused / extended
```

## 1. Instructor Goal

State what the course owner is trying to teach in this chapter.

The goal should fit in one or two sentences.

## 2. Student-Visible Result

Describe what the student will see after finishing the chapter.

Use concrete screen behavior:

```text
The player can move.
The enemy loses health.
The quest panel updates.
The reward screen appears after a room is cleared.
```

## 3. Prerequisites

List what must already exist before starting this chapter.

Include:

1. Required previous chapter result.
2. Required scene or file.
3. Required Godot concept already taught.
4. Required resource or asset.

## 4. New Concept

Name the one primary concept introduced in this chapter.

Examples:

```text
Actor
Component
Action
Effect
Definition
Event
Save data
RunState
Module
Service
```

If the chapter needs more than one primary concept, split the chapter or move one concept into a later chapter.

## 5. Module Boundary

State whether this chapter affects a reusable module.

Use one of these statuses:

```text
none       The chapter is pure setup or game-specific work.
candidate  The gameplay feature hints at a reusable module, but extraction is deferred.
extracted  Reusable code is moved behind a module boundary.
reused     The module is used in a second place.
extended   The student adds a new behavior using the module boundary.
```

If a module is involved, name it and define:

1. What the module owns.
2. What remains game-specific.
3. How the chapter proves the boundary.
4. What should not be added to the module yet.

## 6. Implementation Steps

Write reproducible steps for the course owner.

Each step should include:

1. File or scene path.
2. What to add or change.
3. Why this change exists.
4. How to verify it before moving on.

Use this format:

```text
Step:
Path:
Action:
Explanation:
Local check:
```

## 7. Explanation Notes

Write the explanation the instructor should give while teaching.

Keep the explanation tied to the visible problem in the game. Do not explain framework architecture before students need it.

## 8. Checkpoint

Define the end-of-chapter verification.

The checkpoint must include:

1. Manual play result.
2. Expected scene behavior.
3. Expected file or resource state.
4. Any regression check available at this point.

## 9. Exercise or Variation

Give the student one small variation that uses the same concept.

The exercise must be possible from the material already taught.

## 10. Common Mistakes

List likely student mistakes and how to recognize them.

Examples:

1. Input action name does not match the project setting.
2. Signal is connected to the wrong node.
3. Resource is edited but not assigned to the scene.
4. Collision layer or mask prevents the hitbox from detecting the target.

## 11. Scope Guard

State what this chapter intentionally does not teach yet.

Use this section to prevent early over-expansion.

Example:

```text
This chapter introduces damage as a concrete function. It does not extract the CombatModule or EffectModule yet; that happens after the student has seen damage used in more than one place.
```

## 12. Review Checklist

Before marking a chapter ready, check:

1. The chapter has one primary concept.
2. The chapter has one visible game result.
3. The project runs at the end.
4. The implementation does not require hidden Godot knowledge.
5. The abstraction is introduced after the gameplay need is visible.
6. The reusable module boundary is stated when relevant.
7. A module is not introduced before students see the gameplay problem it solves.
