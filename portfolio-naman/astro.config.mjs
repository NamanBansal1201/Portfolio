import { defineConfig } from 'astro/config';

export default defineConfig({
  base: '/naman/',
  outDir: '../preview/naman',
  build: { format: 'directory' },
  compressHTML: true,
  scopedStyleStrategy: 'where',
});
