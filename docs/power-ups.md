# Power-ups: MCP, skills and plugins

Your AI tool can do more than write code. Three things make it stronger. Add them one at a time, and only when you need them.

## MCP: give the AI hands

MCP (Model Context Protocol) is a standard plug that lets an AI tool use other apps. Without it, the AI only sees your files. With it, the AI can open a browser, read a design, or look up documentation.

How MCP helps while you build:

| Connector | What the AI can do with it | When it helps |
|---|---|---|
| Browser (for example Playwright or Chrome DevTools) | Open your page, click through it like a customer, take screenshots, read errors | Checking that a task really works, not just that the code looks right |
| Documentation (for example Context7) | Read the current docs of a library before using it | Stops the AI using old ways of doing things |
| Design (for example Figma) | Read your design and build the screen from it | You already have a design and want the page to match |
| Hosting (for example the Netlify MCP server) | Put your app online and give you the link | You want the AI to deploy for you instead of dragging the folder yourself. Setup in `docs/deploy.md` |
| Code hosting (for example GitHub) | Read issues, open pull requests | Once you work with a team |
| Database (for example Supabase) | Read your tables, suggest queries | Later, when version two stores data |

Every tool adds MCP servers in its own settings. Look for "MCP", "connectors" or "tools" in your tool's settings or docs. Some connectors need an account or a paid plan.

## Skills: saved recipes

A skill is a folder with a `SKILL.md` file: instructions the AI loads when the task matches, or when you call it by name. Write a recipe once, and the AI follows it the same way every time.

This repo comes with fourteen, in `.agents/skills/`.

How you work:

- `spec-review`: checks your spec before any code is written.
- `one-task`: builds exactly one task from the plan, nothing more.
- `debug`: finds the cause when something breaks, one change at a time.
- `explain`: explains the app, a file or a change in plain words.
- `launch`: page title, share preview card, tab icon and not-found page.
- `ship-check`: runs the checks and the security list before you put it online.

How it looks and reads:

- `design`: makes pages look designed, not generated. Inspired by Hallmark.
- `copy`: headlines, buttons and error messages in plain words.
- `responsive`: works on every screen, from a small phone to a big monitor.
- `rtl`: Arabic and right-to-left pages, and bilingual sites.

How it is built:

- `frontend`: pages, forms and buttons, with empty, loading, error and done states.
- `nextjs`: when and how to move from the plain `app/` folder to a Next.js app.
- `backend`: server code, sign-in, email and payments, checked on every request.
- `postgres`: tables, migrations and database safety (Supabase or Neon).

The last three are for version two. Start with the plain `app/` folder. Move to Next.js and Postgres only when your spec needs sign-in or saved data that other people see.

Want more design power? Hallmark is a free, open-source design skill (github.com/Nutlope/hallmark). Install it in your tool by following its README, then ask: "Use Hallmark to design the home page."

The rules in `AGENTS.md` load on their own in most tools. `CLAUDE.md` and `GEMINI.md` point Claude Code and Gemini to the same file. Google Antigravity reads `.agents/skills/` on its own. Claude Code reads `.claude/skills/`, so copy the folders there (or ask Claude Code to do it). Most other tools now support the same `SKILL.md` format; check where yours looks for them.

## Plugins: bundles

A plugin packs skills, MCP connectors and commands together, so you install them in one step. Claude Code and Antigravity both have plugins, and so do other tools. Treat a plugin like an app on your phone: install it from a source you trust and check what it can access.

## Safety rules

1. Read-only first. Let a connector read before you let it write.
2. One at a time. Add a connector, test it, then add the next one.
3. Never real customer data. Connect test data, never your live database.
4. Read before you approve. When the AI asks to use a connector, read what it is about to do.
5. Remove what you do not use. Every connector is a door into your accounts.
6. Keys stay out of the repo. Connector keys go in the tool's settings or in `.env`, never in a file you commit.
