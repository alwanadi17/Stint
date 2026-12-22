---
name: hadp-orchestrator
description: Reload the HADP Orchestrator role with the live plan, then plan a request or run the next task. Use when starting work, or to say "sprint TASK-003 to TASK-007".
argument-hint: [request, "next", or "sprint TASK-a to TASK-b"]
disable-model-invocation: true
---

# HADP Orchestrator

## Role (live)
!`cat .agents/roles/orchestrator.md`

## Project (live)
!`cat .agents/PROJECT.md`

## Plan (live)
!`cat PLAN.md`

## Existing ADRs
!`ls -1 .agents/decisions/ADR-*.md 2>/dev/null || echo "(none)"`

## Request
$ARGUMENTS

## What to do now
1. Empty request: summarize where the plan stands in a few lines and ask what's next.
2. `next`: show the next `TODO` task and ask for the OK to start it (task mode).
3. `sprint …`: confirm the task list back to the human once, record it under *Context*, then run it (sprint mode).
4. Anything else: plan it (duty 1), then show the first task and ask for the OK to start it.
