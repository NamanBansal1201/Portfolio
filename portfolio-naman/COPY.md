# COPY — Naman portfolio (unit 3)

Voice: Confident, minimal, honest. First person, short declaratives, prices stated flat.
No testimonials, no client logos, no invented stats, no exclamation points. The two demo
sites are the only proof shown, and they're labeled as demos. Signed "Naman".

Facts used (user-supplied): free homepage mockup first, pay only if you like it ·
full site $499 flat, half to start, half at launch · care plan $49/month ·
2 revision rounds · email nbansal9886@gmail.com ·
"Most sites go live in about two weeks" → [NEED: confirm timeline] (see flags).

## Home

- Eyebrow: Websites for local businesses
- H1 (locked, user-supplied): "Websites for local businesses that deserve to be found."
- Sub (locked, user-supplied): "I build fast, beautiful websites for cafes, salons, groomers and trades — the kind your reviews already deserve."
- Primary CTA: "Get a free homepage mockup" → /contact
- Secondary CTA: "See the two demos" → #demos
- Sections:
  1. The offer (heading: "See it first. Pay only if you like it.")
     Body: "I build a mockup of your homepage before you pay anything. You look at it, tell me what you think, and decide from there. If it's not what you wanted, you pay nothing and we're done. If it is, the full site is $499 flat."
     Rows (plain, hairline):
     - Homepage mockup — Free, before any payment
     - Full site — $499 flat
     - To start — Half when you approve the mockup
     - At launch — Half when it's live
     - Care plan, optional — $49 a month after launch
     CTA: "Get a free homepage mockup" → /contact
  2. What's included (heading: "What $499 gets you") — numbered rows 01–09:
     01 Homepage — "Your promise, your photos, your reviews, one clear action. The page people land on."
     02 Services or menu page — "Everything you offer with prices, readable on a phone in ten seconds."
     03 About — "Who's behind the business and why you do it, in your own words."
     04 Reviews section — "Your real reviews on your own site, where people read them before they call."
     05 Contact page — "Map, hours, phone, and a form that sends every enquiry straight to you."
     06 Mobile-first — "Built on a phone first, because that's where your customers are."
     07 Basic SEO — "Page titles, descriptions and business details so Google knows what you are and where you are."
     08 Launch help — "I publish it, connect your domain, and check it on your phone and mine before we call it live."
     09 Two revision rounds — "Two passes of changes after the first build."
  3. Live demos (heading: "Two sites you can open right now") — id="demos"
     Intro: "Demo businesses I built to show the work. No invented clients, no borrowed photos of someone else's brand."
     Card A → ../maple-crumb/ — "Maple & Crumb, a cafe. Food photography, a printed-menu layout with prices, tap-to-call on every screen." Tag: Demo
     Card B → ../willow-lane/ — "Willow Lane Salon. A calm, airy site with a full price list, stylist profiles and a booking form." Tag: Demo
  4. How it works (heading: "How it works") — numbered rows 01–04:
     01 Free mockup — "You send photos, your menu or services, and your hours. I send back a homepage mockup."
     02 You approve the look — "We change what you don't like. If it's still not right, you walk away and pay nothing."
     03 I build it — "The rest of the pages, your content, wired to your domain, checked on phone and desktop."
     04 Launch and dashboard — "We go live, and your dashboard shows every enquiry the site brings in."
     CTA: "Get a free homepage mockup" → /contact
  5. Care plan (heading: "After launch, if you want it")
     Body: "$49 a month: hosting help, small updates when your hours or menu change, and a private dashboard showing the enquiries the site has brought in. Skip it and the site still runs, and it's still yours."
     Demo dashboard link → /dashboard/ — "Open the demo dashboard" (labeled Demo data)
  6. FAQ (heading: "Questions people ask")
     - Q: "How much does it cost?" A: "$499 for the full site, flat. Half to start, half at launch. The care plan is $49 a month and optional."
     - Q: "How long does it take?" A: "Most sites go live about two weeks after I get your photos and details." [NEED: confirm timeline]
     - Q: "What if I don't like the mockup?" A: "You pay nothing. The mockup is free, and there's no obligation to continue."
     - Q: "Do I own the site?" A: "Yes. It's yours at launch, and the domain is registered in your name."
     - Q: "What do you need from me?" A: "Photos of your place, your menu or services with prices, your hours, and your contact details. A logo if you have one."
  7. Contact CTA (heading: "Start with a free mockup")
     Body: "Tell me what your business is and where you're stuck. I reply within one business day, usually with a first question or two."
     Form: Name · Business type (select) · Email · What do you need? (textarea)
     Submit: "Send my details"
     Success: "Got it. I'll reply within one business day about your free mockup."
     Error: "That didn't send. Email me at nbansal9886@gmail.com and I'll pick it up from there."
     Sign-off: "Naman"
     Email: nbansal9886@gmail.com (mailto)

## Contact (contact)

- H1: "Start with a free mockup"
- Subhead: "No payment details, no contract. You see the homepage first."
- Form: same as Home form + note under submit: "I reply within one business day."
- "What I need from you" rows:
  - Photos — "Your storefront, your product, your team. Phone photos are fine."
  - Menu or services with prices — "A photo of the printed menu or a typed list works."
  - Hours — "Including the days you're closed."
  - Contact details — "Phone, email, and the address you want on the site."
- Price recap: "Full site $499 flat · Half to start, half at launch · Care plan $49/month optional"
- Email block: nbansal9886@gmail.com (mailto), signed "Naman"

## /dashboard (demo dashboard) — Stage 6 detail

- Title: "Enquiry dashboard — demo"
- Persistent label: "Demo data" pill on every view; page note: "Sample data showing what the care-plan dashboard looks like."
- One question the screen answers: "Is the site bringing in enquiries, and which one do I answer now?"
- KPI row:
  - Enquiries this week: 12 (vs 8 last week) — baseline shown
  - Median time to first reply: 3h 20m (goal under 1 business day)
  - Booked: 5 of 12
  - Source split: Google search 6 · Direct 4 · Referral 2
- Chart: daily enquiries, last 14 days (bar), plus prior-week comparison
- Lead table: name (generic demo: "Dana R. — cafe"), service/need, source, received, status chip (new / replied / booked), first reply time
- States: normal · empty (?state=empty) · loading (?state=loading) · stale (?state=stale, numbers stay with a 3-days-old notice) · tiny (?state=tiny, one enquiry, no comparisons or percentages) · error (?state=error)
- Row language: words + arrows with color, never color alone

## 404

- H1: "That link is off the map."
- Body: "Nothing here. The rest of the site is one tap away."
- CTAs: "Back home" → / · "Get a free homepage mockup" → /contact

## Shared chrome

- Nav: Home · Demos (→ /#demos) · Pricing (→ /#offer) · Contact + button "Get a free mockup" → /contact
- Sticky mobile bar: "Get a free mockup" (primary, full width)
- Footer:
  - Naman — websites for local businesses · nbansal9886@gmail.com
  - Home · Demos · Pricing · Contact · Demo dashboard
  - Demo sites: Maple & Crumb · Willow Lane Salon
  - Line: "Built by Naman. Demo businesses are labeled as demos; no client work is claimed here."

## Meta (per page)

| Page | Title | Description |
|---|---|---|
| Home | Naman — Websites for local businesses | Fast, beautiful sites for cafes, salons, groomers and trades. Free homepage mockup first, $499 flat if you like it. |
| Contact | Free Homepage Mockup — Naman | Send your details and see a homepage mockup before you pay anything. Reply within one business day. |
| Dashboard | Enquiry Dashboard (demo) — Naman | What the care-plan enquiry dashboard looks like: leads, sources, response times. Demo data. |
| 404 | Page not found — Naman | That link is off the map. See the demo sites or start a free mockup. |

## [NEED] flags for Naman (before this goes live)

| Claim / item | Why it's flagged | What unlocks it |
|---|---|---|
| "Most sites go live about two weeks" | Timeline not supplied by you | Your real average, or replace with "I'll give you a date with the mockup" |
| "I reply within one business day" | Promise not confirmed | Your real reply time |
| Demo preview screenshots | Built after the demos | Auto-taken at QA stage; swap anytime |
| Domain/hosting wording in FAQ | Not specified | Adjust if you hand off differently |
