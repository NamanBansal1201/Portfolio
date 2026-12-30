# DESIGN.md — Willow Lane Salon (demo site B)

## Context (from discovery)

- Artifact type: local business marketing site (hair salon), multi-page
- Positioning: refined, calm, personal neighborhood salon — quiet luxury, never loud
- Audience: local women and men choosing a stylist they'll trust for years | Primary action: **book an appointment** (tap-to-call secondary, sticky mobile bar)
- Adjectives: refined · calm · personal · airy · assured
- Visual word translations:
  - refined → hairline rules, high-contrast serif at large sizes, nothing rounded or bubbly
  - calm → slow fades, huge margins, one accent used sparingly
  - personal → stylist names and faces first, first-person booking language
  - airy → greige ground with lots of unset space, light weights at display size
  - assured → prices stated plainly, no exclamation marks, steady grid
- Aesthetic essence (3 words): **soft editorial luxury**
- Single-minded proposition: the salon where you'll finally stop switching stylists
- References: admire — fashion lookbook spreads (image-led rhythm, huge serif), Aesop-style restraint (type discipline, hairline structure); avoid — pastel-pink "beauty template" tropes, gold-glitter luxury clichés, card grids with scissor icons
- Mode: light + dark (auto) | Density: airy
- Constraints: Astro, mobile-first, Google Fonts CDN, sticky book bar on mobile, demo disclaimer in footer

## Aesthetic

- Direction: bespoke "soft editorial luxury" — a lookbook set by a quiet art director
- Defining trait: imagery and huge light serif carry the page; structure comes from hairlines and space, never from cards
- Signature move: **the hairline ledger** — services and prices are a single-column ledger: service name left, italic descriptor beneath, dotted-free hairline above each row, price right-aligned in tabular figures; section titles set in oversized Instrument Serif with italic word accents

## Typography

- Display: **Instrument Serif** (regular + italic) | source: Google | license: OFL
- Body: **Jost** (300/400/500) | source: Google | license: OFL
- Scale: ratio 1.333 (Perfect Fourth), base 16px — larger jumps than the cafe, for airiness

| step | size | line-height | use |
|---|---|---|---|
| display | clamp 48–104px | 0.95 | hero H1 (Instrument Serif, light feel via size + tight leading) |
| h1 | clamp 40–72px | 1.02 | page titles |
| h2 | clamp 30–52px | 1.08 | section heads |
| h3 | 20px | 1.3 | service / stylist names (Jost 500) |
| body | 17px | 1.7 | text (Jost 300–400) |
| small | 14px | 1.55 | meta, prices note, captions |
| price | 17px | 1.0 | tabular figures, right-aligned |

- Weights: Jost 300/400/500; Instrument Serif 400 + italic | Measure: 62ch | Tracking: body normal, eyebrows uppercase +0.18em, display slightly tight

## Color

- Strategy: greige ground (not cream, not white), warm near-black ink, one confident plum accent. Zero indigo/violet; plum sits far from it and reads as quiet luxury. Distribution 60 greige neutrals / 30 ink / 10 plum.
- Palette (role -> OKLCH | hex):
  - bg: oklch(0.930 0.012 70) | #F0EBE6
  - surface: oklch(0.972 0.008 60) | #FAF7F4
  - fg: oklch(0.250 0.010 60) | #1F1B1A
  - muted: oklch(0.480 0.015 60) | #746B66
  - border: oklch(0.870 0.015 70) | #DDD5CE
  - accent: oklch(0.380 0.105 345) | #5C2E48
  - accent-fg: oklch(0.985 0.006 40) | #FBF8F6 (contrast on accent ≈ 9:1)
  - accent-soft: oklch(0.905 0.035 350) | #E9D8DE (tint backgrounds, never text)
  - success: oklch(0.480 0.070 150) | #4C6B4F
  - warning: oklch(0.660 0.110 85) | #B08430
  - error: oklch(0.450 0.140 20) | #8E2F3F
- Dark mode overrides: bg #191514, surface #211C1B, fg #EDE6E1, muted #A79C96, border #342D2B, accent #C990B2 (lighter plum sibling), accent-fg #191514, accent-soft #2E2429

## Spacing, radius, shadow

- Spacing base: 8px, scale: 4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 160
- Radius: **2px** structural; pill only for rating badge, avatars, sticky bar buttons
- Shadow approach: **defined edge** — hairlines only; the sticky mobile book bar is the single floating element with a soft shadow

## Layout and composition

- Grid: 12-col, max 1180px, asymmetric image-led compositions (images span 7–12 cols, text 4–5)
- Gutters: 20px mobile, 32px desktop
- Spacing rhythm: tight within groups (8–16px), very loose between sections (120–160px desktop) — airiness is the point
- Signature layout move: alternating full-bleed image / narrow text rows down the page (lookbook spread rhythm); services page is a single-column ledger with 62ch measure offset from the left margin, not centered
- Density: airy | Scanning: Z
- Responsive: mobile-first; breakpoints 640 / 900 / 1200

## Components and states

- Button hierarchy: primary = plum fill + accent-fg, secondary = 1px fg outline, tertiary = underlined text. States: hover (accent lightens to #6E3A57 / outline fills softly), active (translateY 1px), focus-visible (2px plum ring, 2px offset), disabled (muted, 0.6 alpha), loading ("Sending…" with fixed width + spinner)
- Inputs: label above (Jost 400, small), 52px height (airy), 1px border, focus = plum border + ring; service selector on booking form = native select styled to tokens (keyboard-native); errors inline with `aria-describedby`
- Ledger rows: hairline top border, service name + italic descriptor left, price right (tabular-nums), hover = row background tint accent-soft/40
- Overlays: mobile nav sheet (focus-trap, Escape, focus return)
- Empty / loading / error: booking form idle → loading → success panel ("We'll text you back within one business day" + reset) / inline error
- Focus ring: `outline: 2px solid var(--color-accent); outline-offset: 2px`

## Motion

- Duration scale: instant 100ms / fast 150ms / normal 200ms / slow 300ms / sheet 500ms
- Easing: ease-out `cubic-bezier(0.23,1,0.32,1)`; nothing bounces
- What animates: transform + opacity only (fade + 20px rise, stagger 80ms, slower than the cafe — calm)
- Reduced motion: instant reveals, no image parallax/zoom
- Signature motion: images reveal with a gentle clip (scaleY/opacity via GSAP, transform only) as spreads come into view; hero photo 1.05→1.0 over 1.4s

## Iconography

- Set: inline SVG, hairline style (stroke 1.25, round caps, 24px grid) — phone, clock, pin, star, arrow, plus. Never scissor/comb clipart as decoration

## Imagery and illustration

- Mode: photography (AI-generated placeholders, flagged for replacement)
- Rules: soft natural light, muted grading matched to greige ground, hair detail close-ups, interior wide shots with real space, stylist portraits candid (not crossed-arms stock poses)
- Avoid: pink-toned beauty stock, glitter/gold overlays, before/after grids with arrows (unless real)
- Text-over-image contrast: text sits beside or below images; any overlay text gets a ≥0.45 alpha ink scrim

## Dark mode (in scope, auto via prefers-color-scheme)

- Base bg #191514 (warm near-black), fg #EDE6E1, surface #211C1B, border #342D2B
- Accent lighter plum sibling #C990B2; plum fills become #C990B2 with dark text
- Photography unchanged

## Accessibility

- Contrast: AA verified both modes (plum-on-greige ≈ 5.0:1, muted-on-bg ≈ 4.6:1, off-white-on-plum ≈ 9:1)
- Focus: visible ring everywhere | Keyboard: nav, sheet, select, forms operable
- Targets: ≥44px mobile CTAs | Color independence: form errors icon + text
- Reduced motion: honored globally

## Tokens (source of truth)

```css
:root {
  --font-display: "Instrument Serif", Georgia, serif;
  --font-body: "Jost", system-ui, sans-serif;

  --step--1: 0.875rem; --step-0: 1.0625rem; --step-1: 1.375rem;
  --step-2: 1.75rem; --step-3: clamp(1.875rem, 1.5rem + 1.6vw, 3.25rem);
  --step-4: clamp(2.5rem, 1.8rem + 3vw, 4.5rem);
  --step-5: clamp(3rem, 2rem + 4.5vw, 6.5rem);

  --space-1: 4px; --space-2: 8px; --space-3: 12px; --space-4: 16px;
  --space-5: 24px; --space-6: 32px; --space-7: 48px; --space-8: 64px;
  --space-9: 96px; --space-10: 128px; --space-11: 160px;

  --radius: 2px; --radius-pill: 999px;
  --shadow-float: 0 8px 24px oklch(0.25 0.01 60 / 0.16);

  --color-bg: #F0EBE6; --color-surface: #FAF7F4; --color-fg: #1F1B1A;
  --color-muted: #746B66; --color-border: #DDD5CE;
  --color-accent: #5C2E48; --color-accent-fg: #FBF8F6; --color-accent-soft: #E9D8DE;
  --color-accent-hover: #6E3A57;
  --color-success: #4C6B4F; --color-warning: #B08430; --color-error: #8E2F3F;

  --duration-fast: 150ms; --duration-normal: 200ms; --duration-slow: 300ms;
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);
}
@media (prefers-color-scheme: dark) {
  :root {
    --color-bg: #191514; --color-surface: #211C1B; --color-fg: #EDE6E1;
    --color-muted: #A79C96; --color-border: #342D2B;
    --color-accent: #C990B2; --color-accent-fg: #191514;
    --color-accent-soft: #2E2429; --color-accent-hover: #D9A9C4;
  }
}
```

- Adapter: **plain CSS custom properties** (one `tokens.css`), referenced by every component

## Cards and surfaces

- Surfaces: hairline border or pure space; radius 2px; no shadows (border XOR shadow: hairlines win)
- Nesting: no cards-in-cards; the ledger and the spreads are the structure

## Slop audit

- Date: 2026-12-30 | Result: pass (pre-build audit of direction)
- Notes: no Inter/Roboto, no indigo/violet, no pastel-pink salon clichés, no icon-tile feature cards, no hero+3-card+testimonial boilerplate (structure = lookbook spreads + ledger), no gold/glitter, no gradient text

## Changelog

- 2026-12-30: initial design system
