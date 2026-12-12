---
name: design
description: Make a page look designed, not generated. Use when building or restyling any screen, landing page or form, or when the owner says it looks plain, generic or "like AI made it".
---

# Design

Inspired by Hallmark (github.com/Nutlope/hallmark, MIT). For a deeper design pass, install Hallmark itself; see `docs/power-ups.md`.

## Before you style anything

1. Read `docs/spec.md`. Name the one person the page is for and the one action it should drive.
2. Ask the owner once for real material: photos, screenshots, prices, a real quote with a name. Never invent a number, a review, a customer logo or a "trusted by" line.
3. Pick one tone and say it in one line: for example warm and homemade, calm and clinical, bold and loud. "Clean and modern" is not a tone.

## The floor (never break these)

1. All colors and fonts live as variables at the top of `style.css` (`:root`). No color codes anywhere else.
2. One font for headings, one for text. At most two.
3. One brand color plus neutrals. One accent for the main button only.
4. One main action per screen, visible without scrolling on a laptop and a phone.
5. About 80 words per screen. Cut before you shrink the text.
6. Body text at least 16px, line height about 1.5, lines no wider than about 70 characters.
7. Spacing from one scale (for example 4, 8, 16, 24, 40, 64). No random gaps.
8. Every button and link shows a visible focus ring for keyboard users.
9. Text has enough contrast with its background to read in sunlight.
10. Works on a phone first, then grows. Follow the `responsive` skill.

## The AI look to avoid

- Purple to blue gradients, glowing blobs, glass cards.
- A centered hero, then three identical feature cards, then a big email box.
- Emojis used as icons. Cards inside cards.
- Labels in spaced-out capital letters on everything.
- Made-up stats ("10,000+ happy customers").

## When you finish

1. Show the page at phone width and laptop width.
2. Say in one line which tone you chose and why.
3. List any real material still missing (photos, prices, quotes) so the owner can send it.
