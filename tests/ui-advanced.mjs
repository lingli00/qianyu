import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const url = process.env.QY_WEB_URL || 'file://' + path.join(root, 'assets/www/index.html');
const accounts = [
  { alias: '普通账号', key: 'xhx:u0', provider: 'xhx', uid: 'u0', balance: 1000, doneToday: false, paused: false, manualBad: false, status: 'ready' },
  { alias: '普通账号', key: 'workbuddy:u1', provider: 'workbuddy', uid: 'u1', balance: 2000, doneToday: false, paused: false, manualBad: false, status: 'ready' },
  { alias: '已完成账号', key: 'trae-cn:u2', provider: 'trae-cn', uid: 'u2', balance: 3000, doneToday: true, paused: false, manualBad: false, status: 'ready' },
  { alias: '智谱账号', key: 'zhipu:u3', provider: 'zhipu', uid: 'u3', balance: 4000, doneToday: false, paused: false, manualBad: false, status: 'ready' },
  { alias: '异常账号', key: 'minimax:u4', provider: 'minimax', uid: 'u4', balance: 5000, doneToday: false, paused: false, manualBad: true, status: 'invalid' },
  { alias: '天翼账号', key: 'teleagent:u5', provider: 'teleagent', uid: 'u5', balance: 6000, doneToday: false, paused: false, manualBad: false, status: 'ready' },
];

const browser = await chromium.launch({ headless: true, args: ['--no-sandbox'] });
try {
  const page = await browser.newPage({ viewport: { width: 390, height: 844 }, locale: 'zh-CN' });
  const errors = [];
  page.on('pageerror', e => errors.push(String(e)));
  await page.addInitScript(accounts => {
    const data = { today: '2026-12-22', auto: true, busy: false, login: false, accounts, history: [], summary: {}, logs: [] };
    window.__data = data;
    window.__calls = [];
    window.Native = {
      api(method, raw) {
        const args = JSON.parse(raw || '{}');
        window.__calls.push({ method, args });
        if (method === 'data') return JSON.stringify(data);
        if (method === 'stats') return JSON.stringify({ accounts: [], totals: {}, expiryItems: [] });
        return JSON.stringify({ ok: true });
      },
    };
  }, accounts);

  const callCount = method => page.evaluate(m => window.__calls.filter(c => c.method === m).length, method);
  const openAccount = async key => {
    const provider = key.split(':')[0];
    await page.locator('[data-tab="home"]').click();
    await page.evaluate(() => { while (document.body.classList.contains('detail-open')) window.XHXUI.onBack(); });
    await page.locator(`[data-act="prov"][data-id="${provider}"]`).click();
    await page.locator(`[data-act="acct"][data-key="${key}"]`).click();
  };
  const backRoot = async () => {
    await page.evaluate(() => { while (window.XHXUI.onBack() === 'handled' && document.body.classList.contains('detail-open')) {} });
  };

  await page.goto(url);
  await page.waitForTimeout(250);
  await page.locator('[data-act="prov"][data-id="xhx"]').click();
  assert.equal(await page.locator('#topAction').getAttribute('data-act'), 'checkinAll');
  assert.equal(await page.locator('#topAction').getAttribute('data-id'), 'xhx');
  await page.locator('#topAction').click();
  assert.deepEqual(await page.evaluate(() => window.__calls.at(-1)), { method: 'checkinAll', args: { provider: 'xhx' } });

  await openAccount('xhx:u0');
  assert.equal(await page.locator('#topAction').getAttribute('data-key'), 'xhx:u0');
  assert.equal(await page.locator('#topAction').getAttribute('data-act'), 'checkin');
  const billsAtEntry = await callCount('bills');
  assert.equal(billsAtEntry, 1);

  await page.evaluate(() => XHXUI.onBills(JSON.stringify({ key: 'xhx:u0', items: [{ name: '积分', points: 1, time: '2026-12-22' }] })));
  assert.match(await page.locator('#billsBox').innerText(), /\+1/);
  await page.evaluate(() => XHXUI.onBusy(true));
  assert.doesNotMatch(await page.locator('#billsBox').innerText(), /读取中/);
  assert.equal(await callCount('bills'), 1);

  await page.locator('#detail [data-act="back"]').click();
  await openAccount('workbuddy:u1');
  assert.equal(await callCount('bills'), 2);
  await page.evaluate(() => XHXUI.onBills(JSON.stringify({ key: 'xhx:u0', items: [{ name: '旧账号', points: 99 }] })));
  assert.match(await page.locator('#billsBox').innerText(), /读取中/);
  await page.evaluate(() => XHXUI.onBills(JSON.stringify({ key: 'workbuddy:u1', items: [{ name: '新账号', points: 2, time: '2026-12-22' }] })));
  assert.match(await page.locator('#billsBox').innerText(), /\+2/);
  await page.evaluate(() => XHXUI.onBills('{broken'));
  assert.match(await page.locator('#billsBox').innerText(), /流水读取失败/);
  await page.locator('[data-act="reBills"]').click();
  assert.equal(await callCount('bills'), 3);

  await page.evaluate(() => XHXUI.onBills(JSON.stringify({ key: 'workbuddy:u1', items: [{ name: '恢复', points: 2, time: '2026-12-22' }] })));
  await page.locator('#detail [data-act="markBad"]').click();
  assert.equal(await page.evaluate(() => window.__calls.at(-1).args.bad), true);
  await page.evaluate(() => { window.__data.accounts[1].manualBad = true; XHXUI.onState(); });
  await page.locator('#detail [data-act="markBad"]').click();
  assert.equal(await page.evaluate(() => window.__calls.at(-1).args.bad), false);

  await page.evaluate(() => {
    window.__data.history = [
      { date: '2026-12-22', name: '普通账号', key: 'xhx:u0', status: 'already' },
      { date: '2026-12-22', name: '普通账号', key: 'xhx:u0', status: 'success' },
      { date: '2026-12-22', name: '普通账号', key: 'xhx:u0', status: 'success' },
      { date: '2026-12-22', name: '普通账号', key: 'workbuddy:u1', status: 'success' },
      { date: '2026-12-21', name: '普通账号', key: 'xhx:u0', status: 'fail' },
    ];
    XHXUI.onState();
  });
  await openAccount('xhx:u0');
  const historyText = await page.locator('#detail').innerText();
  assert.equal((historyText.match(/成功/g) || []).length, 1);
  assert.equal((historyText.match(/2026-12-22/g) || []).length, 1);
  assert.match(historyText, /2026-12-21/);
  await page.locator('#detail [data-act="back"]').click();
  await openAccount('workbuddy:u1');
  assert.match(await page.locator('#detail').innerText(), /2026-12-22/);

  await backRoot();
  await page.evaluate(() => { window.__data.accounts.forEach(a => { a.paused = true; }); XHXUI.onState(); });
  assert.equal(await page.locator('#topAction').innerText(), '全部暂停');
  assert.equal(await page.locator('#topAction').getAttribute('aria-disabled'), 'true');
  await page.evaluate(() => { window.__data.accounts.forEach(a => { a.paused = false; }); XHXUI.onState(); });

  await page.locator('[data-act="modulePrefs"]').first().click();
  assert.equal(await page.locator('#sheetMask').getAttribute('aria-hidden'), 'false');
  await page.keyboard.press('Escape');
  assert.equal(await page.locator('#sheetMask').getAttribute('aria-hidden'), 'true');
  assert.equal(await page.evaluate(() => window.__calls.some(c => c.method === 'exitApp')), false);
  await page.locator('[data-act="modulePrefs"]').first().click();
  await page.evaluate(() => XHXUI.onBack());
  assert.equal(await page.locator('#sheetMask').getAttribute('aria-hidden'), 'true');
  assert.equal(await page.evaluate(() => window.__calls.some(c => c.method === 'exitApp')), false);

  await page.locator('[data-tab="stats"]').click();
  await page.waitForTimeout(450);
  const pillTransform = await page.locator('#pill').evaluate(el => el.style.transform);
  assert.match(pillTransform, /124\./);
  assert.match(await page.locator('#pager').evaluate(el => el.style.transform), /-390px/);
  await page.emulateMedia({ reducedMotion: 'reduce' });
  await page.locator('[data-tab="logs"]').click();
  await page.waitForTimeout(60);
  assert.match(await page.locator('#pager').evaluate(el => el.style.transform), /-780px/);
  await page.emulateMedia({ reducedMotion: 'no-preference' });

  await page.evaluate(() => {
    const a = window.__data.accounts[0];
    a.alias = '超长账号'.repeat(30);
    a.uid = 'U'.repeat(160);
    a.balance = 123456789012345678;
    a.source = '非常长的登录来源'.repeat(20);
    XHXUI.onState();
  });
  await openAccount('xhx:u0');
  await page.setViewportSize({ width: 320, height: 700 });
  await page.evaluate(() => XHXUI.onBills(JSON.stringify({
    key: 'xhx:u0', balance: 123456789012345678,
    items: [{ kind: 'package', name: '超长积分包'.repeat(30), points: 400, remaining: 400, used: 0, expire: '2027-01-01', grant: '2026-12-01', source: '每日签到' }],
  })));
  await page.waitForTimeout(200);
  const geometry = await page.evaluate(() => ({
    detail: document.querySelector('#detail').scrollWidth,
    client: document.querySelector('#detail').clientWidth,
    title: document.querySelector('#title').getBoundingClientRect().height,
    balance: document.querySelector('.balance-value').scrollWidth,
    balanceClient: document.querySelector('.balance-value').clientWidth,
  }));
  assert.ok(geometry.detail <= geometry.client, JSON.stringify(geometry));
  assert.ok(geometry.title <= 46, JSON.stringify(geometry));
  assert.ok(geometry.balance <= geometry.balanceClient, JSON.stringify(geometry));

  await openAccount('workbuddy:u1');
  await page.evaluate(() => XHXUI.onWbTasks('workbuddy:u1', JSON.stringify({ tasks: [{ title: '超长任务'.repeat(50), progress: { current: 1, target: 2 }, accept_status: 'running' }] })));
  const taskOverflow = await page.locator('#detail').evaluate(el => el.scrollWidth - el.clientWidth);
  assert.ok(taskOverflow <= 1, 'workbuddy task overflow: ' + taskOverflow);
  assert.deepEqual(errors, []);
  console.log('Advanced UI passed: provider actions, history identity, cache/race, paused, dialog, animation, long geometry');
} finally {
  await browser.close();
}
