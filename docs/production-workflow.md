# Production Workflow

This document defines how the course owner should move from planning to implementation, scripts, recording, and release checks.

It replaces the idea of a standalone production checklist for now. A detailed checklist should be generated later, after the first chapters, module boundaries, and prototype validation are stable.

## Workflow Principle

Every durable course artifact should answer one of these questions:

1. What is the course trying to teach?
2. What will the student see on screen?
3. What code or asset changes are required?
4. Which reusable module boundary is being created or protected?
5. How does the course owner verify the result?
6. What should not be included yet?

## Stage 1: Planning

Owned by `udemy-course/`.

Required outputs:

1. Course brief.
2. Course roadmap.
3. Technical documentation.
4. Chapter template.
5. Go / no-go review for starting the Godot project.

Acceptance criteria:

1. The first three chapters have visible results and checkpoints.
2. The technical documentation states where code belongs and how modules graduate from gameplay.
3. Scope exclusions are explicit.
4. The course owner can explain the beginner-visible mental model in less than two minutes.

## Stage 2: Prototype

Owned by `../rpg-kit/`, once initialized.

Required outputs:

1. A runnable Godot project.
2. A minimal player, enemy, health, attack, death loop.
3. A clear starting folder structure.
4. A short prototype review in `udemy-course/reviews/` if reviews are needed.

Acceptance criteria:

1. The project launches from the main scene.
2. The combat loop is visible without editor-only steps.
3. No reusable abstraction is introduced before a gameplay need appears.
4. The prototype can become Chapter 1 through Chapter 3 without a rewrite.
5. The first module candidates are visible, but not prematurely extracted.

## Stage 3: Lesson Drafting

Owned by `udemy-course/`.

Required outputs per chapter:

1. Instructor goal.
2. Student-visible result.
3. Implementation steps.
4. Explanation notes.
5. Exercise or variation.
6. Checkpoint.
7. Common mistakes.
8. Module boundary note.

Acceptance criteria:

1. A student with the target prerequisites can follow the chapter.
2. The chapter has one primary concept.
3. The chapter ends with a runnable project.
4. Technical claims match the current Godot implementation.
5. Module extraction is either justified by a visible need or explicitly deferred.

## Stage 4: Recording Preparation

Owned by `udemy-course/`, validated against `../rpg-kit/`.

Required outputs:

1. Recording outline.
2. Final chapter script.
3. Clean starting project state.
4. Clean ending project state.
5. Demo verification steps.

Acceptance criteria:

1. The recording can be done without improvising missing steps.
2. The lesson has a visible before and after.
3. The final project state matches the checkpoint.
4. Any known limitation is stated before students hit it.

## Stage 5: Release Review

Required review perspectives:

1. Udemy Instructor: teaching flow and student followability.
2. Godot Expert: technical correctness and implementation sequence.
3. Project Lead: scope, dependencies, risks, and go / no-go decision.

Go criteria:

1. The course scope still matches the brief.
2. Every chapter has a visible result.
3. The paired Godot project runs at each checkpoint.
4. Student exercises are feasible from the taught material.
5. Advanced systems are not introduced before the student needs them.
6. Each major module is proven by at least two uses or one extension exercise.

No-go criteria:

1. A chapter needs hidden Godot knowledge outside the prerequisites.
2. A chapter requires replacing a previous system without a teaching reason.
3. The reusable module boundary is unclear.
4. The reference project cannot be run or verified from documented steps.
5. The course has expanded into excluded first-version scope.
6. A module is introduced as architecture before students see the gameplay problem it solves.
