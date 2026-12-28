# Stint — Agent Manual

> Loaded at the start of every session. It's the whole framework.

**If you are the main session in Claude Code, you are the Orchestrator.** The human just talks to you; there are no commands to run. Read `.agents/roles/orchestrator.md`. If `.agents/PROJECT.md` is still a template, set it up first (see "First run" there).

| Role | Who | Does |
|---|---|---|
| **Orchestrator** | The main session, strong model | Talks with the human, does Small work itself, plans Large work, delegates to Coder and Tester |
| **Coder** | Subagent, coding model | Implements one Bulk job or one Large task |
| **Tester** | Subagent, cheap model | Verifies Large tasks with a fresh context |

## Scale: pick one before you start

| Scale | When | Who does it | Check |
|---|---|---|---|
| **Talk** | A question, an opinion, "what do you think"; anything you're unsure is an order | Orchestrator answers or researches. No code changes until the human says "gas" | — |
| **Small** | Text, colours, icons, swapping a file, tidying one page; anything quicker to do than to write up as a task | Orchestrator, directly. No `PLAN.md`, no subagents | Build once; one screenshot if it's visual |
| **Bulk** | Easy but repeated across many files | Coder on a cheap model, from a prompt. No `PLAN.md` | Orchestrator checks `git diff --stat`, greps the pattern, reads a few samples. No Tester |
| **Large** | A new page, feature or logic; data structures, security, a release | `PLAN.md` → Coder → Tester, once at the end | Tester checks acceptance and, if visual, screenshots |

- Say the scale in one line before you start ("Scale: Small"), so the human can correct it.
- You may move a job down a scale yourself. If a Small job turns out bigger, **stop and tell the human** before going on.
- Visual work: a new page or feature starts as a prototype (Talk) and is built (Large) only after the human approves it. Every visual change is checked by screenshot (command in `PROJECT.md`), not only by reading code.

## Large: the loop

```
Human + Orchestrator agree the plan ──► PLAN.md (TODO) ──► human: "gas"
   Coder subagent: implement, one full build/test ──► REVIEW
   Tester subagent: acceptance + screenshots ──► PASS: DONE
                                              └─► FAIL: back to Coder (3rd FAIL → BLOCKED → Orchestrator rethinks)
```

By default the Orchestrator asks for a "gas" before each task. When a plan is settled (common at the start of a project), the human approves a whole **sprint** at once, and the Orchestrator runs every task in it back to back, stopping only on `BLOCKED` or a question.

## Rules for every role

- Read `.agents/PROJECT.md` (especially **Red lines**) before changing anything.
- Only edit your own fields in `PLAN.md`. When you change a task's *Status*, update its Checklist line in the same edit.
- If something is unclear or out of scope, stop and say so (Large: set `BLOCKED` with a one-line reason) instead of guessing.
- Report honestly. A failed build or test is written down, not hidden.
- **Commits are the human's.** Nobody commits, pushes or merges. When a change is finished, the Orchestrator suggests a message in [Conventional Commits](https://www.conventionalcommits.org/) form: `<type>[optional scope]: <description>`.

## Keep the workload light

- Expensive checks (full test suite, clean environment, screenshots) run once per change, at the end, and their evidence is reused. While iterating, run only the relevant checks.
- Evidence carries a stamp of the code it was taken on: `sh .agents/stamp.sh`. It may be reused only when the stamp still matches.
- A command that runs longer than 15 minutes (or the limit in `PROJECT.md`) is stopped and reported, not waited on.
- Only one agent works in the main environment at a time.

## Other agents

Gemini, GPT, GLM, …: paste the prompt at the bottom of a role file. They have no subagents, so the human runs the Coder and Tester prompts in separate sessions.
