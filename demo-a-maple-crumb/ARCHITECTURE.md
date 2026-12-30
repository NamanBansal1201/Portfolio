# ARCHITECTURE.md — Maple & Crumb (demo site A)

Stack: Astro (static output), plain CSS tokens from DESIGN.md, GSAP (scroll reveals), Google Fonts CDN.
Out dir: `../preview/maple-crumb/` · Cross-site links: `/willow-lane/`, `/` (portfolio lives at the domain root; preview build resolves them).

## Folder layout

```
demo-a-maple-crumb/
├── DESIGN.md  ARCHITECTURE.md  COPY.md
├── package.json  astro.config.mjs  tsconfig.json
├── public/images/            # AI-generated placeholders (flagged in README)
└── src/
    ├── styles/tokens.css     # generated from DESIGN.md — ONLY source of color/px
    ├── styles/global.css     # base, typography, layout utilities
    ├── layouts/BaseLayout.astro   # head/meta, header, footer, sticky call bar
    ├── components/
    │   ├── Header.astro      # flat nav, identical on all pages
    │   ├── Footer.astro      # NAP, hours, demo disclaimer
    │   ├── StickyCallBar.astro  # mobile-only call bar
    │   ├── MenuRow.astro     # dotted-leader row (signature component)
    │   ├── SectionHead.astro # eyebrow + h2 on maple rule
    │   ├── ReviewCard.astro
    │   ├── Reveal.astro      # GSAP reveal wrapper (data attribute)
    │   └── EnquiryForm.astro # name/phone/need + success state
    └── pages/
        ├── index.astro  menu.astro  about.astro  contact.astro
        └── 404.astro
```

## Page map (4 pages, nav ≤4 items + call button)

Home · Menu · Our Story · Order/Enquiry (contact)

Every page ends with the primary action restated (see the menu / call). No orphan pages.

## Section specs

### Home (index)
1. Hero — who we are + the one CTA: full-bleed food photo, wordmark, one-line promise, "See the menu" + tap-to-call, rating badge "4.9 · 800+ Google reviews"
2. Trust strip — 3s credibility: open hours today, address, rating (answers "is it worth the trip?")
3. Menu highlights — what we sell + prices: 6 dotted-leader rows, link to full menu
4. Weekly specials — why come this week: featured special with price + "this week only" framing
5. Our story — who's behind it: owner photo + 2 short paragraphs (answers "is this a real neighborhood place?")
6. Reviews — do people like it: 3 realistic sample reviews, named, demo-labeled
7. Hours + location — can I get there: hours table, address, map embed, directions button
8. Order/enquiry CTA band — restated primary: short form entry + call
(Footer: hours, contact, demo disclaimer)

### Menu (menu)
1. Page header — what this page is: title + small food photo + "kitchen hours" note
2. Breakfast & bakery — section of MenuRows (name, note, price)
3. Sandwiches & lunch
4. Coffee & drinks
5. Weekly special — full detail + call to order
6. CTA band — "Rather just call? (555) 014-2213" + enquiry link

### Our Story (about)
1. Page header — who we are
2. Owner block — photo + name + 2 paragraphs (Nora Whitfield, 8 years)
3. How we bake — 3 numbered rows (no cards): sourcing, daily bake, the counter
4. Reviews strip — 2 reviews
5. CTA band — visit / call

### Order / Enquiry (contact)
1. Page header — what happens next (we reply within one business day)
2. Enquiry form — name, phone, what they need (textarea), submit → success state
3. Call block — tap-to-call, big number
4. Hours + location + map + directions
5. Demo disclaimer repeated

### 404
Simple: "That page isn't on the menu." + links home/menu + call.

## Rules
- No hard-coded color/px outside tokens.css
- Forms: no backend — form uses a documented placeholder endpoint (Formspree-style action constant at top of EnquiryForm.astro), success state shown client-side; README lists it as a placeholder to replace
- JSON-LD LocalBusiness (BakeryOrCafe) with demo address, hours, rating
- Meta: unique title/description per page, OG image = hero image
- Dark mode: auto via prefers-color-scheme tokens
