---
name: spec-review
description: Review docs/spec.md before any code is written. Use when the owner asks to review, check or improve the spec, or before writing the plan.
---

# Spec review

1. Read `docs/spec.md`. Do not write or change any code.
2. Check each section against this list and report each line as OK or MISSING:
   - Section 1 names one user, one job and one reason, in one sentence.
   - Section 2 describes one first screen, with no menus or settings.
   - Section 3 is one sentence a stranger could check.
   - Section 4 lists at least three things that will not be built in version one.
   - Section 5 has the words to use and the words to avoid.
   - No `[GUESS]` marks and no `...` left.
3. Then ask the owner the three questions that would most change what gets built. Wait for the answers.
4. Only after the owner answers, offer to rewrite the spec. Keep the owner's words where they are clear.
