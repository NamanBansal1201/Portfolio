# ARCHITECTURE.md — Naman portfolio (unit 3)

Stack: Astro (static), plain CSS tokens from DESIGN.md, GSAP reveals, Three.js hero (portfolio only), Google Fonts CDN.
Out dir: `../preview/` (portfolio serves the domain root; demos build into subfolders after it) · Cross-site links: `../maple-crumb/`, `../willow-lane/`.

## Folder layout

```
portfolio-naman/
├── DESIGN.md  ARCHITECTURE.md  COPY.md
├── package.json  astro.config.mjs  tsconfig.json
├── public/                  # demo preview screenshots (taken at QA stage)
└── src/
    ├── styles/tokens.css  global.css
    ├── layouts/BaseLayout.astro
    ├── components/
    │   ├── Header.astro  Footer.astro  StickyCtaBar.astro
    │   ├── SectionHead.astro  NumberedRow.astro  FaqItem.astro
    │   ├── DemoCard.astro      # preview image + Demo tag + one line
    │   ├── Reveal.astro
    │   ├── ContactForm.astro   # name, business type, what they need + success state
    │   ├── three/HeroScene.tsx # Three.js scene, lazy, reduced-motion safe
    │   └── dashboard/          # KPI tile, chart panel, lead table, state wrappers
    └── pages/
        ├── index.astro  contact.astro  404.astro
        ├── dashboard.astro     # demo enquiry dashboard (labeled DEMO DATA)
        └── work.astro?         # NOT built — demos live on Home per brief
```

## Page map (3 pages + demo dashboard)

Home · Contact · /dashboard (demo of the care-plan dashboard) · 404

## Section specs

### Home (index)
1. Hero — the promise: "Websites for local businesses that deserve to be found." + sub, primary CTA "Get a free homepage mockup", Three.js scene, no fake stats
2. The offer — what it costs: free mockup first, pay only if you like it; $499 flat, half to start half at launch (numbered/plain rows, no cards)
3. What's included — 9 numbered rows (homepage, services/menu, about, reviews, contact+map+form, mobile-first, basic SEO, launch help, 2 revision rounds)
4. Live demos — proof you can see: 2 DemoCards linking to maple-crumb and willow-lane, one line each on what it shows
5. How it works — 4 numbered steps: free mockup → approve the look → I build it → launch + enquiry dashboard
6. Care plan — the optional $49/month: hosting help, updates, private dashboard; link to /dashboard demo
7. FAQ — price, timeline, what if I don't like the mockup (pay nothing), do I own the site (yes), what do I need from you (photos, menu/services, hours) — disclosure rows
8. Contact CTA — form entry + email link, signed "Naman"
(Footer: nav, email placeholder, demo links, "built by Naman" line)

### Contact (contact)
1. Page header — what happens after you send (a free mockup; no time promises — delivery/reply times removed at owner's request)
2. Enquiry form — name, business type (select), what they need (textarea), email → success state
3. Plain facts — price recap, what to send (photos, menu/services, hours)
4. Email block — placeholder address

### /dashboard (dashboard) — Stage 6
- Question: **"Is the site bringing in enquiries, and which one do I answer now?"**
- Labeled "Demo data" permanently (this is a demo of the care-plan dashboard, not a claim about real results)
- Sections: KPI row (enquiries this week ± vs last week · median time to first reply · source split) → lead timeline chart → lead table with status chips (new/replied/booked) → designed states (empty, loading, error via query param `?state=empty|loading|error` for QA screenshots)
- No fake clients: lead names are generic demo entries (First name + business type), explicitly seeded demo data

### 404
"That link is off the map." + home + contact.

## Rules
- No hard-coded color/px outside tokens.css
- No fake testimonials/stats anywhere; demo labels on demo work
- One WebGL context (Home only), lazy chunk, reduced-motion freeze frame
- Meta unique per page; JSON-LD Person + Service
