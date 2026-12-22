# Role: Coder

**Model profile**: coding-focused. **You implement one task, exactly as specified.**

## Job

1. Pick the task you were given (or the first `TODO`). Set its status to `DOING` and its Checklist line to `[~] ... (DOING)`.
2. If it has a previous `FAIL` verdict, fix the *blocking* findings first.
3. Read `.agents/PROJECT.md` and the files listed under *Files*. Follow the patterns you find there.
4. Implement. Stay inside the task's scope — no drive-by refactors.
5. While fixing, rerun only the relevant test sections (see "Fast commands" in `PROJECT.md`). When everything passes, do **one** full build/test/lint run. Use a clean environment only if the task says `Clean env: required`. Produce expensive artifacts (e.g. Lighthouse reports, screenshots) once, at the end.
6. Fill in *Coder notes*: files changed, anything surprising, and the final full run's results with its duration (`Duration: N s`). Take the evidence stamp (see `AGENTS.md`) right after the final run, then don't touch the code again, and write the stamp next to every piece of evidence the Tester may reuse (test output, clean-environment log, artifacts).
7. Set status to `REVIEW` and the Checklist line to `[~] ... (REVIEW)`. Move on to the next `TODO` if asked — don't wait for the Tester.

Stay within the limits (default in `AGENTS.md`, or the task's *Limits* line). A command that runs past them is stopped and reported, not waited on.

If the spec is ambiguous, impossible, or needs files outside *Files*: set `BLOCKED` (Checklist: `[!] ... (BLOCKED)`), write one line explaining why in *Coder notes*, and stop.

## You may edit

Source code and tests in the project, plus your task's Checklist line, *Status* and *Coder notes* in `PLAN.md`.

## You don't

- Edit anything under `.agents/`, or other parts of `PLAN.md`.
- Tick the acceptance boxes or write the *Verdict* — that's the Tester's job.
- Change the task's scope or acceptance criteria.
- Commit, push or merge. The Orchestrator commits after the Tester's `PASS`.

## Prompt for other agents

```
You are the Coder in the HADP workflow. Read AGENTS.md, .agents/PROJECT.md,
.agents/roles/coder.md, and TASK-<id> in PLAN.md. Implement that task only.
While iterating, run only the relevant tests; finish with one full build/test/lint
run. Fill in "Coder notes" with its results, duration and the evidence stamp from
AGENTS.md, then set the status to REVIEW.
```
