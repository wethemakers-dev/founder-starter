# Ship safely

Go through this list before you share your link, and once a week after that.

1. **Secrets never go in the code.** API keys, passwords and tokens live in your hosting tool's secrets settings or in `.env`, which git ignores. If a key ever lands in a file you shared, change the key, not just the file.
2. **Customer data never goes into the chat.** Test with made-up names, phone numbers and emails.
3. **Anything that stores data needs a login before it goes public.** Version one is a static page, so it needs none yet.
4. **Connectors are doors.** Every MCP connector or plugin can reach one of your accounts. Read-only first, and remove what you do not use. See `docs/power-ups.md`.
5. **Keep the repo private** until you decide it is public. Public means anyone can read every file and every old version.
6. **Know what you ship.** If you cannot explain a file in plain words, ask the AI to explain it before you publish.
7. **Review once a week.** Use the security prompt in `docs/prompts.md` and fix the first item it lists.
