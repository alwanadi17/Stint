# Plan — [PROJECT NAME]

> The only handoff channel between roles. Orchestrator writes tasks, Coder fills *Coder notes*, Tester fills *Verdict*.
> Whoever changes a task's *Status* updates its Checklist line in the same edit.
> Details of old `DONE` tasks move to `PLAN-archive.md`; their Checklist lines stay here.

## Checklist

> `[ ]` TODO · `[~]` DOING / REVIEW · `[x]` DONE · `[!]` BLOCKED — anything besides TODO/DONE goes in brackets, e.g. `(REVIEW)`, `(FAIL #1)`.

_No tasks yet._

<!--
Example:
- [x] TASK-001: Setup auth
- [~] TASK-002: Login form (REVIEW)
- [ ] TASK-003: Logout (FAIL #1)
- [!] TASK-004: Payment (BLOCKED)
-->

## Context

_Orchestrator: a few lines on the current goal and anything the Coder/Tester should know about the codebase._

## Tasks

_No tasks yet. Ask the Orchestrator (the main session) for the first one._

<!--
Task format (copy for each new task):

### TASK-001: Short title
Status: TODO | DOING | REVIEW | DONE | BLOCKED
Spec: What to build and why, in 1–3 sentences.
Acceptance:
- [ ] Specific, testable criterion
- [ ] Build, tests and lint pass
Files: path/to/file — what changes
Run: coder sonnet/medium · tester haiku/low
Clean env: required | no — short reason
Deploy steps: none | manual steps after merge (settings, data, migrations, …)
Limits: (only if different from the AGENTS.md default)
Commit: feat(scope): short imperative description
Coder notes: _(Coder: what changed, final build/test/lint results with Duration, evidence stamp)_
Verdict: _(Tester: PASS or FAIL #n, then findings marked "blocking" or "note")_
-->
