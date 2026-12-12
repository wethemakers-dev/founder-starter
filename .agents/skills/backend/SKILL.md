---
name: backend
description: Anything that runs on a server: saving data, sign-in, sending email, payments, calling outside services or an AI with a secret key. Use for any server code, API route, Server Action or webhook.
---

# Backend

## Before you build

1. Name the data the spec needs, field by field. Store nothing else.
2. Name who may do what: a visitor, a signed-in customer, the owner. Write it in `docs/plan.md` before the code.
3. Prefer a managed service over your own server code for sign-in, payments and email.

## Rules for every server route or action

1. Check who is asking. No signed-in user where one is needed: stop.
2. Check they may touch this record (their own order, not someone else's).
3. Check the input: type, length, allowed values. Reject the rest with a clear message.
4. Secrets come from environment variables. Never in code, never sent to the browser, never in logs.
5. Errors: log the detail on the server, show the customer a plain sentence. Never show a stack trace.
6. Anything that sends email, SMS or money can be abused. Add a limit (for example five tries a minute) before it goes online.
7. Webhooks (Stripe, forms) check the signature the sender provides before trusting the message.

## Payments and personal data

1. Payments go through the provider's own checkout page. Card numbers never touch this app.
2. Use test mode and test cards until the owner says go live.
3. Personal data (names, phones, addresses) only as far as the spec needs, and never real data while building.

## Before you say done

1. Try the route as a signed-out visitor and as a different user. Both must be refused.
2. Send one bad input on purpose. The answer must be a plain error, not a crash.
3. Tell the owner how to check it in the browser.
