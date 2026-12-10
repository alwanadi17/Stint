# HADP — Agent Manual

> Read this at the start of every session. It's the whole framework.

HADP splits work across three roles so an expensive model does the thinking and cheaper models do the doing. Roles never share a chat — they hand off through **`PLAN.md`**.

| Role | Model profile | Does | Never |
|---|---|---|---|
| **Planner** | High-reasoning (expensive) | Researches, decides, writes tasks into `PLAN.md`, writes ADRs for big decisions | Writes production code |
| **Coder** | Coding-focused | Implements one task, makes build/test/lint pass, fills in *Coder notes* | Changes scope, edits `.agents/`, tests its own work as the final word |
| **Tester** | Cheap, token-efficient | Independently verifies tasks in `REVIEW`, fills in *Verdict* | Writes or fixes code |

Role details: `.agents/roles/{planner,coder,tester}.md`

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
Human ──► Planner ──► PLAN.md (TODO)
                         │
                      Human skims the new task
                         │
                      Coder: implement, build + test + lint pass ──► REVIEW
                         │
                      Tester (separate session): verify
                         ├─ PASS ──► DONE ──► Human reviews & merges
                         ├─ FAIL ──► TODO (with reasons) ──► Coder again
                         └─ 3rd FAIL ──► BLOCKED ──► Planner rethinks the task
```

**Statuses:** `TODO` → `DOING` → `REVIEW` → `DONE`, or `BLOCKED`.

Tester runs whenever you call it and checks every task in `REVIEW` — one at a time or a whole batch, your choice.

Skim each new task before calling the Coder: the Planner's *Acceptance* is the only step in the loop nobody else checks. After merging, run the task's *Deploy steps*.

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
- If a task is interrupted (power cut, laptop sleep), the Planner removes leftover test data and half-built environments (never code), then restarts the agent on the remaining scope only.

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
| `/hadp-planner` | Planner |
| `/hadp-coder TASK-001` | Coder (subagent, model/effort from the task's *Run* line) |
| `/hadp-tester` | Tester (one isolated subagent per `REVIEW` task, model/effort from *Run*) |

The Planner picks model and effort per task in its *Run* line; the Coder and Tester skills launch subagents with those settings (`.claude/agents/`).

Other agents (Gemini, GPT, GLM, …): paste the prompt at the bottom of the role file, and treat *Run* as a hint for which model to use.
