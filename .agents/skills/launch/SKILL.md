---
name: launch
description: Make the shared link look real and trustworthy: page title, description, share preview, tab icon and a not-found page. Use before the first deploy, and when the owner says the link looks wrong on WhatsApp, LinkedIn or Google.
---

# Launch

Run this before `ship-check`.

1. Every page has a `<title>` (under 60 characters, the product name plus what it does) and a `<meta name="description">` (one sentence, under 155 characters).
2. Share preview, so the link shows a card on WhatsApp, LinkedIn and X:
   - `og:title`, `og:description`, `og:url`
   - `og:image`: a 1200 by 630px image with the product name readable at small size. Use a full web address for the image once the site is online.
3. A tab icon: `favicon.svg` or `favicon.png` in `app/`, linked in the head.
4. `<html lang="...">` is set (see the `rtl` skill for Arabic).
5. A friendly `404.html` in `app/` with a link back home. Netlify shows it on its own when a page is missing.
6. Every link works and every image has `alt` text that says what the image shows.
7. Contact details the customer needs (phone, email, address, opening hours) are on the page if the spec mentions them.

## Before you say done

1. List every file you added or changed.
2. After the deploy, tell the owner to paste the link into a WhatsApp chat with themselves to see the preview card.
