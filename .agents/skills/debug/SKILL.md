---
name: debug
description: Find and fix the cause when something is broken, an error shows, or a fix did not work. Use when the owner says "it doesn't work", pastes an error, or the same problem came back.
---

# Debug

1. Reproduce it first. Write the exact steps that show the problem. If you cannot make it happen, ask the owner for the steps or a screenshot.
2. Read the whole error: the browser console, the terminal, the server log. Quote the first real line to the owner.
3. Say the cause in one sentence before changing any code (rule 9 in `AGENTS.md`). If you are not sure, say what you will check to find out.
4. Change one thing at a time. Then try the steps again.
5. Fix the cause, not the symptom. Never hide an error, delete a check or turn off a test to make it go away.
6. If two tries did not fix it, stop. List what you tried and what you learned, and suggest starting a fresh chat with that summary.
7. When it works, tell the owner what was wrong, what changed, and how to see that it is fixed.
