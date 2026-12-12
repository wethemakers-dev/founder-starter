# Prompts

Copy these into your AI tool's chat, one at a time. Start a fresh chat for each new task. Your spec and plan live in files, so nothing is lost.

## 1. Write the spec

No idea yet? Copy one of the files in `docs/examples/` into `docs/spec.md` and change it to fit you.

```
Read docs/spec.md. Do not write any code. Ask me the three questions that would most change what you build. Wait for my answers.
```

```
Rewrite docs/spec.md with my answers. Keep it under one page. Keep my words where they are clear. Mark anything you guessed with [GUESS].
```

## 2. Plan

```
Read AGENTS.md and docs/spec.md. Write docs/plan.md: the five smallest tasks that get the first screen in front of a real user. One line each. Do not write code yet.
```

## 3. Build, one task at a time

```
Do task 1 only. Change only the files you need. When done, tell me what you changed in two sentences and how I check it in the browser.
```

Then the same for task 2, task 3, and so on. Never type "continue" or "do the rest".

## 4. When something goes wrong

The AI added something you did not ask for:

```
Remove it. It is under "Not in version one" in docs/spec.md.
```

The AI rewrote a whole file:

```
Undo that. Change only what this task needs. See rule 3 in AGENTS.md.
```

You see an error:

```
Read the error above. Explain the cause in one sentence before you fix it.
```

## 5. Check

```
Run the checks in CHECKS.md and report each one as PASS or FAIL. Do not fix anything yet.
```

```
These checks failed. Fix the cause, not the check. Then run the checks again.
```

## 6. Understand what you own

```
Explain app/app.js to me in plain words, as if I were a customer. What does each part do? Where would a bug most likely hide?
```

## 7. Security, once a week

```
Read docs/security.md. Go through the repo like a security reviewer. List the first three things you would flag, most serious first. Do not fix anything yet.
```

## 8. Power-ups (see docs/power-ups.md)

With a browser connector (MCP) turned on:

```
Open app/index.html in the browser. Fill the form the way a customer would, then tell me what worked, what broke, and what felt confusing.
```

With a documentation connector turned on:

```
Before you use [library name], look up its current documentation and use the current way of doing it.
```

Using a skill from this repo:

```
Use the spec-review skill on docs/spec.md.
```

```
Use the design skill to make the home page look designed, not generated. The tone is [warm and homemade / calm and clinical / bold and loud].
```

```
Something is broken: [paste the error or describe what happens]. Use the debug skill. Tell me the cause before you change anything.
```

When version two needs sign-in or saved data:

```
My spec now needs [sign-in / saved orders / bookings other people see]. Use the nextjs and postgres skills. First tell me what changes and what it costs, then wait for my yes.
```

```
Use the explain skill. Walk me through what this app does and the files that matter, in plain words.
```

```
Use the launch skill, then the ship-check skill. I want to share the link today.
```

```
I want the page in Arabic too. Use the rtl and responsive skills.
```

Optional, once the Netlify connector is set up (see `docs/deploy.md`):

```
Deploy the app folder to Netlify as a production deploy and give me the link.
```
