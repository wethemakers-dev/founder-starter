#!/usr/bin/env bash
# Founder Starter check. Run before you deploy. Green or red.
# Same checks as CHECKS.md. No terminal (or on Windows)? Ask the AI to run CHECKS.md instead.
set -u
cd "$(dirname "$0")"
fail=0
ok()   { printf '  PASS  %s\n' "$1"; }
bad()  { printf '  FAIL  %s\n' "$1"; fail=1; }

echo "Founder Starter check"

# 1. Files in place
for f in AGENTS.md CHECKS.md docs/spec.md docs/plan.md app/index.html app/style.css app/app.js; do
  [ -f "$f" ] && ok "$f exists" || bad "$f is missing"
done

# 2. Spec is filled, no guesses left
if grep -q '\[GUESS\]' docs/spec.md 2>/dev/null; then bad "docs/spec.md still has [GUESS] marks"; else ok "no [GUESS] left in the spec"; fi
if grep -qE '^\.\.\.$' docs/spec.md 2>/dev/null; then bad "docs/spec.md has empty sections (the ... lines)"; else ok "spec sections are filled"; fi
if grep -qiE 'TODO|FIXME' docs/*.md app/* 2>/dev/null; then bad "TODO or FIXME left in docs or app"; else ok "no TODO or FIXME"; fi

# 3. No secrets in the code
if grep -rEn '(sk-[A-Za-z0-9]{10,}|AKIA[0-9A-Z]{12,}|api[_-]?key\s*[:=]\s*["'"'"'][^"'"'"']{8,}|password\s*[:=]\s*["'"'"'][^"'"'"']{4,}|BEGIN (RSA|EC|OPENSSH) PRIVATE KEY)' app docs AGENTS.md 2>/dev/null; then
  bad "something that looks like a secret is in the code (see lines above)"
else
  ok "no secrets in the code"
fi
if [ -f .env ]; then
  grep -qx '.env' .gitignore 2>/dev/null && ok ".env is ignored by git" || bad ".env exists but is not in .gitignore"
fi
if git ls-files --error-unmatch .env >/dev/null 2>&1; then bad ".env is tracked by git. Remove it: git rm --cached .env"; fi

# 4. The page is sane
grep -q '<title>' app/index.html && ok "page has a title" || bad "app/index.html has no <title>"
grep -q 'style.css' app/index.html && ok "page loads style.css" || bad "app/index.html does not load style.css"
grep -q 'app.js' app/index.html && ok "page loads app.js" || bad "app/index.html does not load app.js"
if grep -oE 'href="[^"#]+"' app/index.html | grep -vE 'https?://|mailto:|tel:' | sed 's/href="//;s/"$//' | while read -r l; do [ -e "app/$l" ] || echo "$l"; done | grep -q .; then
  bad "a local link in app/index.html points at a missing file"
else
  ok "local links resolve"
fi
if command -v node >/dev/null 2>&1; then
  node --check app/app.js 2>/dev/null && ok "app.js parses" || bad "app.js has a syntax error (run: node --check app/app.js)"
fi

echo
if [ "$fail" -eq 0 ]; then
  echo "GREEN. Open app/index.html in your browser, then deploy."
else
  echo "RED. Fix the FAIL lines above, then run ./check.sh again."
  exit 1
fi
