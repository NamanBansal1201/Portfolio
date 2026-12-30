# ARCHITECTURE.md — Willow Lane Salon (demo site B)

Stack: Astro (static), plain CSS tokens from DESIGN.md, GSAP, Google Fonts CDN.
Out dir: `../preview/willow-lane/` · Cross-site links: `/maple-crumb/`, `/` (portfolio at the domain root).

## Folder layout

```
demo-b-willow-lane/
├── DESIGN.md  ARCHITECTURE.md  COPY.md
├── package.json  astro.config.mjs  tsconfig.json
├── public/images/
└── src/
    ├── styles/tokens.css  global.css
    ├── layouts/BaseLayout.astro
    ├── components/
    │   ├── Header.astro  Footer.astro  StickyBookBar.astro
    │   ├── LedgerRow.astro     # service name + italic descriptor + price (signature)
    │   ├── SectionHead.astro
    │   ├── StylistCard.astro   # portrait + name + specialties (image-led, not icon card)
    │   ├── GalleryTile.astro
    │   ├── ReviewCard.astro
    │   ├── Reveal.astro
    │   └── BookingForm.astro   # name/phone/service selector/date note + success state
    └── pages/
        ├── index.astro  services.astro  stylists.astro  book.astro
        └── 404.astro
```

## Page map (4 pages)

Home · Services · Stylists (+gallery) · Book

Every page ends with the primary action restated (book).

## Section specs

### Home (index)
1. Hero — who we are + book: salon interior photo, wordmark, one-line promise, "Book" + tap-to-call, rating badge "4.9 · 240+ Google reviews"
2. Trust strip — hours today, address, rating, "consultation first" line
3. Services preview — what we do + prices: 6 ledger rows, link to full services
4. Lookbook spread — feel of the place: full-bleed image + short line (image-led rhythm)
5. Meet the stylists — who will you sit with: 3 portraits + names + one specialty each, link to stylists page
6. Gallery — quality proof: 6-image asymmetric grid
7. Reviews — 3 realistic sample reviews, demo-labeled
8. Hours + location + map + directions
9. Booking CTA band — restated primary + short form entry
(Footer: hours, contact, demo disclaimer)

### Services (services)
1. Page header — pricing honesty note ("prices are starting points; we confirm at consultation")
2. Cut & style — LedgerRows
3. Colour — LedgerRows (incl. balayage)
4. Treatments — LedgerRows
5. Add-ons row
6. FAQ mini — 3 objections (how long, can I bring a photo, what if I want to change stylist)
7. CTA band — book + call

### Stylists (stylists)
1. Page header — who we are
2. 3 stylist profiles — portrait, name, specialty, years, one quote each (no fake awards)
3. Gallery — 6-image grid (hair results)
4. CTA band — book with a named stylist

### Book (book)
1. Page header — how booking works (form → we text back within one business day)
2. Booking form — name, phone, service selector (native select), preferred day, notes → success state
3. Call block + hours + address + map
4. Demo disclaimer repeated

### 404
"That page is out of the chair." + links + book/call.

## Rules
- No hard-coded color/px outside tokens.css
- Form: placeholder endpoint constant, documented in README; client-side success state
- JSON-LD LocalBusiness (HairSalon), meta unique per page, OG image = hero
- Dark mode auto via tokens
