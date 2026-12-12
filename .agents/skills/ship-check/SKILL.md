---
name: ship-check
description: Run every check and the security list before the app goes online. Use when the owner asks to check, ship, deploy, publish or share the link.
---

# Ship check

1. If the `launch` skill has not been run yet, run it first.
2. Go through every line of `CHECKS.md`. Report each one as PASS or FAIL. If you can run commands, also run `./check.sh`.
3. Go through every line of `docs/security.md`. Report each one as OK or RISK, with one sentence on why.
4. Do not fix anything yet. List the FAIL and RISK lines, most serious first.
5. Ask the owner which one to fix first. Fix the cause, never the check.
6. When everything passes, say "Green" and tell the owner the folder to put online, `app/`, and point them to `docs/deploy.md`.
