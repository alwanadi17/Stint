# HADP — Hierarchical Agentic Development Pipeline

A small template for building software with several AI models, each doing what it's cheapest at:

- **Orchestrator** — the main session, on an expensive high-reasoning model. It plans tasks, delegates them, commits what passes, and keeps memory, time and tokens in check.
- **Coder** — a subagent on a coding-focused model that implements one task.
- **Tester** — a subagent on a cheap model that verifies each task with a fresh context.

They never share a chat. Everything passes through one file: `PLAN.md`. Its Checklist at the top shows where every task stands.

## Quick start

1. Copy `AGENTS.md`, `PLAN.md`, `.agents/` and `.claude/` into your project root.
2. Run `/hadp-init` in Claude Code (or fill in `.agents/PROJECT.md` by hand).
3. Just ask: "add login with email". The main session is already the Orchestrator: it plans the tasks and shows you the first one.
4. Say OK, and it runs the Coder and then the Tester, and commits when the task passes. For a settled plan, say "sprint TASK-003 to TASK-007" to run several tasks without stopping.
5. Review the commits, merge, and run any *Deploy steps*.

The Orchestrator picks each task's model and effort (`Run: coder sonnet/medium · tester haiku/low`) and launches the subagents with exactly that. Commits follow Conventional Commits (`feat(auth): add login form`).

Using another agent (Gemini, GPT, GLM, …)? Each role file in `.agents/roles/` ends with a prompt you can paste in.

## What's included

```
AGENTS.md                 the whole manual — start here
PLAN.md                   task list + handoff channel
PLAN-archive.md           old DONE task details (created by the Orchestrator when needed)
.agents/
  PROJECT.md              project facts and red lines
  roles/                  orchestrator.md, coder.md, tester.md
  decisions/_template.md  ADR template, for hard-to-reverse decisions only
.claude/skills/           /hadp-init, /hadp-orchestrator, /hadp-coder, /hadp-tester
.claude/agents/           Coder and Tester subagents
.claude/hooks/            SessionStart hook that shows the Checklist
.claude/settings.json     registers the hook
```

## How a task moves

```
TODO → (human OK) → DOING → REVIEW → DONE → commit
                               │
                               └─ FAIL → TODO (3rd fail → BLOCKED → back to Orchestrator)
```

## History

v1 had six roles, eleven workflow triggers, handoff packets, per-role report archives and a compliance script. It was too heavy to use, so v2 cut it down to this. The full v1 is still available at the git tag `v1-full`.

## License

MIT — see `LICENSE`.
