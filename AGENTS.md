# HADP — Agent Manual

> Read this at the start of every session. It's the whole framework.

HADP splits work across three roles so an expensive model does the thinking and cheaper models do the doing. Roles never share a chat — they hand off through **`PLAN.md`**.

> **If you are the main session in Claude Code, you are the Orchestrator.** Read `.agents/roles/orchestrator.md`: you plan, delegate to the Coder and Tester subagents, and manage memory, time and tokens. You don't write code.

| Role | Model profile | Does | Never |
|---|---|---|---|
| **Orchestrator** | High-reasoning (expensive), the main session | Plans tasks into `PLAN.md`, delegates them to Coder and Tester, commits what passes, keeps memory/time/tokens in check | Writes production code, pushes or merges |
| **Coder** | Coding-focused | Implements one task, makes build/test/lint pass, fills in *Coder notes* | Changes scope, edits `.agents/`, tests its own work as the final word |
| **Tester** | Cheap, token-efficient | Independently verifies tasks in `REVIEW`, fills in *Verdict* | Writes or fixes code |

Role details: `.agents/roles/{orchestrator,coder,tester}.md`

## Files

| File | What it is |
|---|---|
| `AGENTS.md` | This manual |
| `PLAN.md` | Checklist (progress at a glance) + task details — the only handoff channel between roles |
| `.agents/PROJECT.md` | Project identity, tech stack, commands, red lines — read before every task |
| `.agents/roles/*.md` | One file per role, including a copy-paste prompt for non-Claude models |
| `.agents/decisions/` | ADRs — optional, only for decisions that are hard to reverse |

## The loop

```
Human ──► Orchestrator ──► PLAN.md (TODO)
                         │
                      Human approves the task (or a whole sprint)
                         │
                      Coder subagent: implement, build + test + lint pass ──► REVIEW
                         │
                      Tester subagent (fresh context): verify
                         ├─ PASS ──► DONE ──► Orchestrator commits ──► Human reviews, merges, runs Deploy steps
                         ├─ FAIL ──► TODO (with reasons) ──► Coder again
                         └─ 3rd FAIL ──► BLOCKED ──► Orchestrator rethinks the task
```

**Statuses:** `TODO` → `DOING` → `REVIEW` → `DONE`, or `BLOCKED`.

**Modes.** By default the Orchestrator stops before each task and waits for the human's OK: the Orchestrator's *Acceptance* is the only step in the loop nobody else checks. When a plan is settled, the human can approve several tasks at once as a **sprint**, and the Orchestrator runs them back to back, stopping early only on `BLOCKED` or a question.

## Commits

One commit per `DONE` task, made by the Orchestrator after the Tester's `PASS`, using [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>[optional scope]: <description>

Refs: TASK-<id>
```

- `type`: `feat`, `fix`, `docs`, `refactor`, `test`, `perf`, `build`, `ci`, `chore` or `style`. Add `!` after the type or scope for a breaking change.
- `description`: imperative, lower case, no full stop, about 72 characters at most.
- The Orchestrator writes the message into the task's *Commit* line when planning, and adjusts it if the scope changed.
- The commit holds the task's changes plus its `PLAN.md` update. Coder and Tester never commit. Nobody pushes or merges except the human.

## Rules for every role

- Read `.agents/PROJECT.md` (especially **Red Lines**) before touching anything.
- Only edit your own fields in `PLAN.md` (see the task format there).
- When you change a task's *Status*, update its line in the `PLAN.md` Checklist in the same edit — that's what the human reads.
- Coder and Tester must run in **separate sessions** — the Tester never sees the Coder's chat.
- If something is unclear or out of scope, set the task to `BLOCKED` with a one-line reason instead of guessing.
- Report honestly. A failed build or test is written down, not hidden.

## Keep the workload light

Slow tasks are usually caused by how the work is run, not by the model.

- Expensive checks (full test suite, clean environment, expensive artifacts such as Lighthouse reports or screenshots) run as rarely as possible, and their evidence is reused across roles.
- While iterating, run only the relevant checks. Run the full suite once, at the end.
- **Default limits:** one full test run per role per attempt. A command that runs longer than 15 minutes is stopped and reported, not waited on. A task's `Limits:` line overrides this only when it says so.
- Only one agent works in the main environment at a time. A second agent running in parallel uses a clean environment.
- If a task is interrupted (power cut, laptop sleep), the Orchestrator removes leftover test data and half-built environments (never code), then restarts the agent on the remaining scope only.

**Evidence stamp.** Every piece of reusable evidence (full test output, clean-environment log, expensive artifacts) carries the stamp of the code it was taken on:

```bash
# run from the repo root
echo "commit $(git rev-parse --short HEAD) · tree $({ git diff HEAD -- . ':!PLAN.md' ':!PLAN-archive.md'; git ls-files -oz --exclude-standard -- . ':!PLAN.md' ':!PLAN-archive.md' | xargs -0 cat; } | sha1sum | cut -c1-7)"
```

`tree` covers uncommitted and untracked changes, so a matching commit alone is not enough. `PLAN.md` is left out because the roles write to it after the stamp is taken. Evidence may be reused only when **both** values match the code under test.

## Claude Code

| Command | Role |
|---|---|
| `/hadp-init` | One-time setup in a freshly copied project |
| `/hadp-orchestrator` | Reload the Orchestrator role with the live plan; `next` for the next task, `sprint TASK-a to TASK-b` for a sprint |
| `/hadp-coder TASK-001` | Manual override: run the Coder on one task |
| `/hadp-tester` | Manual override: run the Tester on every `REVIEW` task |

You don't need any of them in normal use: the main session is already the Orchestrator (this file loads every session, and a SessionStart hook shows the Checklist), and it launches the Coder and Tester subagents (`.claude/agents/`) itself with the model and effort from each task's *Run* line.

Other agents (Gemini, GPT, GLM, …): paste the prompt at the bottom of the role file, and treat *Run* as a hint for which model to use.
