---
name: hadp-init
description: One-time setup for a freshly copied HADP template — fills in .agents/PROJECT.md and the PLAN.md title. Run this before any other hadp-* skill.
disable-model-invocation: true
---

# HADP Init

## Current project file (live — may still be placeholders)
!`cat .agents/PROJECT.md`

## Repo at a glance
!`ls -a`
!`cat package.json 2>/dev/null || cat pyproject.toml 2>/dev/null || cat go.mod 2>/dev/null || cat Cargo.toml 2>/dev/null || echo "(no manifest found)"`

## What to do now
1. If this is the HADP template repo itself (README describes HADP and there's no project code), stop and tell the human this skill is for a copied project.
2. If `PROJECT.md` is already filled in, confirm with the human before overwriting.
3. Fill in what you can infer from the repo (stack, commands, structure), then ask the human — one question at a time — for the rest: what the project is, and any project-specific red lines.
4. Check the tooling against the goals below. The tools named are examples; a test runner that already has a feature counts. Ask the human whether the default 15-minute command limit fits this project.
   - Tests can run one section at a time (e.g. `--only <section>`) and list their sections (e.g. `--list`).
   - A test run ends with its duration (e.g. `Duration: N s`).
   - A test run cleans up leftovers from an earlier interrupted run when it starts.
   - Long commands are wrapped in a timeout (e.g. `timeout 900`) so the limit is enforced, not just written down.
   - CLI calls don't pay a startup cost every time (e.g. `exec` into a long-lived container instead of `run --rm`).
   - Local services restart on their own after sleep or reboot (if the project uses containers or services).
5. Write the answers into `.agents/PROJECT.md` (keep its headings, including *Fast commands* and the clean-environment paths) and replace `[PROJECT NAME]` in `PLAN.md`.
6. Summarize what changed. List each missing tooling goal from step 4 as a suggested first task.
7. Tell the human how HADP runs from here: the main session is the Orchestrator in every new session (`AGENTS.md` and the SessionStart hook take care of that). They just ask for what they want; the Orchestrator plans, asks for an OK per task (or a whole sprint), delegates to the Coder and Tester, and commits what passes. Suggest a strong model for the main session (e.g. `/model opus`), since the Coder and Tester run on the cheaper models the *Run* lines pick.
