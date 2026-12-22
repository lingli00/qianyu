/* 签屿 · 多平台签到助手 UI（ES5，纯本地）
   横向分页：三页并排，手指拖动时整条轨道跟手位移，左右页面同时可见（微信式悬停预览），
   底部液态玻璃指示块按拖动比例跟着走；松手按位移/速度吸附到最近一页。
   返回：系统返回键 → XHXUI.onBack()；子页逐级回退，根页才 exitApp。
   登录：整页登录界面（扫码添加 / 手机号验证码）。 */
(function () {
  var state = { today: '', auto: true, busy: false, login: false, accounts: [], history: [], summary: {}, logs: [], reloginOpen: false };
  var stats = null, statsLoading = false, bills = null, statsTimer = null;
  /* OAuth 链接登录状态：idle / starting / ready / ok / timeout / error */
  var oauth = { phase: 'idle', url: '', msg: '' };
  var tab = 0, view = { k: 'root' }, stack = [];
  var toastTimer = null, lastStatsAt = 0;

  var TABS = ['home', 'stats', 'logs'];
  /* 模块注册表：一个模块 = 自己的登录方式 + 自己的账号 + 自己的统计口径。
     新增平台只在这里加一项，并在原生 SignProviders 注册同名 provider，两边 id 必须一致。 */
  var MODULES = {
    xhx: {
      id: 'xhx', name: '商汤小浣熊', group: '商汤', color: '#25C08B', badge: '商', login: 'phone',
      caps: '手机号登录 · 页面内签到（无痕验证）· 积分/账单/临期读取'
    },
    workbuddy: {
      id: 'workbuddy', name: 'WorkBuddy', group: '腾讯', color: '#0EA5E9', badge: 'W', login: 'oauth',
      caps: '链接登录（OAuth）· 每日签到 · 积分/流水/临期读取'
    },
    'trae-cn': {
      id: 'trae-cn', name: 'Trae CN', group: '字节跳动', color: '#3B82F6', badge: 'T', login: 'web',
      caps: '网页登录（Cookie）· 每日签到 · 积分读取'
    },
    zhipu: { id: 'zhipu', name: '智谱清言', group: '智谱', color: '#3C5BFF', badge: 'Z', login: 'web', caps: '智谱网页登录（Cookie）· 每日签到 · 积分余额' },
    teleagent: { id: 'teleagent', name: 'TeleAgent', group: '天翼', color: '#0E7C86', badge: 'T', caps: '桌面端登录态 · 积分余额 · 每日签到', login: 'web' },
    minimax: {
      id: 'minimax', name: 'MiniMax Code', group: 'MiniMax', color: '#F43F5E', badge: 'M', login: 'device',
      caps: '设备码登录（OAuth）· 每日签到 · 签到记录'
    }
  };
  var MODULE_ORDER = ['xhx', 'workbuddy', 'trae-cn', 'zhipu', 'minimax', 'teleagent'];
  var PLANNED = [];

  /* ---------------- 补登录提示条文案（改这里即可换说法） ---------------- */
  var RELOGIN_TEXT = {
    /* 单条：{acct} = 账号别名，如「WorkBuddy · flymex」 */
    one: '{acct} 登录已失效 · 点此补登录',
    /* 多条：{n} = 失效账号数 */
    many: '{n} 个账号登录已失效 · 点此补登录',
    /* 展开列表里每一行的动作 */
    row: '去登录',
    /* 展开列表标题 */
    listTitle: '登录已失效的账号'
  };
  /* 模块图标（取自「签到中心」的 WorkBuddy 模块图标，统一放到 assets/www/icons） */
  var ICONS = {
    xhx: 'xiaohuanxiong', workbuddy: 'workbuddy', 'trae-cn': 'traesolo',
    zhipu: 'zhipu', teleagent: 'teleagent', minimax: 'minimax'
  };
  function modIcon(id, cls) {
    var m = MODULES[id] || {};
    if (ICONS[id]) return '<span class="modico img ' + (cls || '') + '"><img src="icons/' + id + '.png" alt="" draggable="false"></span>';
    return '<span class="modico ' + (cls || '') + '" style="background:' + (m.color || '#2f6bff') + '">' + esc(m.badge || '?') + '</span>';
  }

  var main, pager, detail, pill, tabsEl;
  var pageW = 0, tabW = 0;
  var dragging = false, axis = '', sx = 0, sy = 0, dx = 0, dragStartTab = 0;

  function $(s) { return document.querySelector(s); }
  function esc(s) {
    return String(s == null ? '' : s).replace(/&/g, '&amp;').replace(/</g, '&lt;')
      .replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/'/g, '&#39;');
  }
  function fmt2(n) { n = Number(n) || 0; return String(Math.round(n * 100) / 100); }
  function shortId(s) { s = String(s == null ? '' : s); return s.length > 22 ? s.slice(0, 8) + '\u2026' + s.slice(-4) : s; }

  /* 账号显示名：优先“用户名 + 手机号”；拿不到手机号时用用户名，仅重名账号补短 UID */
  function displayName(a) {
    var s = String(a && a.alias ? a.alias : (a && a.name ? a.name : '账号'));
    if (/1\d{2}\*{2,}\d{0,4}/.test(s)) return s;
    var phone = '';
    try {
      var c = String(a && a.cred ? a.cred : '');
      var pm = c.match(/masked_phone=([^;]+)/) || c.match(/"phone"\s*:\s*"([^"]+)"/);
      if (pm) phone = decodeURIComponent(pm[1]);
    } catch (e) { }
    if (phone) return s + ' · ' + phone;
    var uid = a && a.uid ? shortId(a.uid) : '', dup = false;
    try {
      var list = accounts();
      for (var i = 0; i < list.length; i++) if (list[i] !== a && list[i].alias === s) dup = true;
    } catch (e) { }
    if (dup && uid && /\d/.test(uid)) return s + ' · UID ' + uid;
    return s;
  }

  /* 日志：本地长期保留原始详细日志，界面只渲染清洗后的时间线 */
  var LOGBOOK_KEY = 'xhx_logbook_v1', LOGRET_KEY = 'xhx_logret_v1';
  var logStore = [], logLoaded = false;
  /* 日志条数上限：一轮 16 账号约 32 条，200 条足够回溯 6 轮左右 */
  var LOG_MAX = 200;
  function logRetention() {
    var n = 7;
    try { n = parseInt(localStorage.getItem(LOGRET_KEY) || '7', 10); } catch (e) { }
    return n === 30 ? 30 : 7;
  }
  function logSave() {
    try { localStorage.setItem(LOGBOOK_KEY, JSON.stringify(logStore)); } catch (e) { }
  }
  function logPrune() {
    var cut = Date.now() - logRetention() * 86400000;
    var out = [];
    for (var i = 0; i < logStore.length; i++) {
      if (logStore[i] && logStore[i].t >= cut) out.push(logStore[i]);
    }
    if (out.length > 5000) out = out.slice(out.length - 5000);
    logStore = out;
  }
  function logLoad() {
    if (logLoaded) return;
    logLoaded = true;
    try {
      var raw = JSON.parse(localStorage.getItem(LOGBOOK_KEY) || '[]');
      if (raw && raw.length) logStore = raw;
    } catch (e) { logStore = []; }
    logPrune();
  }
  function logAdd(m) {
    if (m == null) return;
    var s = String(m).trim();
    if (!s) return;
    logStore.push({ t: Date.now(), m: s });
    logPrune();
    logSave();
  }
  function logClear() {
    logStore = [];
    try { localStorage.removeItem(LOGBOOK_KEY); localStorage.setItem('xhx_logmig_v1', '1'); } catch (e) { }
  }
  function logMigrate(arr) {
    if (!arr || !arr.length) return;
    try { if (localStorage.getItem('xhx_logmig_v1') === '1') return; } catch (e) { }
    for (var i = arr.length - 1; i >= 0; i--) {
      var m = String(arr[i] || '').trim();
      if (m) logStore.push({ t: Date.now() - (i + 1) * 1000, m: m });
    }
    logPrune(); logSave();
    try { localStorage.setItem('xhx_logmig_v1', '1'); } catch (e) { }
  }
  function setLogRetention(days) {
    try { localStorage.setItem(LOGRET_KEY, String(days === 30 ? 30 : 7)); } catch (e) { }
    logPrune();
    logSave();
  }
  function moduleNameOf(alias) {
    var l = accounts();
    for (var i = 0; i < l.length; i++) {
      if (l[i].alias === alias && MODULES[l[i].provider || 'xhx']) return MODULES[l[i].provider || 'xhx'].name;
    }
    return '';
  }
  /* 原因压成短句：去掉「模块：」前缀，最多 60 字（C5：原因单独一行灰字，最多两行） */
  function shortReasonText(raw) {
    var m = String(raw || '').trim();
    if (!m) return '';
    var c = m.indexOf('：');
    if (c < 0) c = m.indexOf(':');
    if (c > 0 && c <= 8 && m.indexOf(' ') < 0) m = m.substring(c + 1).trim();
    m = m.replace(/[（(]\s*/g, ' ').replace(/[）)]/g, ' ').replace(/\s+/g, ' ').trim();
    if (m.length > 60) m = m.substring(0, 60) + '…';
    return m;
  }

  function cleanLogs() {
    var raw = logStore.slice().sort(function (a, b) { return a.t - b.t; });
    var out = [], cur = '', curMod = '', resolved = {}, run = 0;
    for (var i = 0; i < raw.length; i++) {
      var m = String(raw[i].m || '').trim();
      if (!m) continue;
      if (/^(console\b|\[站点\]|\[TaskNotificationService\]|启动自动签到|自动签到已开启)/.test(m)) continue;
      if (/^===\s*开始签到，共\s*\d+\s*个账号\s*===/.test(m)) { run++; continue; }
      if (/^=== 全部完成/.test(m)) { out.push({ t: raw[i].t, text: '本次签到完成', run: run, done: 1 }); continue; }
      /* A：登录结果 `[登录] 模块 · 账号 · 登录成功（键名）` 或 `[登录] 模块 · 账号 · 登录失败：原因` */
      var lg = m.match(/^\[登录\]\s*(.+?)\s*·\s*(.+?)\s*·\s*(登录成功|登录失败)(?:（(.+?)）|：(.*))?\s*$/);
      if (lg) {
        var lOk = '登录成功' === lg[3];
        out.push({
          t: raw[i].t, run: run, login: 1, bad: !lOk,
          text: lg[1] + ' · ' + lg[2] + ' · ' + lg[3],
          sub: lOk ? ('凭据 ' + (lg[4] || '无')) : shortReasonText(lg[5] || '')
        });
        continue;
      }
      /* 新结果行 `[结果] 别名 · ok|already|fail · 原因 · 1234ms` */
      var rs = m.match(/^\[结果\]\s*(.+?)\s*·\s*(ok|already|fail)\s*·\s*(.*?)\s*·\s*(\d+)ms\s*$/);
      if (rs) {
        var rAlias = rs[1], rMark = rs[2], rReason = shortReasonText(rs[3]), rMs = rs[4];
        var rBad = rMark === 'fail';
        var rKey = run + '|' + rAlias;
        /* B1：同一轮同一账号只保留一条结果行（旧的重复行一并挤掉） */
        out = out.filter(function (o) { return o.key2 !== rKey; });
        out.push({
          t: raw[i].t, run: run, key2: rKey, result: 1, bad: rBad,
          text: (moduleNameOf(rAlias) ? moduleNameOf(rAlias) + ' · ' : '') + rAlias + ' · '
            + (rBad ? '失败' : (rMark === 'already' ? '今日已签' : '成功')),
          sub: rBad ? rReason : '', ms: rMs + 'ms'
        });
        cur = ''; curMod = '';
        resolved[rAlias] = 1;
        continue;
      }
      var mk = m.match(/^---\s*\[\d+\/\d+\]\s*(.+?)\s*---/);
      if (mk) {
        cur = mk[1].trim(); curMod = moduleNameOf(cur);
        continue;   /* 开始签到不再单独占一行：结果行已经带模块+账号，避免一轮刷两遍 */
      }
      if (/^[\[{]/.test(m)) continue;
      var fail = /账号最终失败|签到失败|签到未成功|签到未生效|签到未确认|签到[^，。]*不可用|登录已失效|登录态已失效|请重新登录/.test(m);
      var ok = !fail && /签到成功|网页签到成功|今日已签到|今日已领取|网页端今日已签|^已签到|^已领取/.test(m);
      if (cur && (ok || fail)) {
        var lKey = run + '|' + cur;
        if (resolved[cur]) { cur = ''; curMod = ''; continue; }
        var used = '';
        for (var j = out.length - 1; j >= 0; j--) {
          if (out[j].srcKey === cur && out[j].start) { used = (raw[i].t - out[j].t) + 'ms'; break; }
        }
        var reason = fail ? shortReasonText(m) : '';
        out = out.filter(function (o) { return o.key2 !== lKey; });
        out.push({
          t: raw[i].t, run: run, key2: lKey, bad: fail,
          text: (curMod ? curMod + ' · ' : '') + cur + ' · ' + (fail ? '失败' : '成功'),
          sub: reason, ms: used
        });
        cur = ''; curMod = '';
      }
    }
    var res = [], seen = {};
    for (i = 0; i < out.length; i++) {
      var dt = new Date(out[i].t);
      var key = dt.getFullYear() + '-' + (dt.getMonth() + 1) + '-' + dt.getDate() + '|' + out[i].text + '|' + (out[i].run || 0);
      if (seen[key]) continue;
      seen[key] = 1;
      res.push(out[i]);
    }
    res.reverse();
    /* 上限 200 条（原来只有 35 条，一轮 16 个账号就产生 32 条，多跑一次就把关键失败挤掉了） */
    return res.slice(0, LOG_MAX);
  }

  function logCount() { return cleanLogs().length; }
  function logTime(t) {
    var d = new Date(t), p = function (n) { return n < 10 ? '0' + n : String(n); };
    /* 秒级：一轮签到十几条记录，只到分钟根本分不清先后 */
    return p(d.getMonth() + 1) + '-' + p(d.getDate()) + ' ' + p(d.getHours()) + ':' + p(d.getMinutes())
      + ':' + p(d.getSeconds());
  }

  function buzz(ms) { try { Native.api('haptic', JSON.stringify({ ms: ms || 8 })); } catch (e) { } }
  function toast(m) {
    var el = $('#toast');
    if (!el) return;
    el.innerHTML = esc(m);
    el.className = 'show';
    clearTimeout(toastTimer);
    toastTimer = setTimeout(function () { el.className = ''; }, m && String(m).length > 26 ? 4200 : 2400);
  }
  function api(method, args) {
    try {
      var raw = window.Native ? window.Native.api(method, JSON.stringify(args || {})) : '';
      if (!raw) return { error: '原生桥未连接' };
      return JSON.parse(raw);
    } catch (e) { return { error: '调用失败：' + (e && e.message ? e.message : e) }; }
  }

  /* ---------------- 数据辅助 ---------------- */
  function accounts() { return state.accounts || []; }
  function acct(key) {
    var l = accounts();
    for (var i = 0; i < l.length; i++) if (l[i].key === key) return l[i];
    return null;
  }
  function providerAccounts(pid) {
    var out = [], l = accounts();
    for (var i = 0; i < l.length; i++) if ((l[i].provider || 'xhx') === pid) out.push(l[i]);
    return out;
  }
  function totalPoints() {
    var t = 0, l = accounts();
    for (var i = 0; i < l.length; i++) if (l[i].balance > 0) t += l[i].balance;
    return t;
  }
  function doneCount() {
    var d = 0, l = accounts();
    for (var i = 0; i < l.length; i++) if (l[i].doneToday) d++;
    return d;
  }
  function badAccounts() {
    var out = [], l = accounts();
    for (var i = 0; i < l.length; i++) {
      if (l[i].manualBad || l[i].status === 'invalid' || l[i].status === 'fail') out.push(l[i]);
    }
    return out;
  }

  /* 登录失效账号（只算真正「登录态没了」的，不含手动标注异常） */
  function loginExpiredAccounts() {
    var out = [], l = accounts();
    for (var i = 0; i < l.length; i++) {
      if (!l[i].paused && (l[i].loginExpired || l[i].status === 'invalid')) out.push(l[i]);
    }
    return out;
  }
  function acctLabel(a) {
    var mod = MODULES[a.provider || 'xhx'];
    return (mod ? mod.name + ' · ' : '') + a.alias;
  }
  function reloginBanner(list) {
    var open = state.reloginOpen;
    var head = list.length === 1
      ? RELOGIN_TEXT.one.replace('{acct}', esc(acctLabel(list[0])))
      : RELOGIN_TEXT.many.replace('{n}', list.length);
    var h = '<div class="alert tap relogin" data-act="' + (list.length === 1 ? 'relogin' : 'reloginMore') + '"' +
      (list.length === 1 ? ' data-key="' + esc(list[0].key) + '"' : '') + '>' +
      '<span class="ico">!</span>' +
      '<div class="col grow"><b>' + head + '</b>' +
      (list.length > 1 && !open ? '<span class="mini dim">点开逐个补登录</span>' : '') +
      '</div><span class="go">' + (list.length > 1 && !open ? '展开 ›' : '') + '</span></div>';
    if (list.length > 1 && open) {
      h += '<div class="card reloginlist">';
      for (var i = 0; i < list.length; i++) {
        h += '<div class="row between" style="padding:8px 0' + (i ? ';border-top:1px dashed rgba(0,0,0,.06)' : '') + '">' +
          '<div class="col grow"><b style="font-size:13px">' + esc(acctLabel(list[i])) + '</b>' +
          (list[i].loginReason ? '<span class="mini dim">' + esc(list[i].loginReason) + '</span>' : '') + '</div>' +
          '<button class="btn btn-ghost" data-act="relogin" data-key="' + esc(list[i].key) + '">' +
          RELOGIN_TEXT.row + '</button></div>';
      }
      h += '</div>';
    }
    return h;
  }
  function statusChip(a) {
    if (a.paused) return '<span class="chip plain">已暂停</span>';
    if (a.manualBad) return '<span class="chip bad">异常标注</span>';
    if (a.status === 'invalid') return '<span class="chip bad">登录失效</span>';
    if (a.doneToday) return '<span class="chip good">今日已签</span>';
    return '<span class="chip plain">待签到</span>';
  }
  function points(v, unit) {
    if (v == null || v < 0) return '&mdash;';
    return String(v) + (unit ? '<small>分</small>' : '');
  }
  function daysOf(s) {
    if (!s) return null;
    var t = String(s).replace(/-/g, '/').replace('T', ' ').slice(0, 19);
    var d = new Date(t);
    if (isNaN(d.getTime())) return null;
    var ms = d.getTime() - Date.now();
    if (ms < 0) return -1;
    return Math.ceil(ms / 86400000);
  }
  function expiryChip(d) {
    if (d == null) return '';
    if (d < 0) return '<span class="chip bad">已过期</span>';
    if (d <= 1) return '<span class="chip bad">临期 24h内</span>';
    if (d <= 3) return '<span class="chip bad">临期 ' + d + '天</span>';
    if (d <= 7) return '<span class="chip warn">临期 ' + d + '天</span>';
    return '<span class="chip plain">临期 ' + d + '天</span>';
  }
  function expiryKey(it) {
    return String((it && (it.account || it.key)) || '');
  }
  function expiryByKey() {
    var out = {};
    if (!stats || !stats.expiryItems) return out;
    for (var i = 0; i < stats.expiryItems.length; i++) {
      var it = stats.expiryItems[i], d = daysOf(it.expireAt), k = expiryKey(it);
      if (d == null || d < 0 || !k) continue;
      if (!out[k]) out[k] = { d1: 0, d3: 0, d7: 0, n1: 0, n3: 0, n7: 0, min: null };
      var o = out[k];
      if (d <= 1) { o.d1 += it.quantity; o.n1++; }
      if (d <= 3) { o.d3 += it.quantity; o.n3++; }
      if (d <= 7) { o.d7 += it.quantity; o.n7++; }
      if (o.min == null || d < o.min) o.min = d;
    }
    return out;
  }
  function expiryOf(key) {
    // 优先用后端按账号算好的汇总（24h/3天/7天），避免逐条明细的键与账号键不一致导致显示 0
    if (stats && stats.accounts) {
      for (var i = 0; i < stats.accounts.length; i++) {
        var s = stats.accounts[i];
        if (s && s.key === key) {
          var min = null, n1 = 0, n3 = 0, n7 = 0;
          if (stats.expiryItems) {
            for (var j = 0; j < stats.expiryItems.length; j++) {
              var it = stats.expiryItems[j];
              if (!it || expiryKey(it) !== key) continue;
              var dd = daysOf(it.expireAt);
              if (dd != null && dd >= 0) {
                if (dd <= 1) n1++;
                if (dd <= 3) n3++;
                if (dd <= 7) n7++;
                if (min == null || dd < min) min = dd;
              }
            }
          }
          return { d1: Number(s.expiry24h) || 0, d3: Number(s.expiry3d) || 0,
            d7: Number(s.expiry7d) || 0, n1: n1, n3: n3, n7: n7, min: min };
        }
      }
    }
    var m = expiryByKey();
    return m[key] || { d1: 0, d3: 0, d7: 0, n1: 0, n3: 0, n7: 0, min: null };
  }

  function expiryChips(ex) {
    var out = '';
    if (ex.d1 || ex.n1) out += '<span class="chip bad">24h内 ' + (ex.n1 || 0) + ' 个 · 共 ' + ex.d1 + ' 分</span>';
    if (ex.d3 || ex.n3) out += '<span class="chip warn">3天内 ' + (ex.n3 || 0) + ' 个 · 共 ' + ex.d3 + ' 分</span>';
    if (ex.d7 || ex.n7) out += '<span class="chip accent">7天内 ' + (ex.n7 || 0) + ' 个 · 共 ' + ex.d7 + ' 分</span>';
    return out || '<span class="chip plain">无临期</span>';
  }
  /** 只有积分额（不给包数）：到期明细页账号行用，避免与「账号用量」重复显示包数 */
  function expiryChipsAmount(ex) {
    var out = '';
    if (ex.d1) out += '<span class="chip bad">24h内 ' + ex.d1 + '</span>';
    if (ex.d3) out += '<span class="chip warn">3天内 ' + ex.d3 + '</span>';
    if (ex.d7) out += '<span class="chip accent">7天内 ' + ex.d7 + '</span>';
    return out || '<span class="chip plain">无临期</span>';
  }
  /* ---------------- 顶栏 / Tab / 轨道 ---------------- */
  function setHead(title, sub, act) {
    var te = $('#title');
    te.innerHTML = esc(title);
    te.className = String(title).length > 16 ? 'long' : '';
    te.style.fontSize = '';
    $('#subtitle').innerHTML = sub || '';
    var b = $('#topAction');
    if (!act) { b.hidden = true; b.innerHTML = ''; return; }
    b.hidden = false;
    b.className = 'topact' + (act.ghost ? ' ghost' : '');
    b.innerHTML = esc(act.text);
    if (act.disabled) {
      /* 全签后按钮置灰不可点（不再重复「全部签到」这个动作） */
      b.className += ' dis';
      b.setAttribute('aria-disabled', 'true');
      b.removeAttribute('data-act');
    } else {
      b.setAttribute('aria-disabled', 'false');
      b.setAttribute('data-act', act.act || 'action');
    }
  }
  function measure() {
    pageW = main.clientWidth || 1;
    // #tabs 有左右各 6px 内边距、tab 之间没有 gap，所以每列宽 = (内容宽)/tab 数
    var inner = Math.max(1, (tabsEl.clientWidth || 1) - 12);
    tabW = inner / TABS.length;
    document.getElementById('pager').style.setProperty('--tabs', TABS.length);
    if (pill) pill.style.width = Math.max(24, tabW - 14) + 'px';
  }
  function paintTabs() {
    var list = document.querySelectorAll('#tabs .tab');
    for (var i = 0; i < list.length; i++) {
      list[i].setAttribute('aria-selected', i === tab ? 'true' : 'false');
    }
  }
  var pillTarget = 0, pillCur = 0, pillRaf = 0;
  function paintPill(px) {
    pillCur = px;
    if (pill) pill.style.transform = 'translateX(' + px + 'px)';
  }
  function pillLoop() {
    pillRaf = 0;
    var gap = pillTarget - pillCur;
    if (Math.abs(gap) < 0.5) { paintPill(pillTarget); return; }
    paintPill(pillCur + gap * 0.26);
    pillRaf = window.requestAnimationFrame(pillLoop);
  }
  function setPill(i, extraPx, animate) {
    if (!pill) return;
    pillTarget = i * tabW + 7 + (extraPx || 0);
    if (animate) {
      if (pillRaf) { window.cancelAnimationFrame(pillRaf); pillRaf = 0; }
      pill.style.transition = '';
      paintPill(pillTarget);
    } else {
      pill.style.transition = 'none';
      if (!pillRaf) pillRaf = window.requestAnimationFrame(pillLoop);
    }
  }
  var trackX = 0, trackRaf = 0;
  function applyTrack(px) {
    trackX = px;
    if (pager) pager.style.transform = 'translate3d(' + px + 'px,0,0)';
  }
  function stopTrackAnim() {
    if (trackRaf) { window.cancelAnimationFrame(trackRaf); trackRaf = 0; }
  }
  /* 松手后的缓动：easeOutQuart 380ms，手指抬起后整页继续滑到位，而不是瞬间跳 */
  function animateTrack(toX, dur) {
    stopTrackAnim();
    var fromX = trackX, t0 = 0;
    if (pager) pager.style.transition = 'none';
    function step(t) {
      if (!t0) t0 = t;
      var k = Math.min(1, (t - t0) / (dur || 380));
      var e = 1 - Math.pow(1 - k, 4);
      applyTrack(fromX + (toX - fromX) * e);
      if (k < 1) trackRaf = window.requestAnimationFrame(step);
      else { trackRaf = 0; applyTrack(toX); }
    }
    trackRaf = window.requestAnimationFrame(step);
  }
  function setTrack(px, animate) {
    if (animate) animateTrack(px, 380);
    else { stopTrackAnim(); if (pager) pager.style.transition = 'none'; applyTrack(px); }
  }
  function snapTo(i, animate) {
    tab = i;
    paintTabs();
    setTrack(-i * pageW, animate !== false);
    setPill(i, 0, animate !== false);
    if (animate !== false) buzz(6);
    main.classList.remove('dragging');
  }

  /* ---------------- 渲染 ---------------- */
  function render() {
    measure();
    paintTabs();
    renderHome($('#pgHome'), view.k === 'root' && tab === 0);
    renderStats($('#pgStats'), view.k === 'root' && tab === 1);
    renderLogs($('#pgLogs'), view.k === 'root' && tab === 2);
    document.body.classList.toggle('detail-open', view.k !== 'root');
    if (view.k === 'root') {
      detail.hidden = true;
      setHead(TABS[tab] === 'home' ? '签到' : (TABS[tab] === 'stats' ? '统计' : '日志'), headSub(), headAct());
      if (!dragging && !trackRaf) setTrack(-tab * pageW, false);
      setPill(tab, 0, false);
    } else {
      detail.hidden = false;
      renderDetail();
    }
  }
  function headSub() {
    if (TABS[tab] === 'home') return (state.today || '') + ' · ' + accounts().length + ' 个账号';
    if (TABS[tab] === 'stats') return (state.today || '') + ' · 全部模块';
    return logCount() + ' 条日志 · 保留 ' + logRetention() + ' 天';
  }
  function headAct() {
    if (view.k !== 'root') return null;
    if (tab === 0 && accounts().length && !state.busy) {
      var n = pendingCount();
      /* C4：有未签 → 「补签 N 个」；全签 → 「全部已签」置灰 */
      return n > 0 ? { text: '补签 ' + n + ' 个', act: 'checkinAll' } : { text: '全部已签', disabled: true, ghost: true };
    }
    if (tab === 1) return { text: statsLoading ? '读取中…' : '刷新', act: 'statsRefresh', ghost: true };
    return null;
  }

  /* 还没签、且没被暂停的账号数（「补签 N 个」用） */
  function pendingCount() {
    var n = 0, l = accounts();
    for (var i = 0; i < l.length; i++) if (!l[i].doneToday && !l[i].paused) n++;
    return n;
  }

  /* 今日真正「签到失败」的次数（来自签到历史，和「登录失效」是两回事） */
  function failToday() {
    var d = state.today, n = 0, hs = state.history || [];
    for (var i = 0; i < hs.length; i++) if (hs[i] && hs[i].date === d && hs[i].status === 'fail') n++;
    return n;
  }

  function moduleStats(id) {
    var list = providerAccounts(id), n = list.length, done = 0, bad = 0, pts = 0;
    for (var i = 0; i < n; i++) {
      if (list[i].doneToday) done++;
      if (list[i].manualBad || list[i].status === 'invalid' || list[i].status === 'fail') bad++;
      if (list[i].balance > 0) pts += list[i].balance;
    }
    return { n: n, done: done, bad: bad, pts: pts };
  }
  function usedModules() {
    var c = 0;
    for (var i = 0; i < MODULE_ORDER.length; i++) if (providerAccounts(MODULE_ORDER[i]).length) c++;
    return c;
  }
  function moduleChip(st) {
    if (!st.n) return '<span class="chip accent">添加账号 ›</span>';
    if (st.bad) return '<span class="chip bad"><span class="dot"></span>' + st.bad + ' 个待处理</span>';
    if (st.done >= st.n) return '<span class="chip good">今日已签</span>';
    return '<span class="chip accent">进入 ›</span>';
  }
  function moduleCard(id) {
    var m = MODULES[id], st = moduleStats(id);
    var pct = st.n ? Math.round(st.done / st.n * 100) : 0;
    return '<div class="card tap" data-act="prov" data-id="' + id + '">' +
      '<div class="row">' + modIcon(id) +
      '<div class="col grow"><b style="font-size:15px">' + esc(m.name) + '</b>' +
      '<span class="mini dim">' + esc(m.group) + ' · ' + (st.n ? st.n + ' 个账号' : '未添加账号') + '</span></div>' +
      '<span class="pt">' + (st.n ? points(st.pts) : '<span class="mini dim">&mdash;</span>') + '</span></div>' +
      /* C3：底部那条没有标注含义的蓝线换成明确的「签到进度 3/3（100%）」文字 */
      '<div class="row between" style="margin-top:8px"><span class="mini dim">签到进度 ' + st.done + ' / ' + st.n +
      (st.n ? ' · ' + pct + '%' : '') + '</span>' + moduleChip(st) + '</div></div>';
  }

  /* ---------------- 模块展示管理 ----------------
     只控制首页入口，不暂停账号、不删除数据，也不改变自动签到与统计口径。 */
  var MODULE_VIS_KEY = 'qianyu_module_visibility_v1';
  var moduleVisibility = null;
  function modulePrefs() {
    if (moduleVisibility) return moduleVisibility;
    moduleVisibility = {};
    try {
      var saved = JSON.parse(localStorage.getItem(MODULE_VIS_KEY) || '{}');
      for (var i = 0; i < MODULE_ORDER.length; i++) {
        var id = MODULE_ORDER[i];
        if (saved && saved[id] === false) moduleVisibility[id] = false;
      }
    } catch (e) { }
    return moduleVisibility;
  }
  function moduleVisible(id) { return modulePrefs()[id] !== false; }
  function saveModulePrefs() {
    try { localStorage.setItem(MODULE_VIS_KEY, JSON.stringify(modulePrefs())); } catch (e) { }
  }
  function setModuleVisible(id, visible) {
    if (!MODULES[id]) return;
    if (visible) delete modulePrefs()[id];
    else modulePrefs()[id] = false;
    saveModulePrefs();
  }
  function visibleModuleIds() {
    var out = [];
    for (var i = 0; i < MODULE_ORDER.length; i++) if (moduleVisible(MODULE_ORDER[i])) out.push(MODULE_ORDER[i]);
    return out;
  }
  function moduleManagerSheet() {
    var h = '<div class="grab"></div><div class="row between"><div class="col grow">' +
      '<b style="font-size:17px">模块展示</b>' +
      '<span class="mini dim">只隐藏首页入口，账号、自动签到和统计不受影响</span></div>' +
      '<button class="btn btn-ghost" data-act="sheetClose">完成</button></div>';
    h += '<div class="mod-prefs">';
    for (var i = 0; i < MODULE_ORDER.length; i++) {
      var id = MODULE_ORDER[i], m = MODULES[id], on = moduleVisible(id), n = providerAccounts(id).length;
      h += '<div class="mod-pref-row"><div class="row grow">' + modIcon(id, 'tiny') +
        '<div class="col grow"><b>' + esc(m.name) + '</b>' +
        '<span class="mini dim">' + esc(m.group) + ' · ' + (n ? n + ' 个账号' : '未添加账号') + '</span></div></div>' +
        '<button class="module-switch" data-act="moduleToggle" data-id="' + id + '" aria-pressed="' + (on ? 'true' : 'false') + '">' +
        '<span>' + (on ? '显示' : '隐藏') + '</span></button></div>';
    }
    h += '</div><div class="row" style="margin-top:12px;gap:8px">' +
      '<button class="btn btn-ghost grow" data-act="moduleShowAll">全部显示</button>' +
      '<button class="btn btn-ghost grow" data-act="rules">新模块开发入口</button></div>';
    showSheet(h);
  }

  function renderHome(box, active) {
    var accs = accounts(), bad = badAccounts();
    var h = '<div class="hero"><div class="k">总积分 · 全部模块</div>' +
      '<div class="v">' + totalPoints() + '<small>分</small></div>' +
      '<div class="split"><div class="small">今日已签<b>' + doneCount() + ' / ' + accs.length + '</b></div>' +
      '<div class="small">有账号模块<b>' + usedModules() + '</b></div></div></div>';

    if (stats && stats.totals && stats.totals.expiry7d > 0) {
      h += '<div class="alert tap" data-act="expiry"><span class="ico">!</span>' +
        '<div class="col grow"><b>' + stats.totals.expiry7d + ' 积分将在 7 天内到期</b>' +
        '<span class="mini dim">24h ' + stats.totals.expiry24h + ' · 3天 ' + stats.totals.expiry3d +
        ' · 7天 ' + stats.totals.expiry7d + '</span></div><span class="go">查看 ›</span></div>';
    }
    /* 补登录提示条：紧贴在橙色临期卡下方；没有失效账号就完全不渲染（不留空位） */
    var expiredAccs = loginExpiredAccounts();
    if (expiredAccs.length) h += reloginBanner(expiredAccs);
    /* C1/B2：登录失效已经由上面的红色提醒条承载，这里只留「手动标注异常」，
       不再出现第二条同色同义的橙色/红色警告 */
    var manualBad = [];
    for (var mi = 0; mi < bad.length; mi++) if (bad[mi].manualBad) manualBad.push(bad[mi]);
    if (manualBad.length) {
      h += '<div class="alert tap" data-act="bad" style="background:linear-gradient(135deg,rgba(255,180,180,.5),rgba(255,226,226,.72))">' +
        '<span class="ico" style="background:linear-gradient(135deg,#ff7a7a,#ef5a5a)">!</span>' +
        '<div class="col grow"><b>' + manualBad.length + ' 个账号手动标注异常</b>' +
        '<span class="mini dim">' + esc(manualBad[0].alias || '') + '</span></div>' +
        '<span class="go" style="color:#c53a3a">去处理 ›</span></div>';
    }

    var visibleMods = visibleModuleIds();
    h += '<div class="sec"><h2>签到模块</h2><button class="sec-act" data-act="modulePrefs">管理 · ' +
      visibleMods.length + '/' + MODULE_ORDER.length + '</button></div><div class="modlist">';
    for (var i = 0; i < visibleMods.length; i++) h += moduleCard(visibleMods[i]);
    if (!visibleMods.length) {
      h += '<div class="empty"><b>首页模块已全部隐藏</b>账号和自动签到仍在运行，点下方按钮重新选择。</div>' +
        '<button class="btn btn-ghost btn-block" data-act="modulePrefs">选择展示模块</button>';
    }
    for (i = 0; i < PLANNED.length; i++) {
      h += '<div class="card tap planned" data-act="rules" data-id="' + PLANNED[i].id + '">' +
        '<div class="row"><span class="modico plain">＋</span>' +
        '<div class="col grow"><b style="font-size:14px">' + esc(PLANNED[i].name) + '</b>' +
        '<span class="mini dim">' + esc(PLANNED[i].group) + ' · 待接入</span></div>' +
        '<span class="chip plain">接入规则</span></div></div>';
    }
    h += '<div class="card tap add-module" data-act="rules"><div class="row">' +
      '<span class="modico plain">＋</span><div class="col grow"><b style="font-size:14px">接入新模块</b>' +
      '<span class="mini dim">预留扩展入口 · 查看统一适配规范</span></div>' +
      '<span class="chip plain">开发入口</span></div></div>';
    h += '</div>';
    h += '<div class="card"><div class="row between"><div class="col grow">' +
      '<b style="font-size:13px">打开 App 自动签到</b>' +
      '<span class="mini dim">每天首次打开时自动跑一遍</span></div>' +
      '<button class="btn ' + (state.auto ? 'btn-primary' : 'btn-ghost') + '" data-act="auto">' +
      (state.auto ? '已开启' : '已关闭') + '</button></div></div>';
    h += '<div class="card"><div class="row between"><div class="col grow">' +
      '<b style="font-size:13px">账号备份（换手机用）</b>' +
      '<span class="mini dim">导出全部模块账号与登录态；文件含凭据，请勿外传</span></div></div>' +
      '<div class="row" style="margin-top:10px;gap:8px">' +
      '<button class="btn btn-primary" data-act="backupExport">导出账号</button>' +
      '<button class="btn btn-ghost" data-act="backupImport">一键导入账号</button></div></div>';
    h += '<div class="app-foot">签屿 1.1.10 · 多平台签到，数据保存在本机</div>';
    box.innerHTML = h;
    if (active) setHead('签到', headSub(), accounts().length && !state.busy ? headAct() : null);
  }

  function renderStats(box, active) {
    var t = stats && stats.totals ? stats.totals : { expiry24h: 0, expiry3d: 0, expiry7d: 0 };
    var s = state.summary || {};
    var earnToday = Number(s.todayEarn) || 0, spentToday = Number(s.spentToday) || 0;
    var h = '<div class="hero tap amber" data-act="expiry">' +
      '<div class="k">最近到期积分 · 累计口径（点开看账号）</div>' +
      '<div class="v">' + t.expiry7d + '<small>分</small></div>' +
      '<div class="split">' +
      '<div class="small">24 小时内<b>' + t.expiry24h + '</b></div>' +
      '<div class="small">3 天内<b>' + t.expiry3d + '</b></div>' +
      '<div class="small">7 天内<b>' + t.expiry7d + '</b></div></div></div>';
    if (statsLoading && stats && stats.accounts && stats.accounts.length) {
      h += '<div class="card"><div class="mini dim">已显示上次数据 · 后台正在刷新余额与到期…</div></div>';
    }
    if (stats && stats.cached) {
      h += '<div class="card"><div class="mini" style="color:#b56613">站点按 IP 限流（HTTP 403），显示 ' +
        esc(stats.cachedAt || '上次') + ' 的缓存；点右上角刷新可重试。</div></div>';
    }
    h += '<div class="sec"><h2>今日</h2><span class="mini dim">' + (state.today || '') + '</span></div>';
    h += '<div class="card"><div class="mini dim" style="margin-bottom:8px">共 ' + (s.accounts || accounts().length) + ' 个账号</div>' +
      /* C4：这里不再重复「15 / 16」比例（顶部大卡已有），只给「成功 N · 未签 N」；
         B2：操作失败统一叫「签到失败」，不再用「失效」跟「登录失效」混着说 */
      '<div class="row" style="gap:8px;flex-wrap:wrap;margin-bottom:10px">' +
      '<span class="chip good">成功 ' + (s.ok || 0) + '</span>' +
      (failToday() > 0 ? '<span class="chip bad">签到失败 ' + failToday() + '</span>' : '') +
      '<span class="chip plain">未签 ' + pendingCount() + '</span></div>' +
      '<div class="row between"><span class="small dim">今日获得</span><span class="n pos">' + (earnToday > 0 ? '+' : '') + earnToday + '</span></div>' +
      '<div class="row between" style="margin-top:6px"><span class="small dim">今日消耗</span><span class="n ' + (spentToday ? 'neg' : '') + '">' + (spentToday ? '-' + Math.abs(spentToday) : '0') + '</span></div></div>';

    h += '<div class="sec"><h2>账号用量</h2><span class="mini dim">24h内 / 3天内 / 7天内（累计）</span></div>';
    if (!stats || !stats.accounts || !stats.accounts.length) {
      h += '<div class="card"><div class="small dim">' + (statsLoading ? '正在逐账号读取账单…' : '暂无数据，点右上角刷新') + '</div></div>';
    } else {
      for (var i = 0; i < stats.accounts.length; i++) {
        var a = stats.accounts[i], ex = expiryOf(a.key);
        var local = acct(a.key) || {};
        var pid = a.providerId || local.provider || 'xhx';
        var mod = MODULES[pid] || { name: pid };
        var st = moduleStats(pid);
        var bal = (local.balance != null ? local.balance : a.balance);
        h += '<div class="card tap" data-act="acct" data-key="' + esc(a.key) + '">' +
          '<div class="row between"><b style="font-size:14px">' + esc(displayName(local.alias ? local : a)) + (mod.name ? ' <span class="mini dim">' + esc(mod.name) + '</span>' : '') + '</b>' +
          (a.error ? '<span class="chip bad">读取异常</span>' : '<span class="chip plain">管理 ›</span>') + '</div>' +
          '<div class="row between" style="margin-top:6px"><span class="small">' + statusChip(local) + '</span>' +
          '<span class="small"><b class="n">' + (bal != null && bal >= 0 ? points(bal) : '<span class="mini dim">—</span>') + '</b><span class="mini dim"> 账号总量</span></span></div>' +
          '<div class="row between" style="margin-top:2px"><span class="mini dim">' + esc(mod.name || pid) + ' · ' + st.n + ' 个账号</span>' +
          '<span class="mini dim">模块合计 ' + points(st.pts) + '</span></div>' +
          '<div class="row" style="gap:6px;margin-top:8px;flex-wrap:wrap">' +
          expiryChips(ex) + '</div>' +
          (a.error ? '<div class="mini" style="color:var(--bad);margin-top:6px">' + esc(a.error) + '</div>' : '') + '</div>';
      }
    }
    h += '<div class="card"><div class="mini dim">口径：临期按各模块自己的到期时间汇总（小浣熊按账单 expire_at，WorkBuddy 按积分包周期到期 CycleEndTime），24h 计入 3 天和 7 天。账号用量每档「N 个 · 共 X 分」= 该档到期积分包个数 / 这些包的剩余积分合计；读取失败多因站点限流，点刷新可重试。</div></div>';
    box.innerHTML = h;
    if (active) setHead('统计', headSub(), { text: statsLoading ? '读取中…' : '刷新', act: 'statsRefresh', ghost: true });
  }

  function statsHist() {
    var hs = state.history || [], out = [];
    for (var i = 0; i < hs.length; i++) {
      var h = hs[i];
      if (!h || !h.date) continue;
      if (h.status !== 'success' && h.status !== 'already') continue;
      out.push(h);
    }
    return out;
  }
  function statsHistAll() {
    var hs = state.history || [], out = [];
    for (var i = 0; i < hs.length; i++) {
      var h = hs[i];
      if (h && h.date) out.push(h);
    }
    return out;
  }
  function statsDayMap() {
    var hs = statsHist(), map = {};
    for (var i = 0; i < hs.length; i++) {
      var d = hs[i].date, k = hs[i].name || '';
      if (!map[d]) map[d] = {};
      map[d][k] = 1;
    }
    return map;
  }
  function statsStreak() {
    var map = statsDayMap(), d = new Date(), n = 0;
    for (var i = 0; i < 400; i++) {
      var iso = fmtDate(d);
      var cnt = 0, m = map[iso];
      if (m) for (var k in m) if (m.hasOwnProperty(k)) cnt++;
      if (cnt === 0) { if (i === 0) { d.setDate(d.getDate() - 1); continue; } break; }
      n++;
      d.setDate(d.getDate() - 1);
    }
    return n;
  }
  function fmtDate(d) {
    var m = d.getMonth() + 1, dd = d.getDate();
    return d.getFullYear() + '-' + (m < 10 ? '0' : '') + m + '-' + (dd < 10 ? '0' : '') + dd;
  }
  function showHeatDetail(box, iso) {
    var hist = state.history || [], rows = [], seen = {};
    for (var i = 0; i < hist.length; i++) {
      var r = hist[i];
      if (!r || r.date !== iso) continue;
      if (seen[r.name]) continue;
      seen[r.name] = 1;
      rows.push({ n: r.name, s: r.status });
    }
    var rank = { fail: 0, success: 1, already: 2 };
    rows.sort(function (a, b) { return (rank[a.s] != null ? rank[a.s] : 2) - (rank[b.s] != null ? rank[b.s] : 2); });
    var alist = accounts(), miss = [];
    for (var j = 0; j < alist.length; j++) if (alist[j].alias && !seen[alist[j].alias]) miss.push(alist[j].alias);
    var dt = new Date(iso + 'T00:00:00');
    var wk = '\u65e5\u4e00\u4e8c\u4e09\u56db\u4e94\u516d'.charAt(dt.getDay());
    var hh = '<div class="hd-card" id="hmDetail"><div class="row between"><b>' + iso + ' \u00b7 \u5468' + wk + '</b>' +
      '<span class="mini dim">\u70b9\u5176\u4ed6\u683c\u5b50\u5207\u6362</span></div>';
    if (!rows.length && !miss.length) hh += '<div class="small dim" style="margin-top:6px">\u8fd9\u5929\u6ca1\u6709\u7b7e\u5230\u8bb0\u5f55</div>';
    var maxRows = 6;
    for (var k = 0; k < rows.length && k < maxRows; k++) {
      var st = rows[k].s, ok = (st === 'success' || st === 'already');
      hh += '<div class="hd-row"><span>' + esc(rows[k].n) + '</span><b class="' + (ok ? 'hd-ok' : (st === 'fail' ? 'hd-no' : '')) + '">' +
        (ok ? '\u5df2\u7b7e\u5230' : (st === 'fail' ? '\u7b7e\u5230\u5931\u8d25' : '\u672a\u7b7e\u5230')) + '</b></div>';
    }
    if (rows.length > maxRows) {
      hh += '<div class="hd-row"><span class="mini dim">\u53e6\u6709 ' + (rows.length - maxRows) + ' \u4e2a\u8d26\u53f7\u5df2\u8bb0\u5f55</span><b class="mini dim">&mdash;</b></div>';
    }
    if (miss.length) {
      var missTxt = miss.slice(0, 3).join('\u3001') + (miss.length > 3 ? ' \u7b49 ' + miss.length + ' \u4e2a' : '');
      hh += '<div class="hd-row"><span class="mini dim">\u672a\u8bb0\u5f55\uff1a' + esc(missTxt) + '</span><b class="mini dim">&mdash;</b></div>';
    }
    hh += '</div>';
    var old = box.querySelector('#hmDetail');
    if (old && old.parentNode) old.parentNode.removeChild(old);
    var wrap = box.querySelector('.hm-wrap');
    if (wrap && wrap.parentNode) wrap.parentNode.insertAdjacentHTML('beforeend', hh);
  }

  function renderStats2(box, active) {
    var list = accounts(), n = list.length, total = 0, done = 0, bad = 0;
    for (var i = 0; i < n; i++) {
      var a = list[i];
      if (a.balance > 0) total += a.balance;
      if (a.doneToday) done++;
      if (a.manualBad || a.status === 'invalid' || a.status === 'fail') bad++;
    }
    var hs = statsHist();
    var all = statsHistAll();
    var okc = 0, succ = 0, failc = 0, earn30 = 0;
    var today = new Date();
    var start30 = new Date(today.getTime() - 29 * 86400000);
    for (var i2 = 0; i2 < all.length; i2++) {
      var h2 = all[i2];
      if (h2.status === 'success' || h2.status === 'already') {
        okc++;
        if (h2.status === 'success') {
          succ++;
          var b0 = Number(h2.before), a0 = Number(h2.after);
          if (a0 > b0 && b0 >= 0 && new Date(h2.date + 'T00:00:00') >= start30) earn30 += a0 - b0;
        }
      } else if (h2.status === 'fail') failc++;
    }
    var tot = okc + failc;
    var rate = tot > 0 ? Math.round(okc / tot * 100) : 0;
    var streak = statsStreak();

    var h = '<div class="nc-grid">' +
      '<div class="nc"><div class="v">' + streak + '</div><div class="k">连续天数</div></div>' +
      '<div class="nc"><div class="v">' + done + '/' + n + '</div><div class="k">今日已签</div></div>' +
      '<div class="nc"><div class="v">' + (rate) + '%</div><div class="k">成功率</div></div>' +
      '<div class="nc"><div class="v">' + points(total) + '</div><div class="k">总积分</div></div></div>';

    h += '<div class="sec"><h2>近 30 天积分</h2><span class="mini dim">按余额差计</span></div>' +
      '<div class="card" style="padding:14px"><div class="row between"><b style="font-size:22px">' + (earn30 > 0 ? '+' : '') + earn30 + '</b>' +
      '<span class="mini dim">完成 ' + okc + ' 次 · 失败 ' + failc + ' 次</span></div></div>';

    // 热力图：固定 26 个完整周（周一开始），未来日期不绘制颜色
    var map = statsDayMap();
    var end = new Date(); end.setHours(0, 0, 0, 0);
    var monday = new Date(end.getTime());
    monday.setDate(monday.getDate() - ((monday.getDay() + 6) % 7));
    var start = new Date(monday.getTime() - 25 * 7 * 86400000);
    var lv = function (c) { return c <= 0 ? 0 : (c >= 3 ? 4 : c + 1); };
    var hm = '<div class="hm-wrap"><div class="hm">', hmDays = 0;
    for (var c = 0; c < 26; c++) {
      hm += '<div class="hm-col">';
      for (var r = 0; r < 7; r++) {
        var dt = new Date(start.getTime() + (c * 7 + r) * 86400000);
        if (dt > end) { hm += '<i class="hm-cell future"></i>'; continue; }
        var iso = fmtDate(dt), cnt = 0, mm = map[iso];
        if (mm) for (var k2 in mm) if (mm.hasOwnProperty(k2)) cnt++;
        var isToday = fmtDate(end) === iso;
        if (cnt > 0) hmDays++;
        hm += '<i class="hm-cell lv' + lv(cnt) + (isToday ? ' today' : '') + (state.heatDay === iso ? ' sel' : '') + '" data-day="' + iso + '"></i>';
      }
      hm += '</div>';
    }
    hm += '</div></div>';
    h += '<div class="sec"><h2>签到热力图</h2><span class="mini dim">近 26 周 · ' + hmDays + ' 天有记录</span></div>' +
      '<div class="card" style="padding:12px">' + hm +
      '<div class="hm-legend">少<i style="background:rgba(23,32,64,.07)"></i>' +
      '<i style="background:#c9d8ff"></i><i style="background:#8fabff"></i>' +
      '<i style="background:#5b7cff"></i><i style="background:#2f4fd8"></i>多</div></div>';

    // 趋势：近 30 天按模块堆叠（分色）
    var alias2pid = {}, alist = accounts();
    for (var ai = 0; ai < alist.length; ai++) {
      var pa = alist[ai], pp = pa.provider || 'xhx';
      if (pa.alias) alias2pid[pa.alias] = pp;
      if (pa.name && !alias2pid[pa.name]) alias2pid[pa.name] = pp;
    }
    var mods = [];
    for (var mi = 0; mi < MODULE_ORDER.length; mi++) if (providerAccounts(MODULE_ORDER[mi]).length) mods.push(MODULE_ORDER[mi]);
    var COLS = ['#5b7cff','#2fbf71','#f5a623','#e05c8a','#8e6cff','#00b3c4','#ff7a45','#7a8a99','#c9a227','#4caf50','#607d8b'];
    var days30 = [], histAll = state.history || [];
    for (var ti = 29; ti >= 0; ti--) {
      var iso3 = fmtDate(new Date(end.getTime() - ti * 86400000));
      var per3 = {}, seen3 = {};
      for (var hi = 0; hi < histAll.length; hi++) {
        var hh = histAll[hi];
        if (!hh || hh.date !== iso3) continue;
        if (hh.status !== 'success' && hh.status !== 'already') continue;
        var pid2 = alias2pid[hh.name] || '';
        if (!pid2) continue;
        if (seen3[hh.name]) continue;
        seen3[hh.name] = 1;
        per3[pid2] = (per3[pid2] || 0) + 1;
      }
      days30.push(per3);
    }
    var maxDay = 1;
    for (var di = 0; di < days30.length; di++) {
      var ssum = 0;
      for (var mk in days30[di]) if (days30[di].hasOwnProperty(mk)) ssum += days30[di][mk];
      if (ssum > maxDay) maxDay = ssum;
    }
    var TW = 300, TH = 96, colW = (TW - 12) / 30, barW = 6, stk = '';
    for (var ci = 0; ci < 30; ci++) {
      var xx = 6 + ci * colW, yy = TH - 6;
      for (var mj = 0; mj < mods.length; mj++) {
        var vv = days30[ci][mods[mj]] || 0;
        if (!vv) continue;
        var hh2 = (vv / maxDay) * (TH - 16);
        yy -= hh2;
        stk += '<rect x="' + xx.toFixed(1) + '" y="' + yy.toFixed(1) + '" width="' + barW + '" height="' + hh2.toFixed(1) + '" fill="' + COLS[mj % COLS.length] + '" rx="1"/>';
      }
    }
    var lg2 = '';
    for (var li = 0; li < mods.length; li++) lg2 += '<span class="stk-i"><i style="background:' + COLS[li % COLS.length] + '"></i>' + esc(MODULES[mods[li]].name) + '</span>';
    h += '<div class="sec"><h2>近 30 天趋势</h2><span class="mini dim">按模块堆叠 · 每天签了几家</span></div>' +
      '<div class="card" style="padding:12px 12px 8px">' +
      '<svg viewBox="0 0 ' + TW + ' ' + TH + '" width="100%" height="96" preserveAspectRatio="none">' + stk + '</svg>' +
      '<div class="stk-legend">' + lg2 + '</div>' +
      '<div class="row between" style="margin-top:4px"><span class="mini dim">' + fmtDate(new Date(end.getTime() - 29 * 86400000)).slice(5) + '</span><span class="mini dim">今天</span></div></div>';

    // 勋章墙
    var wbDays = {}, trDays = {};
    for (var i5 = 0; i5 < hs.length; i5++) {
      var nm = (hs[i5].name || '').toLowerCase();
      var dd = hs[i5].date;
      if (nm.indexOf('workbuddy') >= 0 || nm.indexOf('比企谷') >= 0 || nm.indexOf('flyme') >= 0) wbDays[dd] = 1;
      if (nm.indexOf('trae') >= 0) trDays[dd] = 1;
    }
    var cntKeys = function (o) { var c = 0; for (var kk in o) if (o.hasOwnProperty(kk)) c++; return c; };
    var badges = [
      { e: '🌱', n: '初来乍到', on: streak >= 7 },
      { e: '🌳', n: '全勤一月', on: streak >= 30 },
      { e: '👑', n: '百日王者', on: streak >= 100 },
      { e: '🎯', n: '神枪手', on: succ >= 50 },
      { e: '🏆', n: '百战不殆', on: succ >= 200 },
      { e: '🛡️', n: '稳健选手', on: tot >= 20 && rate >= 95 },
      { e: '🧩', n: 'WB 老友', on: cntKeys(wbDays) >= 30 },
      { e: '🚀', n: 'Trae 飞行员', on: cntKeys(trDays) >= 30 },
    ];
    var got = 0, bw = '';
    for (var i6 = 0; i6 < badges.length; i6++) {
      if (badges[i6].on) got++;
      bw += '<div class="badge' + (badges[i6].on ? ' on' : '') + '"><div class="e">' + badges[i6].e + '</div><span class="n">' + badges[i6].n + '</span></div>';
    }
    h += '<div class="sec"><h2>勋章墙</h2><span class="mini dim">' + got + ' / ' + badges.length + ' 已点亮</span></div>' +
      '<div class="badge-wall">' + bw + '</div>';

    // 年度报表
    var yr = today.getFullYear(), yCnt = 0, yDays = {}, yBestM = '', yBestC = 0, mCnt = {};
    for (var i7 = 0; i7 < hs.length; i7++) {
      var hd = hs[i7].date || '';
      if (hd.indexOf(String(yr)) !== 0) continue;
      yCnt++;
      yDays[hd] = 1;
      var mo = hd.slice(5, 7);
      mCnt[mo] = (mCnt[mo] || 0) + 1;
      if (mCnt[mo] > yBestC) { yBestC = mCnt[mo]; yBestM = mo; }
    }
    h += '<div class="sec"><h2>年度报表</h2><span class="mini dim">' + yr + ' 年</span></div>' +
      '<div class="yr-grid">' +
      '<div class="yr-item"><div class="v">' + yCnt + '</div><div class="k">签到次数</div></div>' +
      '<div class="yr-item"><div class="v">' + cntKeys(yDays) + '</div><div class="k">打卡天数</div></div>' +
      '<div class="yr-item"><div class="v">' + points(total) + '</div><div class="k">当前总积分</div></div>' +
      '<div class="yr-item"><div class="v">' + (yBestM ? parseInt(yBestM, 10) + '月' : '—') + '</div><div class="k">最勤月份</div></div>' +
      '</div>';

    // 模块 → 账号清单（保留）
    for (var m = 0; m < MODULE_ORDER.length; m++) {
      var pid = MODULE_ORDER[m], arr = providerAccounts(pid);
      if (!arr.length) continue;
      var st = moduleStats(pid);
      h += '<div class="sec"><h2>' + modIcon(pid, 'tiny') + esc(MODULES[pid].name) + '</h2>' +
        '<span class="mini dim">' + st.n + ' 个账号 · ' + points(st.pts) + '</span></div>';
      for (var k = 0; k < arr.length; k++) {
        var b = arr[k];
        h += '<div class="card tap" data-act="acct" data-key="' + esc(b.key) + '">' +
          '<div class="row between"><b style="font-size:14px">' + esc(displayName(b)) + '</b>' +
          '<span class="n">' + (b.balance >= 0 ? points(b.balance) : '<span class="mini dim">&mdash;</span>') + '</span></div>' +
          '<div class="row" style="gap:6px;margin-top:8px;flex-wrap:wrap">' +
          (b.status === 'invalid' ? '<span class="chip bad">登录失效</span>' : (b.doneToday ? '<span class="chip good">今日已签</span>' : '<span class="chip plain">未签</span>')) +
          '<span class="chip plain">' + esc(MODULES[pid].group) + '</span></div></div>';
      }
    }
    box.innerHTML = h;
    var hw2 = box.querySelector('.hm-wrap');
    if (hw2) hw2.scrollLeft = 999999;
    if (box.getAttribute('data-heat') !== '1') {
      box.setAttribute('data-heat', '1');
      var lastPick = 0;
      var heatPick = function (e) {
        var t = e.target;
        if (!t || !t.closest) return;
        var cell = t.closest('.hm-cell[data-day]');
        if (!cell) return;
        var day = cell.getAttribute('data-day');
        if (!day) return;
        var now = new Date().getTime();
        if (now - lastPick < 400) return;
        lastPick = now;
        state.heatDay = day;
        var sel = box.querySelectorAll('.hm-cell.sel');
        for (var si = 0; si < sel.length; si++) sel[si].classList.remove('sel');
        cell.classList.add('sel');
        showHeatDetail(box, day);
      };
      box.addEventListener('click', heatPick);
    }
    showHeatDetail(box, state.heatDay || fmtDate(new Date()));
    if (active) setHead('分析', headSub(), { text: statsLoading ? '读取中…' : '刷新', act: 'statsRefresh', ghost: true });
  }

  function renderLogs(box, active) {
    var cl = cleanLogs();
    var ret = logRetention();
    var h = '<div class="row" style="gap:8px;margin:2px 0 12px">' +
      '<button class="btn btn-primary grow" data-act="exportLogs">导出日志</button>' +
      '<button class="btn btn-ghost grow" data-act="copyLogs">复制</button>' +
      '<button class="btn btn-danger grow" data-act="clearLogs">清除</button></div>';
    h += '<div class="card"><div class="row between"><div class="col grow">' +
      '<b style="font-size:13px">日志保留</b>' +
      '<span class="mini dim">每个账号都有结果行：成功 / 失败原因 / 本账号耗时；登录成功/失败也会记录</span></div></div>' +
      '<div class="btnrow" style="margin-top:10px">' +
      '<button class="btn ' + (ret === 7 ? 'btn-primary' : 'btn-ghost') + '" data-act="logRet" data-days="7">保留 7 天</button>' +
      '<button class="btn ' + (ret === 30 ? 'btn-primary' : 'btn-ghost') + '" data-act="logRet" data-days="30">保留 30 天</button></div>' +
      '<div class="mini dim" style="margin-top:8px">列表最多显示 200 条，到期自动滚动清除（后台最多留 5000 条）。</div></div>';
    h += '<div class="card">';
    if (!cl.length) h += '<div class="small dim">暂无日志。签到、登录的结果都会记在这里。</div>';
    else for (var i = 0; i < cl.length; i++) {
      var e = cl[i];
      var lv = e.bad ? 'error' : (e.done ? 'warn' : (e.login ? 'info' : 'info'));
      /* C5：一行「时间 + 账号 + 结果」，耗时右对齐；原因另起一行灰色小字（最多两行，超出省略） */
      h += '<div class="logline ' + lv + '">' +
        '<div class="lrow"><span class="tm">' + logTime(e.t) + '</span>' +
        '<span class="m">' + esc(e.text) + '</span>' +
        (e.ms ? '<span class="ms">' + esc(e.ms) + '</span>' : '') + '</div>' +
        (e.sub ? '<div class="rs">' + esc(e.sub) + '</div>' : '') + '</div>';
    }
    h += '</div>';
    if (state.lastExport) h += '<div class="card"><div class="mini dim">最近导出：' + esc(state.lastExport) + '</div></div>';
    box.innerHTML = h;
    if (active) setHead('日志', headSub(), null);
  }

  function renderDetail() {
    if (view.k === 'module') return dModule();
    if (view.k === 'account') return dAccount();
    if (view.k === 'expiry') return dExpiry();
    if (view.k === 'rules') return dRules();
    if (view.k === 'login') return dLogin();
    detail.innerHTML = '';
    detail.hidden = true;
    view = { k: 'root' }; stack = [];
    render();
  }

  function dModule() {
    var id = view.id;
    var list = providerAccounts(id);
    var m = MODULES[id] || { name: id, group: '', color: '#2f6bff', badge: '?', caps: '', login: 'phone' };
    var n = list.length, done = 0, pts = 0;
    for (var i = 0; i < n; i++) { if (list[i].doneToday) done++; if (list[i].balance > 0) pts += list[i].balance; }
    setHead(m.name, m.group + ' · ' + n + ' 个账号', n && !state.busy ? { text: '签到', act: 'checkinAll' } : null);
    var h = '<button class="back" data-act="back">‹ 全部模块</button>';
    h += '<div class="hero" style="background:linear-gradient(135deg,' + m.color + ',#3f6fe8)">' +
      '<div class="hero-top">' + modIcon(id, 'hero') +
      '<div class="col"><div class="k">' + esc(m.name) + '</div><div class="hero-group">' + esc(m.group) + '</div></div></div>' +
      '<div class="v">' + (n ? pts : 0) + '<small>分</small></div>' +
      '<div class="split"><div class="small">今日已签<b>' + done + ' / ' + n + '</b></div>' +
      '<div class="small">账号<b>' + n + '</b></div></div></div>';
    h += '<div class="card"><span class="mini dim">本模块能力</span><div class="small" style="margin-top:5px;color:var(--ink-2)">' +
      esc(m.caps) + '</div></div>';
    if (id === 'minimax' && moduleStats(id).bad) {
      h += '<div class="alert tap" data-act="loginPage" data-id="minimax" style="background:linear-gradient(135deg,rgba(255,196,120,.5),rgba(255,229,196,.72))">' +
        '<span class="ico">!</span><div class="col grow"><b>MiniMax 登录态已失效</b>' +
        '<span class="mini dim">点此重新生成设备码并登录；本版已修复续期凭据丢失</span></div>' +
        '<span class="go">重新登录 ›</span></div>';
    }
    h += '<div class="sec"><h2>账号</h2><span class="mini dim">只属于 ' + esc(m.name) + '</span></div>';
    if (!n) {
      h += '<div class="empty"><b>还没有 ' + esc(m.name) + ' 账号</b>' +
        (m.login === 'oauth'
          ? '生成一条登录链接，复制到任意浏览器（手机或电脑都行）登录，App 会自动回填账号'
          : (m.login === 'web'
            ? '打开官网登录页，登录成功后自动提取 Cookie 凭证并保存'
            : (m.login === 'device'
              ? '生成官方设备码，在浏览器确认后自动保存登录态'
              : (m.login === 'token' ? '粘贴客户端 token（drt- 开头可自动续期一年）即可保存' : '用手机号登录，登录态自动保存到本地')))) + '</div>' +
        '<button class="btn btn-primary btn-block" data-act="loginPage" data-id="' + id + '">' +
        (m.login === 'oauth' ? '链接添加账号' : (m.login === 'web' ? '网页登录添加'
          : (m.login === 'device' ? '设备码添加账号' : (m.login === 'token' ? '粘贴凭据添加' : '手机号添加账号')))) + '</button>';
    } else {
      for (i = 0; i < n; i++) {
        var a = list[i], ex = expiryOf(a.key);
        var needRelogin = id === 'minimax' && (a.status === 'invalid' || a.manualBad);
        h += '<div class="card"><div class="acct">' +
          '<span class="avatar" style="background:' + m.color + '">' + esc(String(a.alias || '?').substring(0, 1)) + '</span>' +
          '<div class="col grow"><b style="font-size:14px">' + esc(displayName(a)) + '</b>' +
          '<span class="mini dim mono">UID ' + esc(shortId(a.uid)) + '</span></div>' +
          '<span class="pt">' + points(a.balance) + '</span></div>' +
          '<div class="row between" style="margin-top:8px"><span class="mini dim">' + esc(a.source || '') + '</span>' +
          '<span class="row" style="gap:6px;flex:0 0 auto">' + expiryChip(ex.min) + statusChip(a) + '</span></div>' +
          '<div class="btnrow' + (id === 'workbuddy' ? ' grid3' : '') + '" style="margin-top:10px">' +
      (needRelogin
        ? '<button class="btn btn-primary" data-act="loginPage" data-id="minimax">重新登录</button>'
        : '<button class="btn btn-primary" data-act="checkin" data-key="' + esc(a.key) + '">签到</button>') +
          (id === 'workbuddy' ? '<button class="btn btn-ghost" data-act="wbTasks" data-key="' + esc(a.key) + '">任务中心</button>' : '') +
          (id === 'workbuddy' ? '<button class="btn btn-ghost" data-act="wbGrowth" data-key="' + esc(a.key) + '">一键领奖</button>' : '') +
          '<button class="btn btn-ghost" data-act="acct" data-key="' + esc(a.key) + '">详情</button>' +
          '<button class="btn btn-ghost" data-act="pause" data-key="' + esc(a.key) + '">' + (a.paused ? '恢复' : '暂停') + '</button>' +
          '<button class="btn btn-danger" data-act="del" data-key="' + esc(a.key) + '">删除</button></div>' +
          wbTaskHtml(a.key) + '</div>';
      }
      h += '<button class="btn btn-ghost btn-block" data-act="loginPage" data-id="' + id + '">再添加一个账号</button>';
    }
    detail.innerHTML = h;
  }

  function wbTaskHtml(key) {
    var arr = (state.wbTasks && state.wbTasks[key]) || [];
    if (!arr.length) return '';
    var h = '<div class="wb-tasks" style="margin-top:10px">';
    for (var i = 0; i < arr.length; i++) {
      var t = arr[i] || {};
      var title = t.title || t.task_name || t.name || t.desc || t.task_code || ('任务 ' + (i + 1));
      var p = t.progress || {};
      var cur = Number(p.current || 0), tgt = Number(p.target || 0);
      var ast = String(t.accept_status || '');
      var done = tgt > 0 && cur >= tgt;
      var st = ast === 'claimed' ? '已领取' : ((done || ast === 'completed') ? '可领奖' : '进行中');
      h += '<div class="hd-row"><span>' + esc(title) + '</span><b class="' + (done ? 'hd-ok' : '') + '">' +
        (tgt > 0 ? cur + '/' + tgt + ' · ' : '') + st + '</b></div>';
    }
    return h + '</div>';
  }

  function expiryItemsOf(key) {
    var out = [];
    if (!stats || !stats.expiryItems) return out;
    for (var i = 0; i < stats.expiryItems.length; i++) {
      var it = stats.expiryItems[i];
      if (!it || expiryKey(it) !== key) continue;
      var d = daysOf(it.expireAt);
      if (d == null || d < 0 || d > 7) continue;
      out.push({ it: it, d: d });
    }
    out.sort(function (a, b) {
      var am = new Date(String(a.it.expireAt || '').replace(/-/g, '/').replace('T', ' ')).getTime();
      var bm = new Date(String(b.it.expireAt || '').replace(/-/g, '/').replace('T', ' ')).getTime();
      return (isNaN(am) ? 9e15 : am) - (isNaN(bm) ? 9e15 : bm);
    });
    return out;
  }
  function expiryAccountHtml(key) {
    var items = expiryItemsOf(key);
    if (!items.length) {
      return '<div class="small dim">暂无 7 天内到期的积分包。' +
        (statsLoading ? '正在读取…' : '') + '</div>';
    }
    var h = '<div class="mini dim" style="margin-bottom:8px">按到期时间着色：' +
      '<span class="chip bad">24h内</span> <span class="chip warn">3天内</span> <span class="chip accent">7天内</span></div>', i;
    for (i = 0; i < items.length; i++) {
      var it = items[i].it, d = items[i].d;
      var bucket = d <= 1 ? '24h内' : (d <= 3 ? '3天内' : '7天内');
      var cls = d <= 1 ? 'bad' : (d <= 3 ? 'warn' : 'accent');
      var name = it.eventName || it.name || '积分包';
      var when = String(it.expireAt || '').replace('T', ' ').slice(0, 16);
      h += '<div class="expb ' + cls + '"><span class="grow"><b class="expb-t">' + esc(name) + '</b>' +
        '<span class="mini dim">到期 ' + esc(when) + ' · ' + bucket + '</span></span>' +
        '<span class="n expb-n">' + points(Number(it.quantity) || 0) + '</span></div>';
    }
    return h;
  }

  function dAccount() {
    var a = acct(view.key);
    if (!a) { view = { k: 'root' }; stack = []; return render(); }
    var m = MODULES[a.provider] || MODULES.xhx;
    var needRelogin = a.provider === 'minimax' && (a.status === 'invalid' || a.manualBad);
    setHead(displayName(a), m.name + ' · ' + shortId(a.uid), needRelogin
      ? { text: '重新登录', act: 'loginPage', id: 'minimax' }
      : { text: '立即签到', act: 'checkin', key: a.key });
    var ex = expiryOf(a.key);
    var h = '<button class="back" data-act="back">‹ ' + esc(m.name) + '</button>';
    if (needRelogin) {
      h += '<div class="card"><div class="row between"><b style="font-size:14px;color:#b56613">MiniMax 需要重新登录</b>' +
        '<span class="chip bad">登录失效</span></div><div class="mini dim" style="margin-top:6px;line-height:1.6">' +
        '设备码 access 约 12 小时有效，续期后服务端会轮换 refresh token。旧版没有把新 refresh 写回，导致旧 token 被作废；本版已修复，请重新登录一次。</div></div>';
    }
    h += '<div class="card"><div class="row between">' +
      '<div class="col"><span class="mini dim">当前积分</span>' +
      '<span style="font-size:34px;font-weight:800;letter-spacing:-1px">' + (a.balance >= 0 ? a.balance : '—') + '</span></div>' +
      '<div>' + statusChip(a) + '</div></div>' +
      '<div class="line"><span class="t dim">账号 ID</span><span class="n mono">' + esc(a.uid || '—') + '</span></div>' +
      '<div class="line"><span class="t dim">来源</span><span class="n">' + esc(a.source || '官网登录') + '</span></div>' +
      '<div class="line"><span class="t dim">今日状态</span><span class="n">' + (a.doneToday ? '已签到' : '未签到') + '</span></div>' +
      '<div class="line"><span class="t dim">24 小时内到期</span><span class="n">' + ex.n1 + ' 个 · ' + ex.d1 + ' 分</span></div>' +
      '<div class="row" style="margin-top:12px;gap:8px;flex-wrap:wrap">' +
      (needRelogin
        ? '<button class="btn btn-primary" data-act="loginPage" data-id="minimax">重新登录</button>'
        : '<button class="btn btn-primary" data-act="checkin" data-key="' + esc(a.key) + '">立即签到</button>') +
      '<button class="btn btn-ghost" data-act="pause" data-key="' + esc(a.key) + '">' + (a.paused ? '恢复账号' : '暂停账号') + '</button>' +
      '<button class="btn btn-ghost" data-act="markBad" data-key="' + esc(a.key) + '">' + (a.manualBad ? '取消异常' : '标注异常') + '</button>' +
      '<button class="btn btn-danger" data-act="del" data-key="' + esc(a.key) + '">删除</button></div></div>';
    h += '<div class="sec"><h2>临期积分包</h2><span class="mini dim">具体到每个积分包</span></div><div class="card">' +
      expiryAccountHtml(a.key) + '</div>';
    h += '<div class="sec"><h2>积分流水</h2><span class="mini dim">来自站点账单</span></div><div class="card" id="billsBox">' +
      '<div class="small dim">读取中…</div></div>';
    h += '<div class="sec"><h2>签到历史</h2><span class="mini dim" data-act="clearHistory" data-key="' + esc(a.key) + '">清空</span></div><div class="card">';
    var his = state.history || [], shown = 0;
    for (var i = 0; i < his.length && shown < 10; i++) {
      if (his[i].name !== a.alias) continue;
      shown++;
      h += '<div class="line"><span class="t">' + esc(his[i].date) + '</span><span class="n ' +
        (his[i].status === 'success' ? 'pos' : (his[i].status === 'already' ? '' : 'neg')) + '">' +
        (his[i].status === 'success' ? '成功' : (his[i].status === 'already' ? '已领' : '失败')) + '</span></div>';
    }
    if (!shown) h += '<div class="small dim">暂无历史记录</div>';
    h += '</div>';
    detail.innerHTML = h;
    api('bills', { key: a.key });
  }

  /* 积分包清单（名称 / 剩余 / 到期）+ 合计：少一个包能一眼看出来 */
  function renderPacks() {
    var box = document.getElementById('packsBox');
    var sub = document.getElementById('packsSub');
    if (!box || !bills) return;
    var packs = bills.packs;
    /* 有些模块（如 TeleAgent）只给逐包明细、不给 packs 字段：从 items 兜底推导，避免显示「不提供逐包额度」 */
    if (!packs && bills.items && bills.items.length && (bills.items[0].kind === 'package' || bills.items[0].remaining != null)) {
      packs = [];
      var psum = 0;
      for (var pi = 0; pi < bills.items.length; pi++) {
        var pit = bills.items[pi];
        if (!pit || (pit.kind !== 'package' && pit.remaining == null)) continue;
        var ptotal = Number(pit.points);
        if (!ptotal) ptotal = (Number(pit.remaining) || 0) + (Number(pit.used) || 0);
        packs.push({ name: pit.name || '积分包', points: ptotal, expire: pit.expire || '' });
        psum += ptotal;
      }
      bills.packs = packs;
      bills.packsTotal = psum;
    }
    if (!packs) { box.innerHTML = '<div class="small dim">该模块不提供逐包额度</div>'; if (sub) sub.textContent = ''; return; }
    if (!packs.length) { box.innerHTML = '<div class="small dim">当前没有生效中的积分包</div>'; if (sub) sub.textContent = '0 个'; return; }
    var total = Number(bills.packsTotal) || 0, h = '';
    for (var i = 0; i < packs.length; i++) {
      var p = packs[i];
      h += '<div class="line"><span class="t">' + esc(p.name || '积分包') +
        '<span class="mini dim">' + (p.expire ? '到期 ' + esc(String(p.expire).slice(0, 16)) : '长期') + '</span></span>' +
        '<span class="n pos">' + fmt2(Number(p.points) || 0) + '</span></div>';
    }
    h += '<div class="line" style="border-top:1px dashed rgba(0,0,0,.08);margin-top:4px;padding-top:8px">' +
      '<span class="t"><b>合计 ' + packs.length + ' 个积分包</b></span>' +
      '<span class="n"><b>' + fmt2(total) + ' 分</b></span></div>';
    box.innerHTML = h;
    if (sub) sub.textContent = packs.length + ' 个 · 合计 ' + fmt2(total) + ' 分';
  }

  function renderBills() {
    var box = document.getElementById('billsBox');
    if (!box || !bills) return;
    var a = acct(view.k === 'account' ? view.key : '');
    if (!a || bills.key !== a.key) return;
    if (bills.error) {
      box.innerHTML = '<div class="small dim">流水读取失败：' + esc(bills.error) + '</div>' +
        '<button class="btn btn-ghost btn-block" data-act="reBills" data-key="' + esc(a.key) + '">重试</button>';
      return;
    }
    if (!bills.items || !bills.items.length) { box.innerHTML = '<div class="small dim">' + esc(bills.hint || '接口没有返回流水（可能今天没有变动）') + '</div>'; return; }
    var h = '', i, it, v, meta, sumP = 0, sumU = 0;
    for (i = 0; i < bills.items.length; i++) {
      it = bills.items[i];
      var isPack = (it.kind === 'package' || it.remaining != null);
      v = Number(it.points) || 0;
      if (isPack) {
        if (!v) v = (Number(it.remaining) || 0) + (Number(it.used) || 0);
        meta = [];
        if (it.grant) meta.push('领取 ' + String(it.grant).slice(0, 16));
        if (it.expire) meta.push('到期 ' + String(it.expire).slice(0, 16));
        if (Number(it.used) > 0) meta.push('已用 ' + fmt2(it.used));
        if (it.source) meta.push(it.source);
        sumP += v; sumU += Number(it.used) || 0;
        var left = Number(it.remaining);
        var tail = (left >= 0) ? ('剩余 ' + fmt2(left)) : ('额度 ' + fmt2(v));
        h += '<div class="line"><span class="t">' + esc(it.name || '积分包') +
          '<span class="mini dim"> ' + esc(meta.join(' · ')) + '</span></span>' +
          '<span class="n ' + (left >= 0 ? 'pos' : '') + '">' + tail + '</span></div>';
      } else {
        h += '<div class="line"><span class="t">' + esc(it.name || '变动') +
          '<span class="mini dim"> ' + esc(String(it.time || '').slice(0, 16)) +
          (it.expire ? (' · 到期 ' + esc(String(it.expire).slice(0, 10))) : '') + '</span></span>' +
          '<span class="n ' + (v >= 0 ? 'pos' : 'neg') + '">' + (v >= 0 ? '+' : '') + v + '</span></div>';
      }
    }
    if (bills.items.length && (bills.items[0].kind === 'package' || bills.items[0].remaining != null)) {
      var totalLeft = Number(bills.balance);
      h = '<div class="line"><span class="t"><b>合计 ' + bills.items.length + ' 个积分包</b>' +
        '<span class="mini dim"> 额度 ' + fmt2(sumP) + '</span></span>' +
        '<span class="n pos">可用 ' + fmt2(totalLeft >= 0 ? totalLeft : sumP) + '</span></div>' + h;
    }
    box.innerHTML = h;
  }

  function providerOfKey(key) {
    if (stats && stats.accounts) {
      for (var i = 0; i < stats.accounts.length; i++) {
        if (stats.accounts[i] && stats.accounts[i].key === key) return stats.accounts[i].providerId || 'xhx';
      }
    }
    var l = accounts();
    for (var j = 0; j < l.length; j++) if (l[j].key === key) return l[j].provider || 'xhx';
    return 'xhx';
  }
  function dExpiry() {
    setHead('到期明细', '模块 → 账号 → 管理', null);
    var t = stats && stats.totals ? stats.totals : { expiry24h: 0, expiry3d: 0, expiry7d: 0 };
    var h = '<button class="back" data-act="back">‹ 返回</button>';
    h += '<div class="card"><div class="row" style="gap:8px;flex-wrap:wrap">' +
      '<span class="chip bad">24h内 ' + t.expiry24h + '</span>' +
      '<span class="chip warn">3天内 ' + t.expiry3d + '</span>' +
      '<span class="chip accent">7天内 ' + t.expiry7d + '</span></div></div>';
    if (stats && stats.cached) {
      h += '<div class="card"><div class="mini" style="color:#b56613">站点限流（HTTP 403），以下为 ' +
        esc(stats.cachedAt || '上次') + ' 的缓存。</div></div>';
    }
    if (!stats) {
      h += '<div class="card"><div class="small dim">' + (statsLoading ? '正在读取各账号积分有效期…' : '暂无数据，点右上角刷新') + '</div></div>';
    } else if (!stats || !stats.expiryItems || !stats.expiryItems.length) {
      h += '<div class="empty"><b>暂无临期积分</b>账单里没有 7 天内到期的收入批次，或站点限流未读到流水</div>' +
        '<button class="btn btn-ghost btn-block" data-act="expiryRefresh">重新读取</button>';
    } else {
      var mods = {}, order = [];
      for (var i = 0; i < stats.expiryItems.length; i++) {
        var it = stats.expiryItems[i], k = expiryKey(it);
        if (!k) continue;
        var pid = providerOfKey(k);
        if (!mods[pid]) { mods[pid] = { keys: [], items: {} }; order.push(pid); }
        if (!mods[pid].items[k]) { mods[pid].items[k] = []; mods[pid].keys.push(k); }
        mods[pid].items[k].push(it);
      }
      order.sort(function (a, b) {
        var ia = MODULE_ORDER.indexOf(a), ib = MODULE_ORDER.indexOf(b);
        return (ia < 0 ? 99 : ia) - (ib < 0 ? 99 : ib);
      });
      for (var mi = 0; mi < order.length; mi++) {
        var pid = order[mi], m = MODULES[pid] || { name: pid }, mm = mods[pid];
        h += '<div class="sec"><h2>' + modIcon(pid, 'tiny') + esc(m.name) + '</h2>' +
          '<span class="mini dim">' + mm.keys.length + ' 个账号临期</span></div><div class="card">';
        for (i = 0; i < mm.keys.length; i++) {
          var k = mm.keys[i], ex = expiryOf(k), items = mm.items[k];
          var acc = acct(k) || items[0];
          h += '<div class="line tap" data-act="acct" data-key="' + esc(k) + '">' +
            '<span class="t"><b>' + esc(displayName(acc)) + '</b><br><span class="mini dim">点开看具体包</span></span>' +
            '<span class="row" style="gap:5px;flex:0 0 auto">' +
            expiryChipsAmount(ex) + '</span></div>';
        }
        h += '</div>';
      }
      h += '<div class="card"><div class="mini dim">点账号进入管理页，可直接看到每个积分包的名称、金额和到期时间。</div></div>';
    }
    detail.innerHTML = h;
  }

  function dRules() {
    setHead('接入新模块', '签屿 · 统一 Provider 适配', null);
    var h = '<button class="back" data-act="back">‹ 返回</button>';
    h += '<div class="card"><b style="font-size:14px">预留开发入口</b>' +
      '<div class="small" style="margin-top:8px;line-height:1.7;color:var(--ink-2)">' +
      '这里用于后续开发新平台，不会在线安装来源不明的插件。新模块应复用现有账号、签到、统计和备份链路。</div></div>';
    h += '<div class="card"><b style="font-size:14px">接入步骤</b>' +
      '<div class="small" style="margin-top:8px;line-height:1.7;color:var(--ink-2)">' +
      '1. 在 <span class="mono">MODULES / MODULE_ORDER</span> 登记名称、图标、分组和登录方式。' +
      '<br>2. 在 <span class="mono">SignProviders</span> 注册同名 id，并绑定签到执行器。' +
      '<br>3. 实现 probe / checkin / balance / bills，失败时明确区分失效、限流与结果未知。' +
      '<br>4. 在 <span class="mono">StatsRepository</span> 补统计口径，到期时间统一为 expire_at。' +
      '<br>5. 用多账号、空账号、失效账号和长账单完成回归后再发布。</div></div>';
    h += '<div class="card"><b style="font-size:14px">隔离约定</b>' +
      '<div class="small" style="margin-top:8px;line-height:1.7;color:var(--ink-2)">' +
      '· 账号键固定为 <span class="mono">provider:uid</span>，别名不能作为身份。' +
      '<br>· Cookie / Token 按账号隔离，单个账号失败不影响其他模块。' +
      '<br>· 新模块默认显示，用户可在「模块展示」中隐藏；隐藏不等于停用。' +
      '<br>· 字段缺失显示「未提供」，不伪造余额、流水或签到成功。</div></div>';
    detail.innerHTML = h;
  }

  /* ---------------- 登录页（按模块隔离：只显示本模块自己的登录方式） ---------------- */
  function dLogin() {
    var pid = view.pid || 'xhx';
    var m = MODULES[pid] || MODULES.xhx;
    setHead('添加账号', m.name + ' · 只接入本模块', null);
    var h = '<button class="back" data-act="back">‹ 返回</button>';
    h += '<div class="card"><div class="row">' + modIcon(pid) +
      '<div class="col grow"><b>' + esc(m.name) + '</b><span class="mini dim">这里添加的账号只属于「' + esc(m.name) + '」</span></div></div></div>';
    if (m.login === 'oauth') {
      h += '<div class="card"><b style="font-size:15px">链接登录 · 与 WorkBuddy Switch 同机制</b>' +
        '<div class="small" style="margin-top:8px;line-height:1.75;color:var(--ink-2)">' +
        '① 生成登录链接　② 复制到任意浏览器打开并登录（微信扫码 / 手机号由官方页面处理）　③ App 自动回填账号，不要求在本机完成。</div></div>';
      if (oauth.phase === 'starting') {
        h += '<div class="card"><div class="row"><span class="chip accent">申请中</span>' +
          '<div class="col grow"><b style="font-size:14px">正在申请登录链接…</b>' +
          '<span class="mini dim">一般 1~2 秒</span></div></div></div>';
      } else if (oauth.phase === 'ready') {
        h += '<div class="card"><span class="mini dim">登录链接（已自动复制）</span>' +
          '<div class="small mono" style="margin-top:6px;word-break:break-all;color:var(--ink-2)">' + esc(oauth.url) + '</div>' +
          '<div class="row" style="margin-top:10px;gap:8px">' +
          '<button class="btn btn-primary grow" data-act="oauthCopy">复制链接</button>' +
          '<button class="btn btn-ghost grow" data-act="oauthOpen">浏览器打开</button></div></div>';
        h += '<div class="card"><div class="row"><span class="chip accent">等待中</span>' +
          '<div class="col grow"><b style="font-size:14px">等待浏览器登录…</b>' +
          '<span class="mini dim">登录成功后自动回到这里；可离开本页，回来还在等</span></div></div></div>';
        h += '<button class="btn btn-ghost btn-block" data-act="oauthCancel">取消等待</button>';
      } else if (oauth.phase === 'ok') {
        h += '<div class="card"><b style="font-size:14px;color:#0a8f6a">登录成功</b>' +
          '<div class="mini dim" style="margin-top:4px">' + esc(oauth.msg) + '</div></div>';
      } else {
        if (oauth.msg) {
          h += '<div class="card"><div class="chip bad">未完成</div>' +
            '<div class="mini dim" style="margin-top:6px">' + esc(oauth.msg) + '</div></div>';
        }
        h += '<button class="btn btn-primary btn-block" data-act="oauthStart" data-id="' + pid + '">' +
          (oauth.phase === 'idle' ? '生成登录链接' : '重新生成登录链接') + '</button>';
      }
    } else if (m.login === 'web') {
      h += '<div class="card tap" data-act="smsLogin" data-id="' + pid + '">' +
        '<div class="row"><span class="modico" style="background:' + m.color + '">⌘</span>' +
        '<div class="col grow"><b style="font-size:15px">网页登录</b>' +
        '<span class="mini dim">打开 ' + esc(m.name) + ' 官网登录页，登录成功后自动提取凭证</span></div>' +
        '<span class="chip plain">进入 ›</span></div></div>';
      h += '<div class="card tap" data-act="pullCookie" data-id="' + pid + '">' +
        '<div class="row"><span class="modico" style="background:linear-gradient(135deg,#4d80ff,#2f6bff)">⤓</span>' +
        '<div class="col grow"><b style="font-size:15px">我已登录 · 立即提取</b>' +
        '<span class="mini dim">已在官网页面登录完成？不重开页面，直接读取当前 Cookie 并验活</span></div>' +
        '<span class="chip plain">提取 ›</span></div></div>';
    } else if (m.login === 'token') {
      h += '<div class="card"><b style="font-size:15px">粘贴凭据 · 客户端 token</b>' +
        '<div class="small" style="margin-top:8px;line-height:1.75;color:var(--ink-2)">' +
        '在客户端或官网拿到 <b>drt-</b> 开头的 refreshToken（可自动续期，长期有效），也可以粘贴 dt- 开头的 accessToken。</div>' +
        '<input id="tokInput" placeholder="drt-... 或 dt-..." style="margin-top:10px;width:100%;box-sizing:border-box;padding:12px;border-radius:12px;border:1px solid rgba(0,0,0,.10);font-size:13px" />' +
        '<button class="btn btn-primary btn-block" data-act="saveToken" data-id="' + pid + '" style="margin-top:10px">校验并保存</button></div>';
    } else if (m.login === 'device') {
      h += '<div class="card"><b style="font-size:15px">设备码登录 · 与 WorkBuddy 同一套卡片</b>' +
        '<div class="small" style="margin-top:8px;line-height:1.75;color:var(--ink-2)">' +
        '① 生成设备码（链接自动复制）　② 在任意浏览器打开链接或输入设备码并确认　③ App 自动回填账号，不要求在本机完成。</div></div>';
      if (oauth.phase === 'starting') {
        h += '<div class="card"><div class="row"><span class="chip accent">申请中</span>' +
          '<div class="col grow"><b style="font-size:14px">正在申请设备码…</b>' +
          '<span class="mini dim">一般 1~2 秒</span></div></div></div>';
      } else if (oauth.phase === 'ready') {
        h += '<div class="card"><span class="mini dim">设备码（链接已自动复制）</span>' +
          '<div style="font-size:26px;font-weight:800;letter-spacing:2px;margin-top:6px">' + esc(oauth.code || '') + '</div>' +
          '<div class="small mono" style="margin-top:8px;word-break:break-all;color:var(--ink-2)">' + esc(oauth.url) + '</div>' +
          '<div class="row" style="margin-top:10px;gap:8px">' +
          '<button class="btn btn-primary grow" data-act="oauthCopy">复制链接</button>' +
          '<button class="btn btn-ghost grow" data-act="deviceOpen">浏览器打开</button></div>' +
          '<div class="row" style="margin-top:8px;gap:8px">' +
          '<button class="btn btn-ghost grow" data-act="copyCode">复制设备码</button></div></div>';
        h += '<div class="card"><div class="row"><span class="chip accent">等待中</span>' +
          '<div class="col grow"><b style="font-size:14px">等待浏览器确认…</b>' +
          '<span class="mini dim">确认成功后自动回到这里；可离开本页，回来还在等</span></div></div></div>';
        h += '<button class="btn btn-ghost btn-block" data-act="cancelLogin">取消等待</button>';
      } else if (oauth.phase === 'ok') {
        h += '<div class="card"><b style="font-size:14px;color:#0a8f6a">登录成功</b>' +
          '<div class="mini dim" style="margin-top:4px">' + esc(oauth.msg) + '</div></div>';
      } else {
        if (oauth.msg) {
          h += '<div class="card"><div class="chip bad">未完成</div>' +
            '<div class="mini dim" style="margin-top:6px">' + esc(oauth.msg) + '</div></div>';
        }
        h += '<button class="btn btn-primary btn-block" data-act="smsLogin" data-id="' + pid + '">' +
          (oauth.phase === 'idle' ? '生成设备码' : '重新生成设备码') + '</button>';
      }
    } else {
      h += '<div class="card tap" data-act="smsLogin" data-id="' + pid + '">' +
        '<div class="row"><span class="modico" style="background:linear-gradient(135deg,#4d80ff,#2f6bff)">✆</span>' +
        '<div class="col grow"><b style="font-size:15px">手机号验证码</b>' +
        '<span class="mini dim">打开 ' + esc(m.name) + ' 登录页，输入手机号与验证码</span></div>' +
        '<span class="chip plain">进入 ›</span></div></div>';
    }
    h += '<div class="card"><div class="mini dim">' +
      (m.login === 'oauth'
        ? '登录完成后立即做一次接口验活，通过才保存到本模块；账号按 provider:uid 隔离，同一模块可添加多个账号。'
        : (m.login === 'web'
          ? '登录页在 App 内打开，登录成功后从 CookieManager 提取凭证并接口验活；账号按 provider:uid 隔离。'
          : (m.login === 'token'
            ? '凭据只保存在本机，校验通过后才会写入账号；同一模块可添加多个账号。'
            : (m.login === 'device'
              ? '设备码由官方页面确认，App 只轮询登录结果；账号按 provider:uid 隔离。'
              : '登录页在 App 内打开，成功后自动提取登录态并保存在本模块；同一模块可添加多个账号。')))) +
      '</div></div>';
    detail.innerHTML = h;
  }

  /* ---------------- 事件 ---------------- */
  function armStatsWatchdog() {
    if (statsTimer) clearTimeout(statsTimer);
    statsTimer = setTimeout(function () {
      statsTimer = null;
      if (!statsLoading) return;
      statsLoading = false;
      toast('统计读取超时，请重试');
      render();
    }, 20000);
  }
  function requestStats(force) {
    requestStatsEx(force, !!force);
  }
  /* manual=true 只由用户点「刷新」触发；启动时的 force 仍算自动，可被原生侧降级为缓存命中 */
  function requestStatsEx(force, manual) {
    if (statsLoading) return;
    if (!force && Date.now() - lastStatsAt < 20000 && stats) return;
    statsLoading = true;
    lastStatsAt = Date.now();
    armStatsWatchdog();
    /* force=false：先出缓存秒开，后台只重拉过期/跨档的账号 */
    api('stats', { force: !!force, manual: !!manual });
    render();
  }
  function loadData(cb) {
    logLoad();
    var d = api('data');
    if (d && !d.error) {
      state.today = d.today || '';
      state.auto = !!d.auto;
      state.busy = !!d.busy;
      state.login = !!d.login;
      state.accounts = d.accounts || [];
      state.history = d.history || [];
      state.summary = d.summary || {};
      state.logs = d.logs || [];
      logMigrate(state.logs);
    }
    if (cb) cb();
  }
  function go(v) {
    stack.push(view);
    view = v;
    if (detail) detail.scrollTop = 0;
    render();
    // 进入即刷新：模块子页拉该模块全部账号，账号页再拉该账号 + 流水
    if (v.k === 'module' && v.id) api('probe', { provider: v.id });
    if (v.k === 'account' && v.key) { api('probeOne', { key: v.key }); api('bills', { key: v.key }); }
  }
  /* 切一级 Tab 时强制回到一级页：模块子页/详情/登录页都不允许“盖住”统计与日志 */
  function resetRoot() {
    stack.length = 0;
    view = { k: 'root' };
  }

  window.XHXUI = {
    onState: function () {
      loadData(function () { render(); });
      if (view.k === 'account' && view.key) api('bills', { key: view.key });
    },
    onLog: function (t) {
      logAdd(String(t));
      state.logs.unshift(String(t));
      if (state.logs.length > 240) state.logs.length = 240;
      if (tab === 2 && view.k === 'root') renderLogs($('#pgLogs'), true);
    },
    onStats: function (json) {
      if (statsTimer) { clearTimeout(statsTimer); statsTimer = null; }
      var __t0 = (window.performance && performance.now) ? performance.now() : Date.now();
      try { stats = JSON.parse(json); } catch (e) { stats = null; toast('统计数据解析失败'); }
      statsLoading = false;
      lastStatsAt = Date.now();
      render();
      try { if (window.Native && window.Native.api) window.Native.api('statsPerf', JSON.stringify({ kind: 'onStats', ms: Math.round(((window.performance && performance.now) ? performance.now() : Date.now()) - __t0) })); } catch (e) { }
    },
    onStatsLoading: function () {
      statsLoading = true;
      armStatsWatchdog();
      render();
    },
    onWbTasks: function (key, json) {
      var arr = [];
      try { arr = (JSON.parse(json) || {}).tasks || []; } catch (e) { arr = []; }
      state.wbTasks = state.wbTasks || {};
      state.wbTasks[key] = arr;
      render();
      toast(arr.length ? ('读到 ' + arr.length + ' 个成长任务') : '站点未返回成长任务');
    },
    onBills: function (json) {
      try { bills = JSON.parse(json); } catch (e) { bills = null; }
      if (view.k === 'account') renderBills();
    },
    onBusy: function (b) { state.busy = !!b; render(); },
    onLogin: function (b) {
      state.login = !!b;
      if (b) { toast('请在登录页完成验证'); return; }
      oauth = { phase: 'idle', url: '', code: '', msg: '' };
      if (view.k === 'login') view = stack.pop() || { k: 'root' };
      if (detail) detail.scrollTop = 0;
      toast('已保存账号，正在刷新…');
      render();
    },
    onDeviceCode: function (code, url) {
      oauth = { phase: 'ready', url: url || '', code: code || '', msg: '' };
      toast('设备码已生成，链接已复制');
      render();
    },
    onOAuth: function (phase, url, msg) {
      oauth = { phase: phase || 'idle', url: url || oauth.url || '', msg: msg || '' };
      if (phase === 'ready') toast(msg || '登录链接已复制，去浏览器登录');
      if (phase === 'error' || phase === 'timeout') toast(msg || '登录未完成');
      if (phase === 'ok') {
        toast(msg || '登录成功，账号已添加');
        setTimeout(function () {
          if (view.k === 'login') view = stack.pop() || { k: 'root' };
          if (detail) detail.scrollTop = 0;
          oauth = { phase: 'idle', url: '', msg: '' };
          render();
        }, 1000);
        return;
      }
      if (view.k === 'login') render();
    },
    toast: function (m) { toast(m); },
    onBack: function () {
      try {
        if (view.k !== 'root') {
          view = stack.pop() || { k: 'root' };
          if (detail) detail.scrollTop = 0;
          render();
          return 'handled';
        }
        if (tab !== 0) { snapTo(0, true); render(); return 'handled'; }
      } catch (e) { return 'handled'; }
      api('exitApp');
      return 'handled';
    }
  };

  function actOf(el) {
    while (el && el !== document.body) {
      if (el.getAttribute && el.getAttribute('data-act')) return el;
      el = el.parentNode;
    }
    return null;
  }

  document.addEventListener('click', function (e) {
    var t = e.target, tb = null, n = t;
    while (n && n !== document.body) {
      if (n.getAttribute && n.getAttribute('data-tab')) { tb = n; break; }
      n = n.parentNode;
    }
    if (tb) {
      var idx = TABS.indexOf(tb.getAttribute('data-tab'));
      if (idx >= 0) {
        resetRoot();
        if (idx !== tab) { snapTo(idx, true); }
        render();
      }
      return;
    }
    var el = actOf(t);
    if (!el) return;
    var act = el.getAttribute('data-act');
    var key = el.getAttribute('data-key');
    var id = el.getAttribute('data-id');

    if (act === 'action') {
      if (view.k === 'account') api('checkin', { key: view.key });
      else if (view.k === 'module') api('checkinAll');
      else if (tab === 0) api('checkinAll');
      else if (tab === 1) requestStats(false);
      return;
    }
    if (act === 'checkinAll') { api('checkinAll'); toast('开始签到…'); return; }
    if (act === 'checkin') { api('checkin', { key: key }); toast('开始签到…'); return; }
    if (act === 'relogin') {
      var rk = key || el.getAttribute('data-key');
      if (rk) { api('relogin', { key: rk }); toast('已打开登录页，请完成登录'); }
      return;
    }
    if (act === 'reloginMore') { state.reloginOpen = !state.reloginOpen; render(); return; }
    if (act === 'sheetClose') { hideSheet(); return; }
    if (act === 'modulePrefs') { moduleManagerSheet(); return; }
    if (act === 'moduleToggle') {
      setModuleVisible(id, !moduleVisible(id));
      render();
      moduleManagerSheet();
      return;
    }
    if (act === 'moduleShowAll') {
      for (var vm = 0; vm < MODULE_ORDER.length; vm++) setModuleVisible(MODULE_ORDER[vm], true);
      render();
      moduleManagerSheet();
      return;
    }
    if (act === 'statsRefresh') { requestStats(true); return; }
    if (act === 'expiryRefresh') { requestStats(true); return; }
    if (act === 'back') {
      if (view.k !== 'root') view = stack.pop() || { k: 'root' };
      detail.scrollTop = 0;
      render();
      return;
    }
    if (act === 'wbGrowth') { api('wbGrowth', { key: el.getAttribute('data-key') }); toast('正在领取成长值…'); return; }
    if (act === 'wbTasks') { api('wbTasks', { key: el.getAttribute('data-key') }); toast('正在读取成长任务…'); return; }
    if (act === 'saveToken') {
      var tin = document.getElementById('tokInput');
      var tv = tin ? String(tin.value || '').trim() : '';
      if (!tv) { toast('请先粘贴凭据'); return; }
      api('addToken', { provider: el.getAttribute('data-id'), token: tv });
      toast('正在校验凭据…');
      return;
    }
    if (act === 'prov') { go({ k: 'module', id: id }); return; }
    if (act === 'acct') { bills = null; go({ k: 'account', key: key }); api('bills', { key: key }); return; }
    if (act === 'expiry') { go({ k: 'expiry' }); return; }
    if (act === 'rules') { hideSheet(); go({ k: 'rules' }); return; }
    if (act === 'loginPage') { go({ k: 'login', pid: id }); return; }
    if (act === 'oauthStart') {
      oauth = { phase: 'starting', url: '', msg: '' };
      render();
      api('oauthStart', { provider: id || 'workbuddy' });
      return;
    }
    if (act === 'oauthCopy') {
      if (!oauth.url) { toast('请先生成登录链接'); return; }
      api('copy', { text: oauth.url });
      toast('登录链接已复制');
      return;
    }
    if (act === 'oauthOpen') { api('oauthOpen'); return; }
    if (act === 'copyCode') {
      if (!oauth.code) { toast('还没有设备码，请先点「生成设备码」'); return; }
      api('copy', { text: oauth.code });
      toast('设备码已复制');
      return;
    }
    if (act === 'oauthCancel') {
      api('oauthCancel');
      oauth = { phase: 'idle', url: '', msg: '已取消等待' };
      render();
      return;
    }
    if (act === 'smsLogin') {
      var md = MODULES[id];
      if (view.k === 'login' && md && md.login === 'device') {
        oauth = { phase: 'starting', url: '', code: '', msg: '' };
        render();
      }
      api('login', { provider: id });
      return;
    }
    if (act === 'deviceOpen') {
      if (!oauth.url) { toast('还没有登录链接'); return; }
      api('openUrl', { url: oauth.url });
      return;
    }
    if (act === 'cancelLogin') {
      api('cancelLogin');
      oauth = { phase: 'idle', url: '', code: '', msg: '已取消等待' };
      render();
      return;
    }
    if (act === 'pullCookie') { toast('正在读取当前登录态…'); api('pullCookie', { provider: id }); return; }
    if (act === 'bad') {
      var b = badAccounts();
      if (b.length) { bills = null; go({ k: 'account', key: b[0].key }); api('bills', { key: b[0].key }); }
      return;
    }
    if (act === 'auto') { api('setAuto', { on: !state.auto }); return; }
    if (act === 'pause') { api('pause', { key: key }); return; }
    if (act === 'markBad') { api('markBad', { key: key, bad: true }); return; }
    if (act === 'reBills') { api('bills', { key: key }); return; }
    if (act === 'clearHistory') { api('clearHistory', { key: key }); toast('已清空该账号签到历史'); return; }
    if (act === 'del') { askDelete(key); return; }
    if (act === 'delOk') { hideSheet(); api('delete', { key: key }); if (view.k === 'account') view = stack.pop() || { k: 'root' }; render(); return; }
    if (act === 'dismiss') { hideSheet(); return; }
    if (act === 'copyLogs') { copyLogs(); return; }
    if (act === 'clearLogs') { askClear(); return; }
    if (act === 'clearOk') { hideSheet(); api('clearLogs'); logClear(); state.logs = []; renderLogs($('#pgLogs'), tab === 2); return; }
    if (act === 'logRet') {
      setLogRetention(parseInt(el.getAttribute('data-days'), 10));
      renderLogs($('#pgLogs'), tab === 2);
      toast('日志保留 ' + logRetention() + ' 天');
      return;
    }
    if (act === 'exportLogs') { doExport(); return; }
    if (act === 'tabLogs') { resetRoot(); snapTo(2, true); render(); return; }
    if (act === 'backupExport') { api('exportAccounts'); return; }
    if (act === 'backupImport') { api('importAccounts'); return; }
  });

  function copyLogs() {
    var cl = cleanLogs(), lines = [];
    for (var i = 0; i < cl.length; i++) lines.push(logTime(cl[i].t) + '  ' + cl[i].text);
    var txt = lines.join(String.fromCharCode(10));
    if (!txt) { toast('暂无日志'); return; }
    api('copy', { text: txt });
  }
  function doExport() {
    var r = api('exportLogs');
    if (!r || r.error) { toast('导出失败：' + (r && r.error ? r.error : '未知错误')); return; }
    state.lastExport = r.path || '';
    toast('已导出：' + (r.path || ''));
    renderLogs($('#pgLogs'), tab === 2);
  }
  function askClear() {
    showSheet('<div class="grab"></div><h3>清除日志</h3><p>清空当前日志（不影响账号与签到记录）。</p>' +
      '<div class="row" style="gap:8px;margin-top:14px">' +
      '<button class="btn btn-ghost grow" data-act="dismiss">取消</button>' +
      '<button class="btn btn-danger grow" data-act="clearOk">清除</button></div>');
  }
  function askDelete(key) {
    var a = acct(key);
    if (!a) return;
    showSheet('<div class="grab"></div><h3>删除账号</h3><p>确定删除「' + esc(displayName(a)) + '」？删除后需要重新登录才能恢复。</p>' +
      '<div class="row" style="gap:8px;margin-top:14px">' +
      '<button class="btn btn-ghost grow" data-act="dismiss">取消</button>' +
      '<button class="btn btn-danger grow" data-act="delOk" data-key="' + esc(key) + '">删除</button></div>');
  }
  function showSheet(html) { $('#sheet').innerHTML = html; $('#sheetMask').className = 'mask show'; }
  function hideSheet() { $('#sheetMask').className = 'mask'; }
  document.addEventListener('click', function (e) { if (e.target && e.target.id === 'sheetMask') hideSheet(); });

  /* ---------------- 跟手分页（微信式悬停） ---------------- */
  function beginDrag(x, y) {
    measure();
    dragging = true; axis = ''; sx = x; sy = y; dx = 0; dragStartTab = tab;
  }
  function moveDrag(x, y) {
    dx = x - sx;
    if (axis !== 'x') return;
    main.classList.add('dragging');
    var d = dx;
    if ((dragStartTab === 0 && d > 0) || (dragStartTab === TABS.length - 1 && d < 0)) d = d / 3;
    setTrack(-dragStartTab * pageW + d, false);
    /* 手指往左拖 = 切到右边那一页 → 玻璃块往右移（与手指反向，朝目标 tab） */
    var off = -d * (tabW / pageW);
    var maxOff = (TABS.length - 1 - dragStartTab) * tabW;
    if (off > maxOff) off = maxOff;
    if (off < -dragStartTab * tabW) off = -dragStartTab * tabW;
    setPill(dragStartTab, off, false);
  }
  function endDrag() {
    dragging = false;
    main.classList.remove('dragging');
    if (axis !== 'x') { axis = ''; return; }
    var d = dx;
    if ((dragStartTab === 0 && d > 0) || (dragStartTab === TABS.length - 1 && d < 0)) d = d / 3;
    var ratio = d / pageW;
    var target = dragStartTab;
    if (ratio < -0.22 && dragStartTab < TABS.length - 1) target = dragStartTab + 1;
    else if (ratio > 0.22 && dragStartTab > 0) target = dragStartTab - 1;
    snapTo(target, true);
    render();
    axis = '';
  }

  document.addEventListener('touchstart', function (e) {
    if (e.touches.length !== 1) return;
    if (view.k !== 'root') return;
    var t = e.target;
    if (t && t.closest && t.closest('#tabs')) return;
    /* 热力图自身要横向滚动，不能被整页分页手势接管 */
    if (t && t.closest && t.closest('.hm-wrap')) return;
    beginDrag(e.touches[0].clientX, e.touches[0].clientY);
  }, { passive: true });
  document.addEventListener('touchmove', function (e) {
    if (!dragging || e.touches.length !== 1) return;
    var x = e.touches[0].clientX, y = e.touches[0].clientY;
    dx = x - sx;
    var dy = y - sy;
    if (!axis) {
      if (Math.abs(dx) > 8 && Math.abs(dx) > Math.abs(dy) * 1.2) axis = 'x';
      else if (Math.abs(dy) > 8) axis = 'y';
    }
    if (axis === 'x') { e.preventDefault(); moveDrag(x, y); }
  }, { passive: false });
  document.addEventListener('touchend', function () {
    if (!dragging) return;
    endDrag();
  }, { passive: true });
  document.addEventListener('touchcancel', function () {
    if (dragging) { dragging = false; axis = ''; main.classList.remove('dragging'); snapTo(tab, true); render(); }
  }, { passive: true });

  /* Tab 跟手高光 */
  (function bindHover() {
    var tabs = document.getElementById('tabs');
    if (!tabs) return;
    function set(e) {
      var r = tabs.getBoundingClientRect();
      var x = (e.touches ? e.touches[0].clientX : e.clientX) - r.left;
      var y = (e.touches ? e.touches[0].clientY : e.clientY) - r.top;
      tabs.style.setProperty('--hx', x + 'px');
      tabs.style.setProperty('--hy', y + 'px');
    }
    tabs.addEventListener('pointerdown', function (e) { set(e); tabs.classList.add('hover'); });
    tabs.addEventListener('pointermove', function (e) { if (tabs.classList.contains('hover')) set(e); });
    tabs.addEventListener('pointerup', function () { tabs.classList.remove('hover'); });
    tabs.addEventListener('pointercancel', function () { tabs.classList.remove('hover'); });
    tabs.addEventListener('pointerleave', function () { tabs.classList.remove('hover'); });
  })();

  window.addEventListener('resize', function () { measure(); setTrack(-tab * pageW, false); setPill(tab, 0, false); });

  main = $('#main'); pager = $('#pager'); detail = $('#detail'); pill = $('#pill'); tabsEl = $('#tabs');
  measure();
  snapTo(0, false);
  loadData(function () { render(); requestStatsEx(true, false); });
})();
