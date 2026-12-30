// Contrast audit: parses tokens.css (light + dark) for each site and computes
// WCAG ratios for the text/background pairs each site actually uses.
// Run: node scripts/contrast-audit.mjs   (exit 0 = all pass)
import { readFileSync } from 'node:fs';

const sites = [
  { name: 'portfolio-naman', pairs: 'portfolio' },
  { name: 'demo-a-maple-crumb', pairs: 'generic' },
  { name: 'demo-b-willow-lane', pairs: 'generic' },
];

function parseTokens(path) {
  const src = readFileSync(path, 'utf8');
  const readDecls = (text) => {
    const out = {};
    for (const m of text.matchAll(/(--[\w-]+):\s*(#[0-9a-fA-F]{3,8})/g)) out[m[1]] = m[2];
    return out;
  };
  const rootIdx = src.indexOf(':root');
  const rootStart = src.indexOf('{', rootIdx);
  let depth = 0, rootEnd = rootStart;
  for (let i = rootStart; i < src.length; i++) {
    if (src[i] === '{') depth++;
    if (src[i] === '}') depth--;
    if (depth === 0) { rootEnd = i; break; }
  }
  const light = readDecls(src.slice(rootStart, rootEnd));
  const dark = { ...light };
  const mediaIdx = src.indexOf('prefers-color-scheme: dark');
  if (mediaIdx !== -1) {
    const mStart = src.indexOf('{', mediaIdx);
    depth = 0;
    let mEnd = mStart;
    for (let i = mStart; i < src.length; i++) {
      if (src[i] === '{') depth++;
      if (src[i] === '}') depth--;
      if (depth === 0) { mEnd = i; break; }
    }
    Object.assign(dark, readDecls(src.slice(mStart, mEnd)));
  }
  return { light, dark };
}

function lum(hex) {
  const n = parseInt(hex.slice(1), 16);
  const c = [(n >> 16) & 255, (n >> 8) & 255, n & 255].map((v) => {
    v /= 255;
    return v <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4;
  });
  return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2];
}
const ratio = (a, b) => {
  const [x, y] = [lum(a), lum(b)].sort((p, q) => q - p);
  return Math.round(((x + 0.05) / (y + 0.05)) * 100) / 100;
};
// blend fg over bg at alpha (color-mix approximation)
const blend = (fg, bg, alpha) => {
  const p = (h) => [1, 3, 5].map((i) => parseInt(h.slice(i, i + 2), 16));
  const [fr, fg_, fb] = p(fg);
  const [br, bg_, bb] = p(bg);
  const hex = (v) => Math.round(v).toString(16).padStart(2, '0');
  return `#${hex(fr * alpha + br * (1 - alpha))}${hex(fg_ * alpha + bg_ * (1 - alpha))}${hex(fb * alpha + bb * (1 - alpha))}`;
};

// shared pairs: [label, fg(token or hex), bg(token), min]
const generic = (t) => [
  ['body text on page bg', t['--color-fg'], t['--color-bg'], 4.5],
  ['body text on surface', t['--color-fg'], t['--color-surface'], 4.5],
  ['muted text on page bg', t['--color-muted'], t['--color-bg'], 4.5],
  ['muted text on surface', t['--color-muted'], t['--color-surface'], 4.5],
  ['link/accent on bg', t['--color-accent-ink'] || t['--color-accent-strong'] || t['--color-accent'], t['--color-bg'], 4.5],
  ['btn-primary text on accent', t['--color-accent-fg'], t['--color-accent'], 4.5],
  ['form error text on surface', t['--color-error'], t['--color-surface'], 4.5],
  ['form error border on surface (UI)', t['--color-error'], t['--color-surface'], 3],
  ['field border on surface (UI)', t['--color-border'], t['--color-surface'], 1.2],
];

const portfolio = (t) => [
  ...generic(t).filter((p) => !p[0].startsWith('link/accent')),
  ['link/accent-ink on bg', t['--color-accent-ink'], t['--color-bg'], 4.5],
  ['link/accent-ink on surface', t['--color-accent-ink'], t['--color-surface'], 4.5],
  ['butter chip text (fixed #14100c)', '#14100c', t['--color-butter'], 4.5],
  ['sage band body (fg on sage-deep)', t['--color-accent-fg'], t['--color-sage-deep'], 4.5],
  ['sage band muted (78% cream blended)', blend(t['--color-accent-fg'], t['--color-sage-deep'], 0.78), t['--color-sage-deep'], 4.5],
  ['success delta on surface', t['--color-success'], t['--color-surface'], 4.5],
  ['status new chip on bg', t['--color-accent-ink'], t['--color-bg'], 4.5],
  ['accent swatch on surface (UI)', t['--color-accent'], t['--color-surface'], 3],
];

let fail = 0;
for (const site of sites) {
  const { light, dark } = parseTokens(`C:/Users/Acer/Documents/Default Project/${site.name}/src/styles/tokens.css`);
  for (const [mode, t] of [['light', light], ['dark', dark]]) {
    console.log(`\n== ${site.name} / ${mode.toUpperCase()} ==`);
    for (const [label, fg, bg, min] of (site.pairs === 'portfolio' ? portfolio : generic)(t)) {
      if (!fg || !bg) { console.log(`SKIP ${label}`); continue; }
      const r = ratio(fg, bg);
      const ok = r >= min;
      if (!ok) fail++;
      console.log(`${ok ? 'PASS' : 'FAIL'}  ${r.toFixed(2)}:1 (min ${min})  ${label}  [${fg} on ${bg}]`);
    }
  }
}
console.log(`\n${fail === 0 ? 'ALL PASS' : fail + ' FAILURES'}`);
process.exit(fail ? 1 : 0);
