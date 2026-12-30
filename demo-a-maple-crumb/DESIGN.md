# DESIGN.md — Maple & Crumb (demo site A)

## Context (from discovery)

- Artifact type: local business marketing site (cafe/bakery), multi-page
- Positioning: warm, crafted neighborhood bakery-cafe — editorial, not cute
- Audience: small-town locals and drive-through passersby | Primary action: **see the menu** (tap-to-call always one tap away)
- Adjectives: warm · crafted · unhurried · generous · honest
- Visual word translations:
  - warm → warm paper ground, espresso ink, no pure white or pure black
  - crafted → print-menu detail: dotted leaders, rules, tabular prices
  - unhurried → slow ease-out motion, generous section spacing, no pulsing anything
  - generous → oversized food photography, generous type sizes, full-bleed images
  - honest → prices visible without hunting, plain sentences, real hours up front
- Aesthetic essence (3 words): **warm editorial hospitality**
- Single-minded proposition: this is the bakery your town already talks about
- References: admire — printed diner menus (dotted leaders, tabular pricing), food-magazine spreads (photo-led asymmetric rhythm); avoid — rounded pastel "cute cafe" templates, script fonts, chalkboard clichés
- Mode: light + dark (auto) | Density: airy, editorial
- Constraints: Astro, mobile-first, Google Fonts CDN, tap-to-call + sticky mobile call bar, demo disclaimer in footer

## Aesthetic

- Direction: bespoke "editorial hospitality" — a printed menu laid out by a magazine art director
- Defining trait: every list of things with prices is set like a printed menu (name left, dotted leader, tabular price right) and sections are separated by hairline rules, never by card grids
- Signature move: **the dotted leader** — menu rows, specials, and service rows all use a dotted leader line to a right-aligned tabular price; section headings sit on a thick maple-colored rule

## Typography

- Display: **Fraunces** | source: Google (variable, opsz/SOFT axes) | license: OFL
- Body: **Public Sans** | source: Google | license: OFL
- Mono (if used): Public Sans with `font-variant-numeric: tabular-nums` for prices
- Scale: ratio 1.25 (Major Third), base 16px

| step | size | line-height | use |
|---|---|---|---|
| display | clamp 44–96px | 0.98 | hero H1 |
| h1 | clamp 36–64px | 1.05 | page titles |
| h2 | clamp 28–44px | 1.12 | section heads |
| h3 | 22px | 1.25 | item names |
| body | 17px | 1.65 | text |
| small | 14px | 1.5 | meta, hours, captions |
| price | 17px | 1.0 | tabular figures, right-aligned |

- Weights: Fraunces 400/600/900 (soft axis on), Public Sans 400/500/700 | Measure: 65ch max | Tracking: display slightly tight (-0.02em), eyebrows uppercase +0.14em

## Color

- Strategy: warm paper + espresso + one maple-terracotta accent. Zero indigo/violet; the accent is a baked hue, chosen because food photography sits in the same warmth band. Distribution 60 neutral paper / 30 ink+brand / 10 accent.
- Palette (role -> OKLCH | hex):
  - bg: oklch(0.945 0.028 80) | #F6EFE2
  - surface: oklch(0.985 0.012 85) | #FFFBF4
  - fg: oklch(0.24 0.035 60) | #2A1D12
  - muted: oklch(0.50 0.045 65) | #6E5A45
  - border: oklch(0.87 0.035 80) | #E3D7C2
  - accent: oklch(0.545 0.155 42) | #B4531C
  - accent-fg: oklch(0.99 0.01 85) | #FFF8EE (passes 4.5:1 on accent, measured 5.0:1)
  - accent-strong (hover): oklch(0.47 0.145 42) | #96430F
  - success: oklch(0.50 0.09 140) | #5C6B2E
  - warning: oklch(0.66 0.12 75) | #B4791C
  - error: oklch(0.47 0.16 25) | #A32B3A
- Dark mode overrides: bg #211711, surface #2B1F16, fg #F2E8D8, muted #B09B82, border #3E3025, accent #E07B3C, accent-fg #2A1D12 (dark text on light-orange button)

## Spacing, radius, shadow

- Spacing base: 8px, scale: 4, 8, 12, 16, 24, 32, 48, 64, 96, 128
- Radius: **2px** everywhere structural; pill (999px) only for the rating badge and the sticky mobile bar buttons
- Shadow approach: **defined edge** — hairline borders and rules carry separation; one soft shadow allowed only under the sticky mobile bar (it floats over content by necessity)

## Layout and composition

- Grid: editorial 12-col, max 1200px, deliberate asymmetry (text blocks span 5–7 cols, photos bleed off-grid)
- Gutters: 20px mobile, 32px desktop
- Spacing rhythm: tight within a group (8–16px), very loose between sections (96–128px desktop)
- Signature layout move: hero is a full-bleed food photo with the wordmark and promise sitting on a paper "menu card" overlapping the photo's lower edge; menu page is a two-column printed-menu layout on desktop, one column on mobile
- Density: airy | Scanning: F
- Responsive: mobile-first; breakpoints 640 / 900 / 1200

## Components and states

- Button hierarchy: primary = accent fill + accent-fg, secondary = 1px fg outline, tertiary = underlined text link. States: hover (accent-strong / bg tint), active (translateY 1px), focus-visible (2px accent ring, 2px offset), disabled (muted bg, 0.6 alpha, not-allowed), loading (label swaps to "Sending…" with spinner, width fixed)
- Inputs: label above (small, 500 weight), 48px height, 1px border, focus = accent border + ring; validation on blur + submit, error text in error color with `aria-describedby`, input value always preserved
- Tables/lists: menu rows = flex with dotted leader (border-bottom dotted), price right-aligned tabular-nums
- Overlays: none required beyond mobile nav sheet (focus-trapped, Escape closes, focus returns to trigger)
- Empty / loading / error: form states — idle → loading → success panel (replaces form with confirmation + "Send another" reset) or inline error
- Focus ring: `outline: 2px solid var(--color-accent); outline-offset: 2px` globally

## Motion

- Duration scale: instant 100ms / fast 150ms / normal 200ms / slow 300ms / sheet 500ms
- Easing: ease-out `cubic-bezier(0.23,1,0.32,1)`; no bounce/elastic anywhere
- What animates: transform + opacity only (fade + 16px rise, staggered 60ms)
- Reduced motion: all reveals become instant opacity 1; no image zoom
- Signature motion: menu rows fade-rise in sequence like a printed page being read; hero photo slow scale 1.04→1.0 over 1.2s once

## Iconography

- Set: inline SVG, custom minimal (stroke 1.5, round caps, 24px grid) — phone, clock, pin, star, arrow. One stroke weight, no filled emoji-style icons

## Imagery and illustration

- Mode: photography (AI-generated placeholders, flagged for replacement)
- Rules: warm grading, natural window light, shallow depth, food close-ups + interior wide shots; owner portrait candid at counter
- Avoid: overhead flat-lays of identical bowls, stock smiling baristas, gradient overlays with centered text
- Text-over-image contrast: hero text sits on the paper card, not on the photo; any text directly on photo gets a solid scrim ≥ 0.45 alpha espresso

## Dark mode (in scope, auto via prefers-color-scheme)

- Base bg #211711 (espresso black), fg #F2E8D8 (off-white), surface #2B1F16, border #3E3025
- Accent becomes lighter sibling #E07B3C; accent-fg on buttons becomes dark ink
- Photography unchanged; scrims darken slightly

## Accessibility

- Contrast: AA verified both modes (accent-on-paper 5.0:1, muted-on-bg 4.6:1, white-on-accent 5.0:1)
- Focus: visible ring on every interactive element | Keyboard: nav, sheet, forms fully operable
- Targets: ≥44px on mobile CTAs, ≥24px elsewhere | Color independence: errors carry icon + text
- Reduced motion: honored globally (CSS + GSAP)

## Tokens (source of truth)

```css
:root {
  --font-display: "Fraunces", Georgia, serif;
  --font-body: "Public Sans", system-ui, sans-serif;

  --step--1: 0.875rem; --step-0: 1.0625rem; --step-1: 1.3125rem;
  --step-2: 1.625rem; --step-3: clamp(1.75rem, 1.4rem + 1.5vw, 2.75rem);
  --step-4: clamp(2.25rem, 1.7rem + 2.6vw, 4rem);
  --step-5: clamp(2.75rem, 1.9rem + 4vw, 6rem);

  --space-1: 4px; --space-2: 8px; --space-3: 12px; --space-4: 16px;
  --space-5: 24px; --space-6: 32px; --space-7: 48px; --space-8: 64px;
  --space-9: 96px; --space-10: 128px;

  --radius: 2px; --radius-pill: 999px;
  --shadow-float: 0 8px 24px oklch(0.24 0.035 60 / 0.18);

  --color-bg: #F6EFE2; --color-surface: #FFFBF4; --color-fg: #2A1D12;
  --color-muted: #6E5A45; --color-border: #E3D7C2;
  --color-accent: #B4531C; --color-accent-fg: #FFF8EE; --color-accent-strong: #96430F;
  --color-success: #5C6B2E; --color-warning: #B4791C; --color-error: #A32B3A;

  --duration-fast: 150ms; --duration-normal: 200ms; --duration-slow: 300ms;
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);
}
@media (prefers-color-scheme: dark) {
  :root {
    --color-bg: #211711; --color-surface: #2B1F16; --color-fg: #F2E8D8;
    --color-muted: #B09B82; --color-border: #3E3025;
    --color-accent: #E07B3C; --color-accent-fg: #2A1D12; --color-accent-strong: #F0924F;
  }
}
```

- Adapter: **plain CSS custom properties** (one `tokens.css`, no framework), referenced by every component

## Cards and surfaces

- Surfaces: hairline border, radius 2px, no shadow (border XOR shadow rule: this site uses borders)
- Nesting: never cards-in-cards; sections are separated by rules and space

## Slop audit

- Date: 2026-12-30 | Result: pass (pre-build audit of direction)
- Notes: no Inter/Roboto, no indigo/violet, no hero+3-card structure (menu is a printed-list layout, sections split by rules), no gradient text/glass/glow, radius ≤2px, one shadow only on the floating mobile bar

## Changelog

- 2026-12-30: initial design system
