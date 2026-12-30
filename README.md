# Naman — three websites for local businesses

Two demo sites you can show a prospect, and the portfolio site that sells them — built
as one static Astro monorepo. Mobile-first, distinct visual identity per site, zero
generic-template look.

| Site | Live path | Identity |
|---|---|---|
| 🥐 **Demo A — Maple & Crumb** (cafe/bakery) | `/maple-crumb/` | Warm, editorial, food-first — Fraunces + cream/terracotta |
| 💇 **Demo B — Willow Lane Salon** | `/willow-lane/` | Calm, elegant, airy — Instrument Serif + greige/plum |
| 🧱 **Portfolio — Naman** | `/` (domain root) | Confident, minimal — Bricolage Grotesque, warm editorial studio, WebGL hero |

<p>
  <img src="qa-evidence/03-cafe-home-sticky-call-bar.jpg" width="32%" alt="Cafe demo with sticky call bar" />
  <img src="qa-evidence/12-light-salon.jpg" width="32%" alt="Salon demo light mode" />
  <img src="qa-evidence/02-portfolio-home-hero.jpg" width="32%" alt="Portfolio home with 3D hero" />
</p>

## Quickstart

```bash
npm install
npm run build        # builds all three sites into preview/
npm run preview      # http://localhost:4320
```

Per-site dev servers: `npm run dev:a` (cafe) · `npm run dev:b` (salon) · `npm run dev:c` (portfolio).

## Deploy

**Vercel (one static deployment — recommended):**

1. Push this folder to GitHub, import the repo on Vercel.
2. Nothing to configure — `vercel.json` already sets build command `npm run build`
   and output directory `preview`.
3. Done — the portfolio lands at the domain root `/` (the link you send prospects),
   with the demos at `/maple-crumb/` and `/willow-lane/`. Old `/naman/…` URLs 301-redirect.

Cross-site links and assets already carry per-site base paths, so nothing breaks at
the domain root. Before going live, swap the `https://example.com` placeholders
(list below).

## Repo structure

```
├── demo-a-maple-crumb/     # Astro site + DESIGN.md · ARCHITECTURE.md · COPY.md
├── demo-b-willow-lane/     # same structure
├── portfolio-naman/        # same + public/previews (demo-card screenshots)
├── scripts/                # serve-preview · link-check · contrast-audit · base-links
├── photo-credits/          # Burst image licenses (raw photo candidates stay out of the repo)
├── qa/                     # QA harnesses (qa.html, rm-test.html) — served at /qa.html,
│                           # deliberately outside preview/ so they never ship in a deploy
├── preview/                # build output (gitignored): portfolio at root, demos in subfolders
├── qa-evidence/            # screenshots backing QA.md
├── BRIEF.md                # source of truth for every claim and number
├── QA.md                   # seven-gate QA results
├── PIPELINE-NOTES.md       # build decisions, bugs fixed, honest deviations
└── vercel.json             # zero-config Vercel deploy (build → preview/)
```

## Placeholders to replace before going live

1. **Domain `https://example.com`** — `src/layouts/BaseLayout.astro` (`siteUrl`) in
   each site, JSON-LD `url` in both demos' `index.astro`, and every URL in the three
   `public/robots.txt` + `public/sitemap.xml` (each has a `PLACEHOLDER` comment).
2. **Web3Forms access key** — paste your key into `WEB3FORMS_KEY` in the two
   portfolio forms (`index.astro` + `contact.astro`, one constant each). Until then
   they show an honest error — never a fake success. The two demo forms (cafe
   enquiry, salon booking) are **demo-only by design** and don't send.
3. **Fictional demo facts** — addresses, phones, hours, prices, stylist bios, review
   badges for both demos. Full list in each site's `COPY.md` → `[NEED] flags` table.
4. **Photos** — both demos ship Burst (Shopify free license) images in `public/images/`;
   drop in the client's photos with the same filenames.
5. **Portfolio claims to confirm** — "about two weeks" timeline and "one business day"
   reply time (`portfolio-naman/COPY.md` → `[NEED] flags`). Contact email is already set
   to `nbansal9886@gmail.com`.

## Quality

- **QA:** seven gates all PASS — see [`QA.md`](QA.md); evidence in [`qa-evidence/`](qa-evidence/).
- **Repeatable checks:** `node scripts/link-check.mjs` (264/264 links),
  `node scripts/contrast-audit.mjs` (3 sites × light/dark, all AA), `qa/qa.html`
  (42 width checks; harnesses are outside `preview/` so deploys stay clean)
  (14 routes × 3 widths, 0 px overflow).
- **Honesty rules:** the portfolio ships no fake clients, testimonials, or stats;
  demo footers say "Demo website by Naman. Fictional business, built to show what's possible."

## Licensing note

Demo photos are from [Burst by Shopify](https://burst.shopify.com/) (free license);
image credits are in [`photo-credits/`](photo-credits/) (the raw download candidates stay
out of this repo). Fonts load from Google Fonts.
