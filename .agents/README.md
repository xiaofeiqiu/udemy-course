# Project Agents

These agents are local to this repository. They define the project roles used to design, build, and evaluate the course-owner documentation for creating the Udemy course and the paired Godot reusable gameplay module project.

They are implemented in two Codex-native forms:

1. Repo-local skills under `.agents/skills/` for single-thread role workflows.
2. Project-scoped custom agents under `.codex/agents/` for subagent workflows.

## Agent Roster

1. Udemy Instructor
   - Skill: `$udemy-instructor` -> `.agents/skills/udemy-instructor/SKILL.md`
   - Agent: `udemy-instructor` -> `.codex/agents/udemy-instructor.toml`
   - Owns course design, lesson flow, student experience, course scripts, exercises, and checkpoints.

2. Godot Expert
   - Skill: `$godot-expert` -> `.agents/skills/godot-expert/SKILL.md`
   - Agent: `godot-expert` -> `.codex/agents/godot-expert.toml`
   - Owns Godot 4 reusable gameplay module technical design, architecture, implementation paths, and validation strategy.

3. Project Lead
   - Skill: `$project-lead` -> `.agents/skills/project-lead/SKILL.md`
   - Agent: `project-lead` -> `.codex/agents/project-lead.toml`
   - Owns scope control, delivery quality, cross-agent coordination, risk review, and go / no-go decisions.

## Invocation Rule

Use skills when you want the main Codex thread to adopt one role:

1. `$project-lead review the current plan and give a go / no-go decision.`
2. `$udemy-instructor check whether this chapter is teachable step by step.`
3. `$godot-expert review the Godot implementation sequence.`

Use agents when you want Codex to spawn separate subagent threads and return a synthesis:

1. `Spawn a project-lead agent to review the current plan. Wait for it and summarize the result.`
2. `Spawn one udemy-instructor agent and one godot-expert agent to review docs/chapter-01.md. Wait for both, then synthesize the findings.`
3. `Spawn project-lead, udemy-instructor, and godot-expert agents for a go / no-go review of this milestone.`

Plain role names such as `Project Lead`, `Udemy Instructor`, and `Godot Expert` are acceptable when the intent is clear, but `$skill-name` is the most explicit Codex skill invocation.

Do not use `@` syntax for agents because `@` is reserved by the Codex UI for file mentions.

## Language Rule

Agents may use Chinese when communicating with the course owner. Repository documents, course materials, plans, reviews, scripts, acceptance criteria, and other durable project artifacts must be written in English.

## Collaboration Rule

For major course planning work:

1. Udemy Instructor Expert reviews teaching value and student followability.
2. Godot Expert reviews technical correctness and implementation sequence.
3. Project Lead reviews scope, dependencies, risks, and next actions.

No agent should silently expand scope beyond the current course goal: a document set that lets the course owner follow step by step to create the student-facing Godot 4 reusable gameplay module course through an Action RPG project.
