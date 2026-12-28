# Project — [PROJECT NAME]

> Every role reads this before every job. Keep it short and current.

## What this is

[One paragraph: what the project does and who it's for.]

## Tech stack

- **Language / framework**: [e.g. TypeScript + React]
- **Data**: [e.g. PostgreSQL]
- **Deployment**: [e.g. Vercel]

## Commands

```bash
[npm run build]                    # must pass before anything counts as done
[npm run test]                     # full run (about [N] s)
[npm run test -- <section>]        # one section, while iterating
[npm run lint]
[npm run dev]
[screenshot command]               # e.g. one page at 1280 and 390 px wide, for visual checks
```

Command limit: [15 minutes, or e.g. "build may take 25 min"]

## Clean environment

Only for changes to setup/install scripts, seed/demo data, registration or activation (schema, data types, default options), or container config. Paths that need one:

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
- Never call something done if build, tests or lint fail.
- Never add a dependency without saying why (or an ADR if it's significant).
- Never delete or overwrite data without a rollback path.
- Never break an existing public URL or API without asking the human.
- Coder and Tester never edit files under `.agents/`.
- [Project-specific red line]
