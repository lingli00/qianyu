#!/usr/bin/env python3
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
js = (ROOT / 'assets/www/app.js').read_text(encoding='utf-8')
html = (ROOT / 'assets/www/index.html').read_text(encoding='utf-8')
build = (ROOT / 'tools/build_apk.py').read_text(encoding='utf-8')
main = (ROOT / 'smali/com/codearts/xhx/MainActivity.smali').read_text(encoding='utf-8')
manifest = (ROOT / 'AndroidManifest.xml').read_text(encoding='utf-8')
bridge4 = (ROOT / 'smali/com/codearts/xhx/MainActivity$UiBridge$4.smali').read_text(encoding='utf-8')

order = re.search(r"var MODULE_ORDER = \[(.*?)\];", js)
assert order, 'MODULE_ORDER missing'
modules = re.findall(r"'([^']+)'", order.group(1))
assert modules == ['xhx', 'workbuddy', 'trae-cn', 'minimax', 'dumate'], modules
assert "id: 'dumate'" in js and '百度搭子' in js
assert "id: 'zhipu'" not in js and "id: 'teleagent'" not in js
assert '智谱清言' not in js and 'TeleAgent' not in js
assert 'desktopLoginCard' not in js and 'desktopPick' not in js
for name in ('moduleManagerSheet', 'moduleVisible', 'moduleToggle', 'moduleShowAll'):
    assert name in js, name
assert 'qianyu_module_visibility_v1' in js
assert '接入新模块' in js and '签屿 0.1.19' in js
assert 'renderStats2' not in js and 'renderPacks' not in js
assert 'normalizeHistory' in js and 'historyRank' in js and 'requestBills' in js
assert 'motionReduced' in js and 'balance-value' in js and 'sheetReturnFocus' in js
assert '<title>签屿 · 多平台签到助手</title>' in html
assert 'app.js?v=202612252' in html and 'app.css?v=202612252' in html
assert "APP_PACKAGE = 'com.qianyu.sign'" in build
assert "APP_VERSION = '0.1.19'" in build and 'APP_VERSION_CODE = 10139' in build
assert 'qianyu-assistant' in main
assert 'package="com.qianyu.sign"' in manifest
assert 'android:name="com.codearts.xhx.MainActivity"' in manifest
assert 'android:name="com.codearts.xhx.AccountDetailActivity"' in manifest
assert 'android:icon="@mipmap/ic_launcher"' in manifest
assert 'android:launchMode="singleTask"' in manifest
assert (ROOT / 'res/mipmap/ic_launcher.png').is_file()
assert 'runProvider' in main and 'startModule' in main and 'identityHashCode' not in main
assert 'const-string v3, "success|"' in main and 'const-string v12, "key"' in main
assert 'if-eqz p2, :cond_89' in main
assert '.method private dispatchCurrent(I)V\n    .registers 12' in main
disp = main.split('.method private dispatchCurrent(I)V', 1)[1].split('.end method', 1)[0]
assert 'invoke-direct/range {v0 .. v5}' in disp and 'invoke-direct/range {p0 ..' not in disp
assert '<init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V' in bridge4
assert not list(ROOT.rglob('*.keystore')) and not list(ROOT.rglob('*.jks'))
assert (ROOT / 'assets/www/icons/dumate.png').is_file()
assert not (ROOT / 'assets/www/icons/zhipu.png').exists()
assert not (ROOT / 'assets/www/icons/teleagent.png').exists()
for obsolete in ('ZhipuProvider', 'TeleAgentProvider', 'zhipu', 'teleagent'):
    assert obsolete not in main, obsolete
assert 'DumateProvider' in main

subprocess.run(['node', '--check', str(ROOT / 'assets/www/app.js')], check=True)
print('Static checks passed:', ', '.join(modules))
startall = main.split('.method private startAll(Z)V', 1)[1].split('.end method', 1)[0]
assert startall.count('if-nez v8, :provider_filter_done') == 2, 'runProvider empty/equal must continue'
assert startall.count('if-eqz v8, :provider_filter_done') == 1, 'null runProvider must continue'
assert 'if-eqz v8, :provider_off_skip' in startall, 'enabled modules must enter queue'
assert 'if-nez v8, :provider_off_skip' not in startall, 'inverted isOff filter is forbidden'
assert startall.index('if-eqz v8, :provider_off_skip') < startall.index(':provider_off_skip')
datajson = main.split('.method private dataJson()Ljava/lang/String;', 1)[1].split('.end method', 1)[0]
assert 'const-string v5, "claimed"' not in datajson, 'stale claimed status must not set doneToday'
assert 'const-string v9, "done_"' in datajson
startlogin = main.split('.method private startLogin(Ljava/lang/String;)V', 1)[1].split('.end method', 1)[0]
assert 'Lcom/codearts/xhx/DumateProvider;->LOGIN_URL:Ljava/lang/String;' in startlogin, 'dumate login must use DumateProvider.LOGIN_URL'
assert 'https://dumate.baidu.com/' not in startlogin, 'dumate login must not open the homepage'
startloginat = main.split('.method private startLoginAt(Ljava/lang/String;Ljava/lang/String;)V', 1)[1].split('.end method', 1)[0]
assert 'removeAllCookies' in startloginat, 'login must clear cookies before loading a new account'
assert 'const-string v0, "dumate"' not in startloginat, 'dumate must not reuse the previous WebView session'
checkinline = main.split('.method private runCookieCheckinInline(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V', 1)[1].split('.end method', 1)[0]
assert 'dumateConsoleCookie' not in checkinline and 'dumateWebCookie' not in checkinline, 'dumate check-in must use the account cookie, not the WebView jar'
assert 'move-object v7, v4' in checkinline and 'move-object v14, v4' in checkinline
# 百度搭子 Provider 必须注册，否则 dedupeAccounts 会在下次启动把 dumate 账号丢掉
dumate_block = main.split('const-string p1, "dumate"', 1)[1].split('const-string p1, "minimax"', 1)[0]
assert 'Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V' in dumate_block, 'dumate provider must be registered'
stats = (ROOT / 'smali/com/codearts/xhx/StatsRepository.smali').read_text(encoding='utf-8')
loadbody = stats.split('.method private static loadAccountBody([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;', 1)[1].split('.end method', 1)[0]
assert loadbody.count('Lcom/codearts/xhx/StatsRepository;->applyOf') == 2
assert 'move-result-object v1\n\n    # applyOf' in loadbody and 'move-object v7, v1' in loadbody
assert 'move-result-object v4\n\n    # applyOf' in loadbody and 'move-object v7, v4' in loadbody

# parseTime: 带秒的格式必须排在 yyyy-MM-dd HH:mm 之前，否则秒会被截断
assert 'filled-new-array {v4, v5, v1, v6, v3}, [Ljava/lang/String;' in stats
assert 'filled-new-array {v4, v5, v6, v1, v3}' not in stats
# effectiveTotals 在停用模块时的回退必须使用 stats.expiryItems 的真实字段
etsec = js.split('function effectiveTotals()', 1)[1].split('function doneCount()', 1)[0]
assert 'expiryKey(it)' in etsec and 'it.quantity' in etsec
assert 'it.points' not in etsec and 'it.account' not in etsec
