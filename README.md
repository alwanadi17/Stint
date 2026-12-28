# Stint

A small template for building software with several AI models, each doing what it's cheapest at:

- **Orchestrator** — the main session, on a strong model. It talks with you, does small changes itself, and plans and delegates the big ones.
- **Coder** — a subagent on a coding model, for repetitive bulk work and planned tasks.
- **Tester** — a subagent on a cheap model that checks planned tasks, screenshots included, with a fresh context.

Work is sized before it starts, so a logo swap doesn't cost two subagents:

| Scale | Example | Handled by |
|---|---|---|
| Talk | "What do you think of this layout?" | Answer only, no code until you say "gas" |
| Small | Change a colour, swap a file | Orchestrator, directly |
| Bulk | Rename a prop in 40 files | Coder, diff checked by the Orchestrator |
| Large | A new page or feature | `PLAN.md` → Coder → Tester, task by task or as a sprint |

## Quick start

1. Copy `AGENTS.md`, `PLAN.md`, `.agents/` and `.claude/` into your project root.
2. Open Claude Code there and start talking. On the first run it sets up `.agents/PROJECT.md` with you.
3. For big work, plan it together until it's settled, then say "gas" for one task, or approve a sprint to run several in a row.
4. Commit when you're happy; the Orchestrator suggests a Conventional Commits message.

Using another agent (Gemini, GPT, GLM, …)? Each role file in `.agents/roles/` ends with a prompt you can paste in.

## What's included

```
AGENTS.md                 the whole manual: roles, scales, the Large loop
PLAN.md                   Large tasks + their handoff between roles
PLAN-archive.md           old DONE task details (created when needed)
.agents/
  PROJECT.md              project facts, commands, red lines
  roles/                  orchestrator.md, coder.md, tester.md
  stamp.sh                evidence stamp, so results are reused instead of re-run
  decisions/_template.md  ADR template, for hard-to-reverse decisions only
.claude/agents/           Coder and Tester subagents
.claude/hooks/            SessionStart hook: role reminder, first-run notice, Checklist
.claude/settings.json     registers the hook
```

## History

Stint used to be called HADP (Hierarchical Agentic Development Pipeline). v1 had six roles, eleven workflow triggers, handoff packets, per-role report archives and a compliance script. It was too heavy to use, so v2 cut it down to this. The full v1 is still available at the git tag `v1-full`.

## License

MIT — see `LICENSE`.
