# Project — [PROJECT NAME]

> Every role reads this before every task. Keep it short and current.

## What this is

[One paragraph: what the project does and who it's for.]

## Tech stack

- **Language / framework**: [e.g. TypeScript + React]
- **Data**: [e.g. PostgreSQL]
- **Deployment**: [e.g. Vercel]

## Commands

```bash
[npm run build]   # must pass before a task goes to REVIEW
[npm run test]
[npm run lint]
[npm run dev]
```

## Fast commands

- Full test: `[command]` (about [N] s)
- One section: `[command] --only <section>`; `[command] --list` shows the section names
- Default limit override: [none, or e.g. "build may take 25 min"]

## When a clean environment is required

Only when the task changes setup/install scripts, seed/demo data, registration or activation (schema, data types, default options), or container config. Every other task uses the main environment.

Paths that require a clean environment (the Tester matches these against `git diff --name-only`):

```
[docker-compose*.yml]
[scripts/setup*]
[seed/**]
```

## Structure

```
src/        # [what lives here]
```

## Conventions

- [e.g. Follow the patterns in neighbouring files.]

## Red lines

Breaking one of these is an automatic FAIL.

- Never commit secrets, API keys or credentials.
- Never mark a task `REVIEW` if build, tests or lint fail.
- Never add a dependency without a one-line reason in *Coder notes* (or an ADR if it's significant).
- Never delete or overwrite data without a rollback path.
- Never break an existing public URL or API without an Orchestrator decision.
- Coder and Tester never edit files under `.agents/`.
- [Project-specific red line]
