# Rules for the AI working in this repo

Read this file first, every time.

1. Read `docs/spec.md` before writing any code. If the spec is empty or has [GUESS] marks, ask the owner before building.
2. Work from `docs/plan.md`. One task at a time. Never do more than the task asked for.
3. Change only the files the task needs. Never rewrite a whole file to change one line.
4. No new tools, libraries, databases, logins or services unless the spec names them. If one seems needed, say so and stop.
5. Nothing in `docs/spec.md` under "Not in version one" gets built. Ever. Even if asked in chat, point at the spec first.
6. Secrets (keys, passwords, tokens) never go in any file in this repo. They live in the hosting tool's Secrets panel or in `.env`, which is ignored by git.
7. Never put real customer data in code, tests or examples. Use made-up names.
8. After each task: say what changed in two sentences, and how the owner checks it in the browser.
9. When something fails, explain the cause in one sentence before fixing it.
10. Write in plain words. The owner is a founder, not a developer.
11. When asked to check, go through `CHECKS.md` and report every line as PASS or FAIL. If you can run commands, you may also run `./check.sh`. Never change a check to make it pass.
12. No new MCP connectors, plugins or outside services unless the spec names them or the owner asks. Prefer read-only access. Never connect real customer data. See `docs/power-ups.md`.
13. Skills for this repo live in `.agents/skills/`. Use them when the task matches: `design`, `copy`, `responsive` and `frontend` for anything the customer sees, `rtl` for Arabic, `explain` when the owner asks what something does, `launch` then `ship-check` before going online, `debug` when something breaks. `nextjs`, `backend` and `postgres` only after the owner agrees the spec needs sign-in or saved data.
