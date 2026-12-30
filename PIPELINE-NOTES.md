# Pipeline notes — how this package was built (2026-12-30)

Stage record for `agency-site-pipeline`: brief → design → architecture → copy →
build → connect → QA → deliver. Decisions, bugs found, and honest deviations.

## Decisions
- **Stack:** Astro multi-page, three sites as npm workspaces in one repo
  (`naman-three-sites`). Node 24 / npm 12. Static output → trivially deployable.
- **Base paths** — the portfolio serves the domain root (`/`); demos stay at
  `/maple-crumb/` and `/willow-lane/`. Astro `base` is set only on the demos, and
  every internal href is pre-prefixed so cross-site nav ("see the live demos")
  works from any host root and under the local preview server.
- **3D hero:** portfolio only, raw WebGL (~4.4 KB, no library) — keeps the 3D chunk
  far under the <60 KB budget in `portfolio-naman/DESIGN.md`.
- **Photos:** Burst (Shopify free license) for both demos; raw download candidates
  deleted at delivery; license credits ship as `photo-credits/`.
- **Fonts:** Google Fonts CDN — Bricolage Grotesque + Instrument Sans (portfolio),
  Fraunces + Public Sans (cafe), Instrument Serif + Jost (salon). Distinct identity
  per site, zero overlap.
- **Portfolio palette:** warm editorial studio — cream `#F7F2E9`, warm ink `#241C14`,
  terracotta `#BB4A1E`, deep-sage `#46523E` bands, butter `#E8B33C` chips
  (user-selected; redirected from the initial palette offer).
- **Contact email:** `nbansal9886@gmail.com` (user-supplied) in
  `index.astro` ×2, `contact.astro` ×2, `Footer.astro`.
- **Dashboard states:** driven by `?state=empty|loading|stale|tiny|error` with a
  visible "Preview states" link row — states are demonstrable in a static site.
- **QA without viewport control:** iframe harness `qa/qa.html` renders every
  route at 360/768/1440 in one page and prints a pass/fail table.

## Bugs found and fixed during QA
1. **Hero froze at 0 draws** — `Hero3D.astro` used the non-standard
   `IntersectionObserverEntry.isVisible` (false in this engine). Switched to standard
   `isIntersecting` → 885 draws/2 s, wireframe animates.
2. **Portfolio dark-mode form colors below AA** — `--color-error`/`--color-success`
   had no dark overrides (2.7:1). Added `#ff9588`/`#93a586`.
3. **Salon muted text 4.39:1 in light mode** — `--color-muted` darkened
   `#746b66 → #6f6661`.
4. **Preview server** — URL-encoded space in ROOT broke path resolution; per-site
   404 fallback added (`scripts/serve-preview.mjs`).
5. **Not bugs (timing/tooling artifacts, verified):** content-reveal false alarm
   (measured mid-animation); mobile-nav `aria-expanded` probe timing;
   harness screenshot lagging one frame (re-verified from disk — all iframes load
   the correct URLs/h1s).
6. **Domain root served nothing** (user-found) — the portfolio originally built to
   `/naman/`, so the bare domain 404'd. Portfolio now builds to the preview/deploy
   root (`/`), demos into subfolders after it; build order in `package.json` matters
   because Astro empties `outDir`. Old `/naman/…` URLs 301 via `vercel.json`.
7. **QA harnesses would have shipped** (user-found) — `qa.html`/`rm-test.html` lived
   in `preview/`, the deploy output. Moved to `qa/` and served by the preview server
   at `/qa.html` + `/rm-test.html`; `rm-test.html` now imports the built Hero3D module
   by regex so it survives content-hashed rebuilds.
8. **Forms faked success with no endpoint** (user-found) — the portfolio forms now
   POST to Web3Forms (`WEB3FORMS_KEY` constant, empty until configured) and show an
   honest error until the key exists; demo forms are demo-only by design.
9. **`og:image` pointed at a nonexistent file** — default was
   `/preview-screenshots/home-a.png`; real asset is `/previews/home-a.jpg`.
10. **Plain-text 404 on unknown root paths** — the preview server's fallback now
    falls through to the styled root 404 (demo subpaths keep their own styled 404).

## Deviations from the gate spec (honest)
- **Gate F:** Lighthouse perf scoring unavailable in this environment (the tool
  audits a11y/SEO/best-practices only and cannot emulate a device). Substituted
  Performance API metrics: FCP ≤192 ms, LCP ≤260 ms, CLS 0, TTFB 8–18 ms,
  transfer 139–513 KB. Run Lighthouse locally before a real launch.
- **Gate D freeze frames:** hero has no `?t=` param; determinism proven on the
  reduced-motion path instead — `qa/rm-test.html` forces `reduce` before the
  real built module executes, and two captures 2.5 s apart are SHA-256 identical.
- **Screenshots:** full-page stitching is broken in this browser → viewport captures.
- **Reduced-motion harness initially misleading:** the module picks line colors from
  `prefers-color-scheme` (browser runs dark) while the first harness ground was
  cream — the "missing" wireframe was a harness mismatch, not a site bug. Harness
  now uses the dark palette and shows the full composed still.

## Reusable QA scripts
| Tool | Command | Last run |
|---|---|---|
| Link check | `node scripts/link-check.mjs` | 264/264 resolve, exit 0 |
| Contrast audit | `node scripts/contrast-audit.mjs` | ALL PASS, 3 sites × light/dark |
| 3-width overflow | `qa/qa.html?pages=…` (served at `/qa.html`) | 42/42 OK |
| Reduced-motion | `qa/rm-test.html` (served at `/rm-test.html`) | hash-identical still frames |

## Where everything lives
```
BRIEF.md                      source of truth for every claim/number
README.md                     repo-facing guide + placeholder list
QA.md                         seven-gate results + evidence index
PIPELINE-NOTES.md             this file
qa-evidence/                  13 screenshots referenced by QA.md
scripts/                      serve-preview, link-check, contrast-audit
qa/                          QA harnesses (qa.html, rm-test.html) — outside the deploy output
preview/                      built sites (gitignored): portfolio at root, demos in subfolders
demo-a-maple-crumb/           DESIGN.md · ARCHITECTURE.md · COPY.md · src · public
demo-b-willow-lane/           same structure
portfolio-naman/              same structure + public/previews (demo card images)
photo-credits/                Burst image licenses/credits (JSON)
```
