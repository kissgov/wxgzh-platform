// E2E rebrand verification — grep-based, not HTTP-based
// ============================================================================
import * as fs from 'fs';
import * as path from 'path';

const REPO_ROOT = path.resolve(__dirname, '../../../../');
const SCAN_TARGETS = [
  'apps/web/index.html',
  'apps/web/src/pages/LoginPage.tsx',
  'apps/web/src/components/layout/MainLayout.tsx',
  'apps/web/public/landing.html',
  'apps/server/src/main.ts',
  'package.json',
];

describe('Rebrand: no WXGZH text in user-visible layer (Sprint 0)', () => {
  for (const rel of SCAN_TARGETS) {
    it(`${rel} should not contain 'WXGZH'`, () => {
      const content = fs.readFileSync(path.join(REPO_ROOT, rel), 'utf8');
      expect(content).not.toMatch(/WXGZH/);
    });
  }
  it('landing.html should reference 乐途云 brand', () => {
    const content = fs.readFileSync(path.join(REPO_ROOT, 'apps/web/public/landing.html'), 'utf8');
    expect(content).toMatch(/乐途云/);
  });
  it('index.html title should be 乐途云 — 微信公众号运营平台', () => {
    const content = fs.readFileSync(path.join(REPO_ROOT, 'apps/web/index.html'), 'utf8');
    expect(content).toMatch(/<title>乐途云 — 微信公众号运营平台<\/title>/);
  });
});