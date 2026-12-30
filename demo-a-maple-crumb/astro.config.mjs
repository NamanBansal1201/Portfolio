import { defineConfig } from 'astro/config';

export default defineConfig({
  base: '/maple-crumb/',
  outDir: '../preview/maple-crumb',
  build: { format: 'directory' },
  compressHTML: true,
  scopedStyleStrategy: 'where',
});
