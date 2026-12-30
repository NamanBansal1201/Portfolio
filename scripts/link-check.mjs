// Link integrity: verifies every internal href/src in built HTML resolves to a
// file on disk (relative to its site root under preview/). Run: node scripts/link-check.mjs
import { readFileSync, readdirSync, statSync, existsSync } from 'node:fs';
import { join } from 'node:path';

const root = 'C:/Users/Acer/Documents/Default Project/preview';
// portfolio now lives at the preview root; demos stay in subfolders
const sites = [
  { name: 'portfolio(root)', dir: root, skip: ['maple-crumb', 'willow-lane'] },
  { name: 'maple-crumb', dir: join(root, 'maple-crumb') },
  { name: 'willow-lane', dir: join(root, 'willow-lane') },
];

function walk(d, skip = []) {
  return readdirSync(d).flatMap((f) => {
    const p = join(d, f);
    if (statSync(p).isDirectory()) return skip.includes(f) ? [] : walk(p);
    return p.endsWith('.html') ? [p] : [];
  });
}

let broken = 0;
let checked = 0;
const problems = [];

for (const site of sites) {
  const siteDir = site.dir;
  for (const file of walk(site.dir, site.skip || [])) {
    const html = readFileSync(file, 'utf8');
    const refs = [...html.matchAll(/(?:href|src)="([^"]+)"/g)].map((m) => m[1]);
    for (const ref of refs) {
      if (/^(https?:|mailto:|tel:|#|data:)/.test(ref)) continue;
      checked++;
      // strip hash/query; absolute paths resolve against the preview root
      let path = ref.split('#')[0].split('?')[0];
      const base = path.startsWith('/') ? root : siteDir;
      if (path.startsWith('/')) path = path.slice(1);
      if (path === '') path = 'index.html';
      let target;
      if (path.endsWith('/')) target = join(base, path, 'index.html');
      else if (path.endsWith('.html')) target = join(base, path);
      else if (existsSync(join(base, path)) && statSync(join(base, path)).isDirectory())
        target = join(base, path, 'index.html');
      else target = join(base, path);
      if (!existsSync(target)) {
        broken++;
        problems.push(`${file.replace(root + '/', '')} -> ${ref}`);
      }
    }
  }
}

console.log(`checked ${checked} internal refs across ${sites.length} site roots`);
if (problems.length) {
  console.log(`BROKEN (${broken}):`);
  problems.forEach((p) => console.log('  ' + p));
} else {
  console.log('ALL RESOLVE');
}
process.exit(broken ? 1 : 0);
