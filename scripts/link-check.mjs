// Link integrity: verifies every internal href/src in built HTML resolves to a
// file on disk (relative to its site root under preview/). Run: node scripts/link-check.mjs
import { readFileSync, readdirSync, statSync, existsSync } from 'node:fs';
import { join } from 'node:path';

const root = 'C:/Users/Acer/Documents/Default Project/preview';
const sites = ['maple-crumb', 'willow-lane', 'naman'];

function walk(d) {
  return readdirSync(d).flatMap((f) => {
    const p = join(d, f);
    return statSync(p).isDirectory() ? walk(p) : p.endsWith('.html') ? [p] : [];
  });
}

let broken = 0;
let checked = 0;
const problems = [];

for (const site of sites) {
  const siteDir = join(root, site);
  for (const file of walk(siteDir)) {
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

console.log(`checked ${checked} internal refs across ${sites.length} sites`);
if (problems.length) {
  console.log(`BROKEN (${broken}):`);
  problems.forEach((p) => console.log('  ' + p));
} else {
  console.log('ALL RESOLVE');
}
process.exit(broken ? 1 : 0);
