# BRIEF — One project, three units (demo A · demo B · portfolio)

Pipeline: agency-site-pipeline. This file is the source of truth for Stage 0.
All three units are built by one person (Naman) as a sales asset.

---

## UNIT 1 — DEMO SITE A: "Maple & Crumb" (cafe/bakery, fictional)

### Fundamentals
- Type / niche: Cafe + bakery (niche playbook #3, restaurant/cafe)
- Location: 214 Birch Street, Cedar Hollow — a fictional small US town
- Years / team size: 8 years, owner + 4 staff (owner: Nora Whitfield)

### Primary action (the one thing the site must drive)
- **See the menu** (hero primary), with tap-to-call always one tap away (secondary, sticky on mobile)

### Brand adjectives (3–5) · 3-word aesthetic essence
- warm · crafted · unhurried · generous · honest
- Essence: **warm editorial hospitality**

### Reference sites
1. Printed diner/cafe menus with dotted leaders and tabular pricing — transpose the tabular menu rhythm
2. Editorial food magazines (e.g. Kinfolk-style spreads) — transpose the photography-led asymmetric layout, never the layout itself

### Supplied assets
- Logo: missing (wordmark set in the display face)
- Photos: AI-generated placeholders (food, interior, owner portrait, pastries) — all flagged for replacement
- Copy: written in Stage 3
- Brand colors: missing → derived in Stage 1

### Proof points (demo content — business is fictional, site carries a demo disclaimer)
- Rating badge: "4.9 · 800+ Google reviews" (user-specified demo badge)
- Reviews: realistic sample reviews, clearly demo content, footer disclaimer
- Prices: published menu prices (demo)
- Missing (becomes [NEED] flags for a real client): real review export, real photos, real hours

### Dashboard numbers — N/A for this unit (no dashboard on demo A)

### Constraints
- Mobile-first, fast loading, tap-to-call + sticky mobile call bar
- Multi-page: Home (long-scroll sections) · Menu · About/Story · Contact/Enquiry
- Footer must state: "Demo website by Naman. Fictional business, built to show what's possible."

---

## UNIT 2 — DEMO SITE B: "Willow Lane Salon" (hair salon, fictional)

### Fundamentals
- Type / niche: Hair salon (niche playbook #6, salon/spa)
- Location: 31 Willow Lane, Cedar Hollow (same fictional town — the two demos can even cross-reference the town)
- Years / team size: 5 years, 3 stylists + owner

### Primary action (the one thing the site must drive)
- **Book an appointment** (hero primary), tap-to-call secondary, sticky mobile book/call bar

### Brand adjectives (3–5) · 3-word aesthetic essence
- refined · calm · personal · airy · assured
- Essence: **soft editorial luxury**

### Reference sites
1. High-end salon lookbooks / fashion editorial — transpose the imagery-led, generous-whitespace rhythm
2. Skincare brand sites (Aesop-like restraint) — transpose the quiet type + product-grid discipline

### Supplied assets
- Logo: missing (wordmark in display face)
- Photos: AI-generated placeholders (salon interior, stylists ×3, hair gallery ×6) — flagged for replacement
- Copy: written in Stage 3
- Brand colors: missing → derived in Stage 1

### Proof points (demo content — fictional business, demo disclaimer in footer)
- Rating badge: "4.9 · 240+ Google reviews" (demo)
- Services with published prices (demo)
- Reviews: realistic sample reviews (demo)
- Missing ([NEED] for a real client): real review export, stylist bios/photos, price list

### Dashboard numbers — N/A for this unit

### Constraints
- Mobile-first, sticky book bar on mobile
- Multi-page: Home (sections) · Services & Pricing · Stylists + Gallery · Book/Contact
- Footer: same demo disclaimer

---

## UNIT 3 — PORTFOLIO: "Naman" (freelance website builder)

### Fundamentals
- Type / niche: Freelancer portfolio / service-sales site (not in playbook → new entry)
- Audience: local business owners (cafes, salons, groomers, trades)
- No physical location (serves clients remotely); first-person, signed "Naman"

### Primary action (the one thing the site must drive)
- **Request a free homepage mockup** (the offer's step 1)

### Brand adjectives (3–5) · 3-word essence
- confident · minimal · honest
- Essence: **assured minimal, one accent**

### Reference sites
1. Independent studio/freelancer portfolios — transpose the work-led, no-fluff structure
2. Well-set pricing pages with plain language — transpose the plain-spoken offer presentation

### Supplied assets
- Demo links: to Demo A and Demo B (relative links, documented as swappable)
- Photos: none needed beyond a small set of AI-generated site-preview images (screenshots of the two demos can be generated after build)
- Email: placeholder constant, listed in the placeholders file

### Proof points — HARD RULE
- **NO fake clients, NO fake testimonials, NO invented stats.** The two demo sites are labeled as demos, which is the only "proof" shown.
- Claims allowed: pricing ($499 flat, half/half), care plan ($49/month), what's included, process steps, FAQ answers — all user-supplied facts.

### Dashboard numbers (this unit ships a REAL demo dashboard page for the care plan)
| Number | Decision it supports |
|---|---|
| Enquiries this week (vs last week) | Is the site bringing in more leads? |
| Enquiries by source (Google / direct / referral) | Where should the owner's attention go? |
| Median time to first reply | Are we losing leads to slow replies? |
| Enquiry list with status (new / replied / booked) | Which lead do I answer right now? |
| Empty / loading / error states | What does the owner see when nothing has come in yet? |

The dashboard is explicitly labeled **demo data** (seeded fixture).

### Constraints
- Sections specified by user: hero, the offer, what's included, live demos, how it works, care plan, FAQ, contact
- One 3D hero scene (Three.js) — portfolio only
- Honest, confident, first person, signed "Naman"
- Multi-page: Home · Work/Demos (may be a home section + separate page) · Contact; dashboard at /dashboard (demo)

---

## Excluded from scope (stated in delivery)
- Logo design · photography shoots · e-commerce · custom booking integrations · ongoing edits
- Real client proof of any kind on the portfolio (no fake testimonials, no invented stats)

## Stack decisions (user-confirmed, Stage 0b)
- **Astro**, multi-page per site (Home + inner pages), 3 separate Astro projects in one repo
- 3D hero: **portfolio only**; photo heroes with GSAP motion on the demos
- One real demo **dashboard** page (portfolio care-plan proof)
- Photos: **AI-generated**, listed as placeholders
- Fonts: **Google Fonts CDN**
