// Static preview server for /preview — serves the three built sites with
// directory-index resolution so cross-site links (../willow-lane/) work.
import { createServer } from 'node:http';
import { readFile, stat } from 'node:fs/promises';
import { join, extname, normalize } from 'node:path';

const ROOT = decodeURIComponent(new URL('../preview/', import.meta.url).pathname).replace(
  /^\/([A-Za-z]:)/,
  '$1'
);
const PORT = process.env.PORT || 4320;

const TYPES = {
  '.html': 'text/html; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.mjs': 'text/javascript; charset=utf-8',
  '.json': 'application/json',
  '.svg': 'image/svg+xml',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.webp': 'image/webp',
  '.ico': 'image/x-icon',
  '.woff2': 'font/woff2',
  '.xml': 'application/xml',
  '.txt': 'text/plain; charset=utf-8',
};

createServer(async (req, res) => {
  try {
    let pathname = decodeURIComponent(new URL(req.url, 'http://x').pathname);
    // QA harnesses live outside preview/ so they never ship in the deploy output
    const QA = join(ROOT, '..', 'qa');
    let file;
    if (pathname === '/qa.html' || pathname === '/rm-test.html' || pathname.startsWith('/qa/')) {
      const rel = pathname.startsWith('/qa/') ? pathname.slice(4) : pathname.slice(1);
      file = normalize(join(QA, rel));
      if (!file.startsWith(normalize(QA))) throw new Error('forbidden');
    } else {
      file = normalize(join(ROOT, pathname));
      if (!file.startsWith(normalize(ROOT))) throw new Error('forbidden');
    }
    let info = await stat(file).catch(() => null);
    if (info?.isDirectory()) file = join(file, 'index.html');
    info = await stat(file).catch(() => null);
    if (!info) {
      // serve the owning site's 404.html (e.g. /maple-crumb/nope/ -> /maple-crumb/404.html),
      // falling back to the portfolio's styled 404 at the root
      const seg = pathname.split('/').filter(Boolean)[0];
      const nf = seg ? join(ROOT, seg, '404.html') : join(ROOT, '404.html');
      let body = await readFile(nf).catch(() => null);
      if (!body && seg) body = await readFile(join(ROOT, '404.html')).catch(() => null);
      if (body) {
        res.writeHead(404, { 'content-type': TYPES['.html'] });
        return res.end(body);
      }
      res.writeHead(404, { 'content-type': 'text/plain' });
      return res.end('404');
    }
    const body = await readFile(file);
    res.writeHead(200, { 'content-type': TYPES[extname(file)] || 'application/octet-stream' });
    res.end(body);
  } catch (e) {
    res.writeHead(500);
    res.end('error');
  }
}).listen(PORT, () =>
  console.log(`preview: http://localhost:${PORT}/  (portfolio)  |  /maple-crumb/  |  /willow-lane/  |  /qa.html`)
);
