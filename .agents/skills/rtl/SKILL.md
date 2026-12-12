---
name: rtl
description: Build pages in Arabic or another right-to-left language, or in Arabic and English together. Use when the spec or the owner mentions Arabic, right to left, RTL, or a bilingual site.
---

# Right to left (Arabic)

## Set the direction once

1. Arabic page: `<html lang="ar" dir="rtl">`. English page: `<html lang="en" dir="ltr">`.
2. Bilingual site: one page per language (for example `/ar/` and `/en/`) with a clear language switch. Do not mix both languages in one paragraph.

## Write CSS that flips by itself

1. Use logical properties: `margin-inline-start` instead of `margin-left`, `padding-inline-end` instead of `padding-right`, `inset-inline-start` instead of `left`, `text-align: start` instead of `left`.
2. Flexbox and grid follow the direction on their own. Do not reverse them by hand.
3. Flip icons that point a way (arrows, "next", "back"). Do not flip logos, photos, clocks, play buttons or check marks.

## Arabic text

1. Use a font made for Arabic (for example IBM Plex Sans Arabic, Noto Naskh Arabic, Cairo or Tajawal). Pair it with a Latin font of similar weight for English words.
2. Arabic needs more line height than English: about 1.7 for body text.
3. Never add letter spacing to Arabic. It breaks the joined letters.
4. Arabic has no real italics. Use bold or color for emphasis.
5. Pick one style of digits for the whole site (1 2 3 or ١ ٢ ٣) and keep it.

## Mixed text

1. Phone numbers, emails, prices with codes and order numbers stay left to right inside Arabic text: wrap them in `<bdi>` or `<span dir="ltr">`.
2. Inputs where people may type either language get `dir="auto"`.
3. Test with real Arabic sentences, never with placeholder text.

## Before you say done

1. Open the Arabic page at phone width (see the `responsive` skill). Check nothing sits on the wrong side.
2. Check one sentence with a phone number and one with an English brand name inside Arabic text.
