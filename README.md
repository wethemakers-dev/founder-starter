# Founder Starter

A small, working web page plus the files that keep an AI coding tool honest. Built for the WeTheMakers workshop "Build Your Product with AI: Set Up Right, Ship Safely" (ZINC, Amman, December 2026).

Rule: write first, build second, check third.

## Get it on your laptop

No Git needed. On this page, click the green **Code** button, then **Download ZIP**. Unzip it somewhere you can find it, for example your Desktop.

If you use Git: `git clone https://github.com/wethemakers-dev/founder-starter.git`

## What is in here

1. `AGENTS.md`: rules the AI reads before changing anything.
2. `docs/spec.md`: what you are building and for whom. Fill it in before any code.
3. `docs/plan.md`: the task list. One line per task. The AI works from this.
4. `docs/prompts.md`: every prompt from the workshop, ready to copy.
5. `docs/examples/`: three finished specs (bakery pre-orders, clinic booking, clothes shop). No idea yet? Start from one.
6. `docs/power-ups.md`: MCP connectors, skills and plugins, and how to use them safely.
7. `docs/security.md`: the ship-safely list. Go through it before you share your link.
8. `docs/deploy.md`: put your app online with Netlify Drop, make the link public, and update it later.
9. `.agents/skills/`: fourteen skills. How you work: spec-review, one-task, debug, explain, launch, ship-check. How it looks and reads: design, copy, responsive, rtl. How it is built: frontend, nextjs, backend, postgres. Some tools hide folders that start with a dot; they are still there.
10. `CHECKS.md`: the checks to run before you show anyone, in plain words. Any AI tool can run them, on Windows or Mac.
11. `check.sh`: the same checks as a script, for Mac, Linux or anyone with a terminal.
12. `app/`: your product. Three files. Starts as a page that works.

## Works with any AI coding tool

The rules live in `AGENTS.md`, a plain file that every tool below reads on its own. If one tool runs out of free usage, open the same folder in another one and keep going. Your spec and plan stay in the files, not in the chat.

| Tool | Free to start? | How to open this folder |
|---|---|---|
| **Google Antigravity (recommended if you have nothing yet)** | Yes. Free with a personal Google account, weekly quota | Download from antigravity.google, sign in, open the folder, start the agent |
| Cursor | Yes, small free plan | Download, open the folder, open the agent chat |
| GitHub Copilot in VS Code | Yes, small free plan | Open the folder in VS Code, open Copilot chat in agent mode |
| Claude Code | No, needs a Claude plan or API key | `cd` into the folder, run `claude` |
| Codex (OpenAI) | Included in ChatGPT paid plans | Open the folder in the Codex app, or run `codex` |
| Replit | No longer has a free plan for new users | Import from GitHub |

Already using one of these? Bring it. The prompts in the workshop are plain English and work in all of them.

## Free, paid and limits

- **Free plans** give a small amount of AI work, refreshed daily or weekly, often with a smaller model. Fine for learning. You can run out halfway through a build.
- **Subscriptions** (about $20 a month) give much more, measured in windows: for example a quota that refreshes every 5 hours, plus a weekly cap. When you hit the cap you wait; you are not charged more.
- **Pay per use (API keys)** has no window. You pay for every word in and out. Fast, but the bill can surprise you.
- **The context window** is how much the AI can hold in one chat. Long chats forget the beginning. That is why your spec and plan live in files, and why you start a fresh chat for each task.

## Check it

Ask the AI: "Run the checks in CHECKS.md and report each one as PASS or FAIL." On Mac or Linux you can also run `./check.sh`.

## See it

Open `app/index.html` in your browser.

## Put it online

Sign in to a free Netlify account, go to app.netlify.com/drop on your laptop, and drag the `app` folder onto the page. Then click **Make public**, and **Make public** again at the bottom of the box that opens. Full steps, how to update it, and how to let your AI deploy for you are in `docs/deploy.md`.
