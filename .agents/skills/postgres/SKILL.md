---
name: postgres
description: Design, create or change the database, write queries, or connect the app to Postgres (including Supabase or Neon). Use for any task about tables, saved data or migrations.
---

# Postgres

## Choosing

Use a hosted Postgres with a free tier (for example Supabase or Neon) only when the spec needs saved data. Never run a database on your own laptop for the live app.

## Designing tables

1. One table per real thing in the spec (customers, orders, bookings). Plain English names, lower case, plural: `orders`, `order_items`.
2. Every table has `id`, `created_at` and `updated_at`.
3. Money is stored as whole numbers of the smallest unit (piastres, fils, cents) in an integer column, never as a decimal float.
4. Link tables with foreign keys, so an order cannot point at a customer who does not exist.
5. Add `not null` and simple checks (quantity above zero) in the database, not just in the code.

## Changing the database

1. Every change is a migration file kept in the repo, never a click in a dashboard that nobody can repeat.
2. Never drop a table or a column, or delete rows in bulk, without telling the owner exactly what is lost and getting a yes.
3. Test the change on a test database first.

## Safety

1. Always pass values as query parameters. Never glue user input into SQL text.
2. On Supabase, turn on row level security for every table and write a policy for each one. A table without a policy is either open to everyone or closed to everyone.
3. The service key or admin connection string lives on the server only. The browser gets the public key at most.
4. Test data only. Never copy real customer data into a test database.
5. Turn on the host's backups before the first real customer.

## Before you say done

1. Show the owner the tables in plain words: what each one stores.
2. Run the main task once end to end and show the saved row.
