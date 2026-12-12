---
name: responsive
description: Make a page work on every screen, from a small phone to a big monitor. Use when building or changing any layout, and when something looks broken on a phone, a tablet or a wide screen.
---

# Responsive

Most of your customers will open the link on a phone first. Build for the phone, then let it grow.

## Rules

1. The page has `<meta name="viewport" content="width=device-width, initial-scale=1">` in the head.
2. Write the phone layout first. Add `@media (min-width: ...)` rules only where the content starts to look stretched. Pick the width from the content, not from a device list.
3. Content sits in a container with a max width (about 1100 to 1200px), centered. On a big screen the margins grow, the text lines do not.
4. Use flexible units: `%`, `fr`, `rem`, `clamp()` for headings. No fixed pixel widths on boxes that hold text.
5. Images: `max-width: 100%; height: auto;`, with `width` and `height` set in the HTML so the page does not jump while they load.
6. Long words and links wrap: `overflow-wrap: break-word` on text, `min-width: 0` on grid and flex children.
7. Never `100vw` for widths (it causes sideways scrolling). Never hide overflow to cover up a layout bug.
8. Buttons and links are easy to tap: at least 44 by 44px, with space between them.
9. Nothing works only on hover. A phone has no hover.
10. Form fields use at least 16px text, so phones do not zoom in when the customer taps them.
11. Use the right keyboard: `type="tel"` for phones, `type="email"` for email, `inputmode="numeric"` for codes.

## Check every change at these widths

360px (small phone), 390px (common phone), 768px (tablet), 1280px (laptop), 1920px (big screen). Also turn the phone sideways, and zoom the browser to 200%.

Pass means: no sideways scrolling, nothing cut off, nothing overlapping, the main button visible without scrolling on the phone.

## Before you say done

Tell the owner which widths you checked and anything that still looks off.
