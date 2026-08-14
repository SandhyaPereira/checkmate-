import { defineConfig } from '@playwright/test';
export default defineConfig({
  testDir: './tests',
  reporter: [['html', { open: 'never' }], ['list']],
  use: { screenshot: 'only-on-failure', trace: 'on-first-retry' }
});
