import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const baseUrl = process.env.QY_WEB_URL || 'file://' + path.join(root, 'assets/www/index.html');

const providers = ['xhx', 'workbuddy', 'trae-cn', 'zhipu', 'minimax', 'teleagent', 'qoder'];
const accounts = providers.map((provider, i) => ({
  alias: provider + ' 测试账号', key: provider + ':uid' + i, provider,
  uid: 'uid' + i, name: provider, source: '测试', status: 'ready',
  balance: 1000 + i * 100, doneToday: i % 2 === 0,
  paused: false, manualBad: false, loginExpired: false,
}));
const statsAccounts = accounts.map(a => ({
  key: a.key, alias: a.alias, providerId: a.provider, balance: a.balance,
  expiry24h: 0, expiry3d: 0, expiry7d: 0, daily: [], error: '',
}));

const browser = await chromium.launch({ headless: true, args: ['--no-sandbox'] });
const page = await browser.newPage({ viewport: { width: 390, height: 844 }, locale: 'zh-CN' });
const errors = [];
page.on('pageerror', e => errors.push(String(e)));

await page.addInitScript(({ accounts, statsAccounts }) => {
  const data = {
    today: '2026-12-22', auto: true, busy: false, login: false,
    accounts, history: [], summary: {}, logs: [],
  };
  const stats = {
    accounts: statsAccounts, expiryItems: [], cached: false,
    totals: { expiry24h: 0, expiry3d: 0, expiry7d: 0 },
  };
  window.Native = {
    api(method) {
      if (method === 'data') return JSON.stringify(data);
      if (method === 'stats') return JSON.stringify(stats);
      return JSON.stringify({ ok: true });
    },
  };
}, { accounts, statsAccounts });

async function openManager() {
  await page.locator('[data-act="modulePrefs"]').first().click();
  await page.locator('#sheetMask.show').waitFor();
}
async function closeManager() {
  await page.locator('[data-act="sheetClose"]').click();
}
async function visibleCards() {
  return page.locator('#pgHome [data-act="prov"]').evaluateAll(nodes =>
    nodes.map(n => n.getAttribute('data-id')));
}

await page.goto(baseUrl);
await page.waitForTimeout(350);
assert.deepEqual((await visibleCards()).sort(), [...providers].sort());
assert.equal(await page.locator('text=百度搭子').count(), 0);
assert.equal(await page.locator('#pgHome [data-act="rules"]').count(), 1);

await openManager();
assert.equal(await page.locator('[data-act="moduleToggle"]').count(), 7);
assert.equal(await page.locator('[data-act="moduleOff"]').count(), 7);
assert.equal(await page.locator('[data-act="diagToggle"]').count(), 1);
assert.equal(await page.locator('.mod-pref-row').count(), 10);
await page.waitForTimeout(350);
await page.screenshot({ path: path.join(root, 'out/ui-modules.png') });
await page.locator('[data-act="moduleToggle"][data-id="teleagent"]').click();
await page.locator('[data-act="moduleToggle"][data-id="xhx"]').click();
await closeManager();
assert.equal((await visibleCards()).length, 5);
const saved = await page.evaluate(() => JSON.parse(localStorage.getItem('qianyu_module_visibility_v1')));
assert.equal(saved.teleagent, false);
assert.equal(saved.xhx, false);

await page.reload();
await page.waitForTimeout(250);
assert.equal((await visibleCards()).length, 5);

await openManager();
await page.locator('[data-act="moduleShowAll"]').click();
await closeManager();
assert.equal((await visibleCards()).length, 7);

await openManager();
for (const id of providers) await page.locator(`[data-act="moduleToggle"][data-id="${id}"]`).click();
await closeManager();
assert.equal((await visibleCards()).length, 0);
assert.match(await page.locator('#pgHome').innerText(), /首页模块已全部隐藏/);
assert.equal(await page.locator('#pgHome [data-act="rules"]').count(), 1);
await openManager();
await page.locator('[data-act="moduleShowAll"]').click();
await closeManager();

await page.waitForTimeout(350);
await page.screenshot({ path: path.join(root, 'out/ui-home.png') });
await page.locator('#pgHome [data-act="rules"]').click();
await page.waitForTimeout(150);
assert.match(await page.locator('#detail').innerText(), /预留开发入口/);
await page.locator('#detail [data-act="back"]').click();

await page.locator('[data-act="prov"][data-id="xhx"]').click();
await page.locator('[data-act="acct"]').click();
const items = Array.from({ length: 36 }, (_, i) => ({
  kind: 'package', name: '签到赠送', points: 400, remaining: 400, used: 0,
  grant: `2026-12-${String((i % 20) + 1).padStart(2, '0')} 00:00`,
  expire: `2027-01-${String((i % 20) + 1).padStart(2, '0')} 00:00`, source: '每日签到',
}));
await page.evaluate(items => window.XHXUI.onBills(JSON.stringify({
  key: 'xhx:uid0', balance: 1000, items,
})), items);
await page.waitForTimeout(200);
assert.equal(await page.locator('#packsBox').count(), 0);
assert.ok(await page.locator('#billsBox .line').count() > 30);
const overflow = await page.evaluate(() => document.documentElement.scrollWidth - document.documentElement.clientWidth);
assert.ok(overflow <= 1, 'horizontal overflow: ' + overflow);
await page.locator('#detail').evaluate(el => { el.scrollTop = 700; });
await page.waitForTimeout(350);
const accountRects = await page.evaluate(() => {
  const rect = s => {
    const r = document.querySelector(s).getBoundingClientRect();
    return { left: r.left, width: r.width, right: r.right };
  };
  const d = document.querySelector('#detail');
  return { detail: rect('#detail'), bills: rect('#billsBox'),
    scrollLeft: d.scrollLeft, scrollWidth: d.scrollWidth, clientWidth: d.clientWidth };
});
assert.ok(accountRects.detail.width >= 359, JSON.stringify(accountRects));
assert.ok(accountRects.bills.width >= 325, JSON.stringify(accountRects));
assert.ok(accountRects.scrollWidth <= accountRects.clientWidth + 1, JSON.stringify(accountRects));
assert.equal(accountRects.scrollLeft, 0, JSON.stringify(accountRects));
await page.screenshot({ path: path.join(root, 'out/ui-account.png') });

await page.setViewportSize({ width: 360, height: 780 });
await page.waitForTimeout(120);
const narrowOverflow = await page.evaluate(() => document.documentElement.scrollWidth - document.documentElement.clientWidth);
assert.ok(narrowOverflow <= 1, 'narrow horizontal overflow: ' + narrowOverflow);

await page.evaluate(() => { window.XHXUI.onBack(); window.XHXUI.onBack(); });
await page.locator('[data-tab="stats"]').click();
await page.evaluate(accounts => window.XHXUI.onStats(JSON.stringify({
  accounts, expiryItems: [], cached: false,
  totals: { expiry24h: 0, expiry3d: 0, expiry7d: 0 },
})), statsAccounts);
await page.waitForTimeout(200);
assert.match(await page.locator('#pgStats').innerText(), /账号用量/);
assert.match(await page.locator('#pgStats').innerText(), /TeleAgent/);
const statsOverflow = await page.evaluate(() => document.documentElement.scrollWidth - document.documentElement.clientWidth);
assert.ok(statsOverflow <= 1, 'stats horizontal overflow: ' + statsOverflow);

await page.locator('[data-tab="logs"]').click();
await page.waitForTimeout(120);
assert.match(await page.locator('#pgLogs').innerText(), /日志保留/);
assert.equal(await page.locator('[data-act="exportLogs"]').count(), 1);
assert.deepEqual(errors, []);

console.log('UI smoke passed: visibility, persistence, empty state, module guide, long bills, stats, logs, narrow layout');
await browser.close();
