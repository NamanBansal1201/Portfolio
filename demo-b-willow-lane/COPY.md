# COPY — Willow Lane Salon (demo site B)

Voice: Calm, assured, personal. Plain sentences, prices stated without hedging, no exclamation
points, no hype. A stylist who listens more than they talk. Demo business — footer disclaimer.

Facts (fictional demo): 31 Willow Lane, Cedar Hollow · (555) 014-8870 · tel:+15550148870 ·
Tue–Fri 9a–7p, Sat 9a–4p, closed Sun–Mon · 3 stylists · rating badge 4.9 · 240+ Google reviews
(user-specified demo badge) · demo reviews labeled in footer.

## Home

- Eyebrow: Hair salon on Willow Lane
- H1 options:
  - A: "The cut you stop thinking about once it's done." — the real promise: no more fixer appointments (chosen)
  - B: "Cuts, colour and someone who listens first." — clear, lists services, less distinct
  - C: "Cedar Hollow's slow, careful salon." — mood over outcome
- Subhead: "Every appointment starts with a consultation, so the colour you leave with is the colour you asked for."
- Primary CTA: "Book an appointment" → /book
- Secondary CTA: "Call (555) 014-8870" → tel:+15550148870
- Proof line (badge): "4.9 · 240+ Google reviews"
- Sections:
  1. Trust strip → "Open today 9a–7p · 31 Willow Lane, Cedar Hollow · Consultation first"
  2. Services preview (heading: "What we do, and what it costs") → intro: "Starting prices. We confirm the final number at your consultation, before anything begins."
     Ledger rows: Women's cut and style 75 · Men's cut 40 · Balayage 190 · Root colour 110 · Bond repair treatment 45 · Blowout 55
     Link: "See all services" → /services
  3. Lookbook spread → full-bleed image + line: "Colour that grows out kindly. Curls cut with the curl pattern, not against it."
  4. Meet the stylists (heading: "Who you'll sit with") → 3 portraits, one line each:
     - Maya Ortiz — Colour and balayage, 11 years
     - Jordan Ellis — Cuts and curls, 7 years
     - Camille Brooks — Blondes and event styling, 9 years
     Link: "Meet the stylists" → /stylists
  5. Gallery (heading: "Recent work") → 6-image grid, caption: "Sample gallery for this demo."
  6. Reviews (heading: "From people who rebooked") → demo reviews:
     - "Maya is the first stylist who listened before touching my hair. The balayage grew out beautifully six months later." — Erin K.
     - "I've left every other salon in town. This is the one where I rebook before I walk out." — Tomas L.
     - "Jordan cut my daughter's curls without turning them into a triangle. She cried happy tears." — Alicia M.
     Note: "Sample reviews shown for this demo."
  7. Hours + location + map + "Get directions" (placeholder maps URL, listed in README)
  8. CTA band (heading: "Ready when you are") →
     "Send a booking request with the service you want and a day that suits you. We text back within one business day."
     Buttons: "Book an appointment" → /book · "Call (555) 014-8870"

## Services (services)

- H1: "Services and pricing"
- Subhead: "Every price below is a starting point. Hair length and density change the number, and we tell you what it will be before we start."
- Sections (LedgerRows):
  1. "Cuts" — Women's cut and style 75 · Men's cut 40 · Fringe trim 15 · Blowout 55 · Special occasion styling 95
  2. "Colour" — Root colour 110 · Full colour 135 · Partial highlights 95 · Full highlights 165 · Balayage 190 · Toner refresh 45 · Gloss 55
  3. "Treatments" — Bond repair 45 · Deep conditioning 35 · Scalp treatment 40 · Keratin smoothing 280
  4. "Add-ons" — Fringe trim with any colour service 10 · Blow-dry add-on after treatment 25
- Objection rows (mini FAQ):
  - "How long will it take?" → "A cut runs about an hour. Colour with balayage is three to four. We'll tell you when you book."
  - "Can I bring a photo?" → "Bring all of them. We'll say honestly what works on your hair and what doesn't."
  - "What if I want to switch stylists?" → "Say so at the desk. Half the people on our books switched from someone else here."
- CTA band: "Book an appointment" → /book · "Call (555) 014-8870"

## Stylists (stylists)

- H1: "The stylists"
- Subhead: "Three chairs, three specialties. Ask for the one who does what you need."
- Profiles:
  1. Maya Ortiz — Colour and balayage, 11 years
     - "Maya trained in Austin before moving home in 2019. She takes two new colour clients a week so every consultation gets time."
     - Quote: "I'd rather talk you out of a colour you'll hate at week six." (stylist quote, demo)
     - Books for: balayage, colour correction, root work
  2. Jordan Ellis — Cuts and curls, 7 years
     - "Jordan cuts dry, so the shape you see is the shape you leave with. They handle our curly-hair clients and most of the men's cuts."
     - Quote: "Curly hair gets cut the way it actually falls." (demo)
     - Books for: curls, short cuts, fringe
  3. Camille Brooks — Blondes and event styling, 9 years
     - "Camille does our blonding, extensions and wedding-party work. Saturdays fill with her first, so book ahead."
     - Quote: "Bring the dress, the heels, and three photos you love." (demo)
     - Books for: highlights, updos, event styling
- Gallery (heading: "Recent work") → 6-image grid, caption "Sample gallery for this demo."
- CTA band: "Book with a stylist" → /book · note "Tell us the name in the booking form."

## Book (book)

- H1: "Book an appointment"
- Subhead: "Send the service you want and a day that suits you. We text you back within one business day to confirm the time."
- Form fields:
  - Name (required)
  - Phone (required) — "Where we'll text you back"
  - Service (required, native select) — Cut and style / Colour / Balayage / Highlights / Treatment / Not sure, advise me
  - Preferred day (input type date, optional)
  - Anything we should know? (textarea, optional) — "Hair history, a photo you're bringing, the stylist you want."
  - Submit: "Request my appointment"
  - Success: "Request received. We'll text you back within one business day to confirm." + "Send another"
  - Error: "That didn't send. Call (555) 014-8870 and we'll book you over the phone."
- Call block: "Faster by phone" → "(555) 014-8870"
- Hours: Tue–Fri 9a–7p · Sat 9a–4p · Sun–Mon closed · Address 31 Willow Lane, Cedar Hollow · map + directions
- Note: "Requests aren't confirmed until we text back. Walk-ins welcome if a chair is free."

## 404

- H1: "That page is out of the chair."
- Body: "The link may be old. The books are still open."
- CTAs: "Book an appointment" → /book · "See services" → /services

## Shared chrome

- Nav: Home · Services · Stylists · Book + phone button "Call (555) 014-8870"
- Sticky mobile bar (under 768px): "Book" (primary) + "Call" (secondary)
- Footer:
  - Willow Lane Salon · 31 Willow Lane, Cedar Hollow · (555) 014-8870
  - Hours: Tue–Fri 9a–7p, Sat 9a–4p, Sun–Mon closed
  - Services · Stylists · Book · Get directions
  - Demo line (own row): "Demo website by Naman. Fictional business, built to show what's possible."
  - Credit: "Built by Naman" → `/` (portfolio at root)

## Meta (per page)

| Page | Title | Description |
|---|---|---|
| Home | Willow Lane Salon — Cuts and Colour in Cedar Hollow | Consultation-first cuts, colour and balayage at 31 Willow Lane. Book by text back within one business day. |
| Services | Services and Pricing — Willow Lane Salon | Starting prices for cuts, colour, balayage and treatments. Confirmed with you before we begin. |
| Stylists | The Stylists — Willow Lane Salon | Maya, Jordan and Camille: colour, curls and blondes. Three chairs, three specialties. |
| Book | Book an Appointment — Willow Lane Salon | Send the service and a day that suits you. We text back within one business day. |
| 404 | Page not found — Willow Lane Salon | That page is out of the chair. See services or book at Willow Lane Salon. |

## [NEED] flags for a real client

| Claim they'd want | Why it fails here | What would unlock it |
|---|---|---|
| "4.9 · 240+ Google reviews" | Demo badge | Live Google badge or review export |
| Named reviews | Sample copy | Real review screenshots |
| Stylist bios, years, quotes | Invented demo details | Real bios and photos |
| Price list | Demo prices | Confirmed current price sheet |
| "text back within one business day" | Promise without evidence | Owner confirms the response promise |
| Address / phone / hours / map link | Fictional placeholders | Confirmed NAP + Maps URL |
