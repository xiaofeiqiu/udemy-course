# Project Agents

These agents are local to this repository. They define the project roles used to design, build, and evaluate the Udemy course documentation and the paired Godot RPG Kit.

They are not global Codex agents. Future work in this repository should treat these files as the project-local source of truth for agent responsibilities.

## Agent Roster

1. `udemy-instructor-expert.md`
   - Owns course design, lesson flow, student experience, course scripts, exercises, and checkpoints.

2. `godot-expert.md`
   - Owns Godot 4 RPG Kit technical design, architecture, implementation paths, and validation strategy.

3. `project-lead.md`
   - Owns scope control, delivery quality, cross-agent coordination, risk review, and go / no-go decisions.

## Collaboration Rule

For major course planning work:

1. Udemy Instructor Expert reviews teaching value and student followability.
2. Godot Expert reviews technical correctness and implementation sequence.
3. Project Lead reviews scope, dependencies, risks, and next actions.

No agent should silently expand scope beyond the current course goal: a document set that lets a student follow the course step by step and complete the Godot 4 Action RPG Kit.
