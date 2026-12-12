---
name: nextjs
description: Move from the plain app/ folder to a Next.js app, or work inside one. Use only when the spec needs accounts, saved data shared between people, or pages built from a database, and the owner agreed to the move.
---

# Next.js

## Is it time?

Stay with the plain `app/` folder if the app works without logins and without shared data. Move to Next.js when the spec needs one of these:

- People sign in.
- Data is saved and other people see it (orders, bookings, stock).
- Something must run on a server (sending email, taking payments, calling an AI with a secret key).

Tell the owner in one sentence why the move is needed, and wait for a yes (rule 4 in `AGENTS.md`).

## Starting

1. Create it with `npx create-next-app@latest`, using TypeScript, the App Router and the default settings. Do not hand-write the setup.
2. Move the existing screens over one page at a time. The old `app/` folder stays until the new app does everything it did.
3. Check the installed Next.js version in `package.json` and read the docs for that version before using a feature. Next.js changes often. For example, in version 16 `middleware.ts` became `proxy.ts`.

## Rules

1. Pages are server components by default. Add `"use client"` only to the small parts that need clicks or typing.
2. Secrets are read on the server only. Anything starting with `NEXT_PUBLIC_` is sent to every visitor's browser, so it never holds a key or a password.
3. Server Actions and route handlers are public addresses on the internet. Inside each one: check who is signed in, check they may do this, check the input. Every time.
4. Sign-in uses a provider (for example Supabase Auth, Clerk or Auth.js). Never hand-build passwords.
5. Keep secrets in `.env.local` while building and in the hosting tool's settings when online. `.env*` files stay out of git.
6. Deploy to a host that runs Next.js (for example Netlify or Vercel). Netlify Drop is for the plain `app/` folder only.

## Before you say done

1. `npm run build` passes with no errors.
2. The owner can open the page, sign in if needed, and do the task in the browser.
