import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const url = 'file://' + path.join(root, 'assets/www/index.html');

const accounts = [{
  alias: '太高路远0', key: 'dumate:0ffb17d0', provider: 'dumate', uid: '0ffb17d0',
  name: '太高路远0', source: '网页登录', status: 'ready', balance: 16620,
  doneToday: true, paused: false, manualBad: false,
}];
const stats = [{
  key: 'dumate:0ffb17d0', alias: '太高路远0', providerId: 'dumate', balance: 16620,
  expiry24h: 0, expiry3d: 0, expiry7d: 0, daily: [], error: '',
}];

const browser = await chromium.launch({ headless: true, args: ['--no-sandbox'] });
try {
  const page = await browser.newPage({ viewport: { width: 390, height: 844 }, locale: 'zh-CN' });
  const errors = [];
  page.on('pageerror', e => errors.push(String(e)));
  await page.addInitScript(({ accounts, stats }) => {
    window.Native = {
      api(method) {
        if (method === 'data') return JSON.stringify({ today: '2026-12-24', auto: true, busy: false, login: false, accounts, history: [], summary: {}, logs: [] });
        if (method === 'stats') return JSON.stringify({ accounts: stats, expiryItems: [], cached: false, totals: { expiry24h: 0, expiry3d: 0, expiry7d: 0 } });
        return JSON.stringify({ ok: true });
      },
    };
  }, { accounts, stats });

  await page.goto(url);
  await page.waitForTimeout(300);
  assert.equal(await page.locator('#pgHome [data-act="prov"][data-id="dumate"]').count(), 1);
  await page.locator('#pgHome [data-act="prov"][data-id="dumate"]').click();
  await page.waitForTimeout(250);
  const text = await page.locator('#detail').innerText();
  assert.match(text, /百度搭子/);
  assert.match(text, /16620/);
  assert.match(text, /今日已签/);
  assert.match(text, /太高路远0/);
  await page.screenshot({ path: path.join(root, 'out/ui-dumate-module.png') });
  assert.deepEqual(errors, []);
  console.log('Dumate UI passed: module card, hero balance, account row and icon');
} finally {
  await browser.close();
}
