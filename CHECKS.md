# Checks

Run these before you show anyone. Ask the AI: "Run the checks in CHECKS.md and report each one as PASS or FAIL. Do not fix anything yet."

Every check is PASS or FAIL. All PASS means green: open `app/index.html` in the browser, then put it online. Any FAIL means red: fix the cause, not the check, then run the checks again.

## 1. Files in place

- `AGENTS.md`, `docs/spec.md`, `docs/plan.md`, `app/index.html`, `app/style.css` and `app/app.js` all exist.

## 2. The spec is finished

- `docs/spec.md` has no `[GUESS]` marks left.
- `docs/spec.md` has no section that is still just `...`.
- No `TODO` or `FIXME` in `docs/` or `app/`.

## 3. No secrets

- Nothing in `app/`, `docs/` or `AGENTS.md` looks like a key, token or password (for example text starting with `sk-` or `AKIA`, or a line like `password = "..."` or `api_key = "..."`).
- If a `.env` file exists, `.gitignore` lists `.env`.

## 4. The page works

- `app/index.html` has a `<title>`.
- `app/index.html` loads `style.css` and `app.js`.
- Every local link in `app/index.html` points at a file that exists in `app/`.
- `app/app.js` has no syntax errors.

## 5. It matches the spec

- The first screen matches section 2 of `docs/spec.md`.
- Nothing listed under "Not in version one" was built.
