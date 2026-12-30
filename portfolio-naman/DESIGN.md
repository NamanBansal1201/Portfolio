# DESIGN.md — Naman portfolio (unit 3)

## Context (from discovery)

- Artifact type: freelancer portfolio / service-sales site, multi-page + demo dashboard
- Positioning: confident, honest, minimal — one person who builds sites for local businesses
- Audience: small local business owners (cafes, salons, groomers, trades), non-technical | Primary action: **request a free homepage mockup**
- Adjectives: confident · minimal · honest
- Visual word translations:
  - confident → huge tight display type, plain declarative sentences, prices stated without hedging
  - minimal → rules instead of cards, zero decoration that doesn't inform; colour only where it earns its place
  - honest → demo work labeled as demo, no fake proof, FAQ answers in plain words
- Aesthetic essence (3 words): **warm editorial, colour blocks**
- Single-minded proposition: your reviews already deserve a site this good, and you can see it free first
- References: admire — independent studio portfolios (work-led, no fluff), well-set plain-language pricing pages; avoid — gradient-blob "creative developer" portfolios, purple/violet everything, testimonial carousels, invented metrics
- Mode: light + dark (auto) | Density: balanced (airy hero, tighter offer/FAQ blocks)
- Constraints: Astro, mobile-first, Google Fonts CDN, one Three.js hero scene (portfolio only), demo dashboard at /dashboard, first person signed "Naman"

## Aesthetic

- Direction: "warm editorial studio" — a one-person studio set like a well-made magazine spread: warm cream paper, warm ink, and three colours that each have a job
- Defining trait: content sits on a strict left-aligned grid separated by hairline rules and numbered rows; terracotta marks every place you can act, sage and butter do the editorial work
- Signature move: **the terracotta marker + editorial colour blocks** — terracotta is used exclusively for CTAs, links, focus rings, and demo tags; deep-sage full-bleed bands break the page into chapters; butter marks numbers, chips and key values. Process and inclusions are numbered rows (01–04, 01–09), never icon cards

## Typography

- Display: **Bricolage Grotesque** (variable, 700/800) | source: Google | license: OFL
- Body: **Instrument Sans** (400/500) | source: Google | license: OFL
- Scale: ratio 1.2 (Minor Third), base 16px — tighter ratio, denser feel than the demos

| step | size | line-height | use |
|---|---|---|---|
| display | clamp 42–88px | 1.0 | hero H1, tight tracking -0.03em |
| h1 | clamp 34–56px | 1.05 | page titles |
| h2 | clamp 26–40px | 1.12 | section heads |
| h3 | 20px | 1.3 | row titles (500) |
| body | 17px | 1.6 | text |
| small | 14px | 1.5 | meta, labels, FAQ answers |
| num | 14px | 1 | numbered markers 01–09, tabular |

- Weights: Bricolage 700/800; Instrument Sans 400/500 | Measure: 66ch | Tracking: display -0.03em, eyebrows uppercase +0.16em

## Color

- Strategy: warm cream ground, warm ink, three colours with jobs — terracotta reserved for interaction, deep sage for full-bleed editorial bands, butter for markers and chips. Far from indigo/violet by construction. Distribution 60 warm neutral / 20 ink / 15 sage+butter / 5 terracotta.
- Palette (role -> hex, AA-checked on the cream ground):
  - bg: warm cream | #F7F2E9
  - surface: warm white | #FFFDF8
  - fg: warm ink | #241C14
  - muted: warm taupe | #6E6154 (5.5:1)
  - border: warm hairline | #E5DCCC
  - accent (fills, interactive only): terracotta | #BB4A1E (cream text on it = 5.2:1)
  - accent-fg: warm cream | #FFF8EF (text on terracotta fills)
  - accent-ink: deep terracotta | #A63F16 (links/text on paper, 5.6:1)
  - sage: mid sage | #7D8F70 (hairlines, quiet tags)
  - sage-deep: deep sage | #46523E (editorial bands; cream text on it = 7.8:1)
  - butter: #E8B33C (chips/markers with ink text = 9.7:1; never as text on cream)
  - success: #4F6B3A | warning: #B4791C | error: #B3261E
- Dark mode overrides: bg #16130F, surface #1D1915, fg #F2ECE1, muted #A79A8A (6.8:1), border #322B24, accent #BB4A1E (cream text), accent-ink #F0855A (7.3:1), sage #93A586, sage-deep #3A4433, butter #E8B33C

## Spacing, radius, shadow

- Spacing base: 8px, scale: 4, 8, 12, 16, 24, 32, 48, 64, 96, 128
- Radius: **0 for structural blocks** (rules and rows, spec-sheet feel), 4px for inputs/buttons, pill for tags
- Shadow approach: **defined edge** — hairline rules everywhere; no decorative shadows; sticky mobile bar is the only floating element

## Layout and composition

- Grid: strict 12-col, max 1140px, everything left-aligned to the grid (centered text only inside small badges)
- Gutters: 20px mobile, 32px desktop
- Spacing rhythm: tight within rows (12–16px), generous between sections (96–128px)
- Signature layout move: full-width numbered rows with hairline separators (offer, inclusions, process, FAQ) instead of card grids; hero is a giant left-aligned statement with the accent CTA and a live-demo strip beneath
- Density: balanced | Scanning: F
- Responsive: mobile-first; breakpoints 640 / 900 / 1200

## Components and states

- Button hierarchy: primary = terracotta fill + accent-fg (warm cream), secondary = 1px ink outline, tertiary = underlined link in accent-ink. States: hover (fill → #A63F16 / outline → tint), active (translateY 1px), focus-visible (2px terracotta ring, 2px offset), disabled, loading ("Sending…" fixed width + spinner)
- Inputs: label above (small, 500), 48px, 1px border, focus = terracotta ring; errors inline with `aria-describedby`, values preserved
- Numbered rows: `01` marker in muted tabular figures, title 500, description muted; hairline between rows; hover (on linked rows) = surface tint + arrow slides 4px
- Tags/pills: tags are 1px border pills (sage border for quiet tags), "Demo" tags are terracotta fill with accent-fg; butter chips are for values (e.g. "Free"), never for links
- Overlays: mobile nav sheet (focus-trap, Escape, return focus)
- Form states: idle → loading → success panel (confirmation + reset) / inline error
- Focus ring: `outline: 2px solid var(--color-accent); outline-offset: 2px`

## Motion

- Duration scale: instant 100ms / fast 150ms / normal 200ms / slow 300ms
- Easing: ease-out `cubic-bezier(0.23,1,0.32,1)`; no bounce
- What animates: transform + opacity only (fade + 14px rise, stagger 50ms); hover micro-interactions 150ms
- Reduced motion: reveals instant; Three.js hero freezes to a composed still frame
- Signature motion: numbered rows stagger in as you scroll them (reading rhythm); hero accent underline draws in once

## Iconography

- Set: inline SVG, single stroke 1.5, 24px grid, round caps — arrow-right, phone, mail, check, external-link. No icon tiles above headings, ever

## Imagery and illustration

- Mode: the two demo sites ARE the imagery — large browser-frame previews (screenshots of Demo A / B) + one Three.js hero scene
- Rules: previews shown flat (no glossy device mockups), sharp corners, 1px border, labeled "Demo" in terracotta; one full-bleed deep-sage band (care plan) per page maximum
- Avoid: stock laptops-on-desks, floating phone mockups with shadows, gradient blobs, corporate Memphis
- Text-over-image contrast: text never sits on the previews

## 3D hero (portfolio only)

- Concept: a minimal "site under construction → site" idea rendered abstractly: a slow-drifting grid of thin warm-ink lines with terracotta accents forming a browser-window plane, gentle rotation, soft ambient light on the cream ground. One WebGL context, lazy-loaded, DPR ≤ 2
- Reduced motion: freeze to the composed still; no black canvas fallback
- Budget: < 60KB three.js chunk, loaded after content paint

## Dark mode (in scope, auto via prefers-color-scheme)

- Base bg #0F0F0F, fg #F4F4F1, surface #161615, border #262625
- Accent #BB4A1E stays (cream text); links use #F0855A
- 3D scene uses the same warm-ink/terracotta palette, tuned darker

## Accessibility

- Contrast: AA verified both modes (accent-ink on paper 5.2:1, orange fill with near-black 7.4:1, muted on bg 6.5:1)
- Focus: visible ring everywhere | Keyboard: nav, sheet, FAQ disclosures, dashboard, forms
- Targets: ≥44px mobile CTAs | Color independence: dashboard deltas carry arrows + words
- Reduced motion: honored globally (GSAP + Three.js)

## Tokens (source of truth)

```css
:root {
  --font-display: "Bricolage Grotesque", system-ui, sans-serif;
  --font-body: "Instrument Sans", system-ui, sans-serif;

  --step--1: 0.875rem; --step-0: 1.0625rem; --step-1: 1.25rem;
  --step-2: 1.5rem; --step-3: clamp(1.625rem, 1.4rem + 1.2vw, 2.5rem);
  --step-4: clamp(2.125rem, 1.7rem + 2.2vw, 3.5rem);
  --step-5: clamp(2.625rem, 1.9rem + 3.8vw, 5.5rem);

  --space-1: 4px; --space-2: 8px; --space-3: 12px; --space-4: 16px;
  --space-5: 24px; --space-6: 32px; --space-7: 48px; --space-8: 64px;
  --space-9: 96px; --space-10: 128px;

  --radius: 4px; --radius-pill: 999px; --radius-none: 0;
  --shadow-float: 0 8px 24px rgb(36 28 20 / 0.14);

  --color-bg: #F7F2E9; --color-surface: #FFFDF8; --color-fg: #241C14;
  --color-muted: #6E6154; --color-border: #E5DCCC;
  --color-accent: #BB4A1E; --color-accent-fg: #FFF8EF; --color-accent-ink: #A63F16;
  --color-sage: #7D8F70; --color-sage-deep: #46523E; --color-butter: #E8B33C;
  --color-success: #4F6B3A; --color-warning: #B4791C; --color-error: #B3261E;

  --duration-instant: 100ms; --duration-fast: 150ms;
  --duration-normal: 200ms; --duration-slow: 300ms;
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);
}
@media (prefers-color-scheme: dark) {
  :root {
    --color-bg: #16130F; --color-surface: #1D1915; --color-fg: #F2ECE1;
    --color-muted: #A79A8A; --color-border: #322B24;
    --color-accent-ink: #F0855A;
    --color-sage: #93A586; --color-sage-deep: #3A4433;
  }
}
```

- Adapter: **plain CSS custom properties** (one `tokens.css`)

## Cards and surfaces

- Surfaces: hairline border, radius 0 (blocks) / 4px (inputs, buttons); no shadows
- Nesting: no cards-in-cards; rows and rules do the work

## Slop audit

- Date: 2026-12-30 | Result: pass (pre-build audit of direction; palette re-audited after user-directed colour change)
- Notes: no Inter/Roboto, no indigo/violet/gradient hero, no hero+3-cards structure (numbered rows instead), no fake testimonials/stats by design, no glass/glow/gradient text; terracotta reserved for interaction, sage/butter used only as editorial blocks and markers

## Changelog

- 2026-12-30: initial design system ("assured minimal, one accent")
- 2026-12-30: palette re-directed by user to **warm editorial studio** — warm cream ground, warm ink, terracotta (interaction) + deep-sage bands + butter markers; structure, type and motion unchanged
