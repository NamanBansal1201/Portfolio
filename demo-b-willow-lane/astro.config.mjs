import { defineConfig } from 'astro/config';

export default defineConfig({
  base: '/willow-lane/',
  outDir: '../preview/willow-lane',
  build: { format: 'directory' },
  compressHTML: true,
  scopedStyleStrategy: 'where',
});
