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

order = re.search(r"var MODULE_ORDER = \[(.*?)\];", js)
assert order, 'MODULE_ORDER missing'
modules = re.findall(r"'([^']+)'", order.group(1))
assert modules == ['xhx', 'workbuddy', 'trae-cn', 'zhipu', 'minimax', 'teleagent'], modules
assert "id: 'dumate'" not in js and '百度搭子' not in js
assert 'desktopLoginCard' not in js and 'desktopPick' not in js
for name in ('moduleManagerSheet', 'moduleVisible', 'moduleToggle', 'moduleShowAll'):
    assert name in js, name
assert 'qianyu_module_visibility_v1' in js
assert '接入新模块' in js and '签屿 1.1.10' in js
assert '<title>签屿 · 多平台签到助手</title>' in html
assert 'app.js?v=20261222a' in html and 'app.css?v=20261222a' in html
assert "APP_PACKAGE = 'com.qianyu.sign'" in build
assert "APP_VERSION = '1.1.10'" in build and 'APP_VERSION_CODE = 10110' in build
assert 'qianyu-assistant' in main
assert 'package="com.qianyu.sign"' in manifest
assert 'android:name="com.codearts.xhx.MainActivity"' in manifest
assert 'android:name="com.codearts.xhx.AccountDetailActivity"' in manifest
assert 'android:icon="@mipmap/ic_launcher"' in manifest
assert (ROOT / 'res/mipmap/ic_launcher.png').is_file()
assert not list(ROOT.rglob('*.keystore')) and not list(ROOT.rglob('*.jks'))

subprocess.run(['node', '--check', str(ROOT / 'assets/www/app.js')], check=True)
print('Static checks passed:', ', '.join(modules))
