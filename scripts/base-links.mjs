// Codemod: make internal links base-aware for each site's Astro `base` config.
// - cross-site relative (../site/) -> absolute (/site/)
// - internal absolute href="/ and src="/ -> prefixed with this site's base
// - skips already-prefixed paths (idempotent)
import { readdirSync, readFileSync, writeFileSync, statSync } from 'node:fs';
import { join } from 'node:path';

const root = 'C:/Users/Acer/Documents/Default Project';
const sites = [
  { dir: 'demo-a-maple-crumb', base: '/maple-crumb/' },
  { dir: 'demo-b-willow-lane', base: '/willow-lane/' },
  { dir: 'portfolio-naman', base: '/naman/' },
];
const names = sites.map((s) => s.base.slice(1, -1));

const walk = (d) =>
  readdirSync(d).flatMap((f) => {
    const p = join(d, f);
    if (statSync(p).isDirectory()) return walk(p);
    return p.endsWith('.astro') ? [p] : [];
  });

let changed = 0;
for (const { dir, base } of sites) {
  for (const file of walk(join(root, dir, 'src'))) {
    let s = readFileSync(file, 'utf8');
    const before = s;

    // 1. cross-site relative -> absolute (do this first so rule 2 can't prefix them)
    s = s.replace(
      new RegExp(`(href|src)="\\.\\./(${names.join('|')})/`, 'g'),
      '$1="/$2/'
    );

    // 2. internal absolute paths -> base-prefixed (skip cross-site + already-prefixed)
    const skip = names.join('|');
    s = s.replace(new RegExp(`href="/(?!${skip}/)`, 'g'), `href="${base}`);
    s = s.replace(new RegExp(`src="/(?!${skip}/)`, 'g'), `src="${base}`);

    if (s !== before) {
      writeFileSync(file, s);
      changed++;
      console.log('updated', file.replace(root + '/', ''));
    }
  }
}
console.log(`done: ${changed} files changed`);
