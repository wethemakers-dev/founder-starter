---
name: frontend
description: Build or change what the customer sees and clicks: pages, forms, buttons, lists. Use for any task in the app/ folder or any screen in a Next.js app.
---

# Frontend

## Defaults

1. Plain HTML, CSS and JavaScript in `app/` until the spec needs accounts or saved data. Then see the `nextjs` skill.
2. No new library for something the browser already does (dates, forms, simple animations).
3. Use the right element: `button` for actions, `a` for links, `label` on every input, headings in order (one `h1`).

## Every screen has four states

Build all four, not just the happy one:

1. Empty: nothing here yet, and what to do first.
2. Loading: something shows while data arrives.
3. Error: says what went wrong in plain words and how to fix it. Never a raw error code.
4. Done: the result, plus the next step.

## Forms

1. Check input in the browser for speed, and again on the server for safety. Browser checks alone protect nothing.
2. Error messages sit next to the field and say how to fix it ("Phone needs 10 digits"), not just "Invalid".
3. Disable the submit button while sending, so one tap sends once.
4. Never ask for data the spec does not need.

## Before you say done

1. Check the widths in the `responsive` skill.
2. Go through it with the keyboard only: Tab, Enter, Escape.
3. Check the browser console has no red errors.
4. Tell the owner which page to open and what to click to see the change.
