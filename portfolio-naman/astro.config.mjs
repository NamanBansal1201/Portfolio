import { defineConfig } from 'astro/config';

export default defineConfig({
  outDir: '../preview', // portfolio serves the domain root; demos build into subfolders after it
  build: { format: 'directory' },
  compressHTML: true,
  scopedStyleStrategy: 'where',
});
