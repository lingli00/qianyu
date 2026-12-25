"""合并签屿的 dex、Web 资源与 aapt2 标准资源模板。

base APK 只提供原始 ZIP 条目，不进 Git；AndroidManifest.xml、resources.arsc 和
launcher icon 均由 aapt2 从本仓库的文本 Manifest / res 目录生成。
"""
from pathlib import Path
import os
import zipfile

ROOT = Path(__file__).resolve().parents[1]
APP_PACKAGE = 'com.qianyu.sign'
APP_LABEL = '签屿'
APP_VERSION = '0.1.16'
APP_VERSION_CODE = 10136

BASE_APK = Path(os.environ.get('QY_BASE_APK', '/sdcard/Download/ob/original-base.apk'))
RESOURCE_TEMPLATE = ROOT / 'out/resource-template.apk'
OUT_APK = ROOT / f'out/qianyu-{APP_VERSION}-unsigned.apk'

REMOVE_ASSETS = {
    'assets/www/icons/huawei.png',
    'assets/www/icons/qoder.png',
    'assets/www/icons/loomy.png',
    'assets/www/icons/astudio.png',
    'assets/www/icons/zhipu.png',
    'assets/www/icons/teleagent.png',
    'META-INF/A.SF',
    'META-INF/A.RSA',
    'META-INF/MANIFEST.MF',
}


def main():
    required = [BASE_APK, RESOURCE_TEMPLATE, ROOT / 'out/classes.dex']
    for path in required:
        if not path.is_file():
            raise SystemExit(f'Missing build input: {path}')

    replacements = {
        'classes.dex': (ROOT / 'out/classes.dex').read_bytes(),
        'assets/www/app.js': (ROOT / 'assets/www/app.js').read_bytes(),
        'assets/www/app.css': (ROOT / 'assets/www/app.css').read_bytes(),
        'assets/www/index.html': (ROOT / 'assets/www/index.html').read_bytes(),
        'assets/www/icons/dumate.png': (ROOT / 'assets/www/icons/dumate.png').read_bytes(),
    }

    with zipfile.ZipFile(BASE_APK) as base, zipfile.ZipFile(RESOURCE_TEMPLATE) as template:
        icon_path = next(
            name for name in template.namelist()
            if name.startswith('res/') and name.endswith('/ic_launcher.png')
        )
        resource_entries = {'AndroidManifest.xml', 'resources.arsc', icon_path}
        OUT_APK.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(OUT_APK, 'w', allowZip64=True) as out:
            for info in base.infolist():
                name = info.filename
                if name in REMOVE_ASSETS or name in resource_entries or name == 'res/mipmap/ic_launcher.png':
                    continue
                data = replacements.get(name)
                if data is None:
                    data = base.read(name)
                # resources.arsc 由下面的模板单独写入；其余保持原压缩方式。
                out.writestr(name, data, compress_type=info.compress_type)

            for name in ('AndroidManifest.xml', 'resources.arsc', icon_path):
                info = template.getinfo(name)
                compress_type = zipfile.ZIP_STORED if name == 'resources.arsc' else info.compress_type
                out.writestr(name, template.read(name), compress_type=compress_type)

    with zipfile.ZipFile(OUT_APK) as built:
        bad = built.testzip()
        if bad:
            raise SystemExit(f'ZIP CRC verification failed: {bad}')
        names = set(built.namelist())
        if 'assets/www/icons/dumate.png' not in names:
            raise SystemExit('Dumate icon is missing from the package')
        for obsolete in ('assets/www/icons/zhipu.png', 'assets/www/icons/teleagent.png'):
            if obsolete in names:
                raise SystemExit(f'Obsolete module asset is still packaged: {obsolete}')
    print(f'Wrote {OUT_APK} ({OUT_APK.stat().st_size} bytes)')


if __name__ == '__main__':
    main()
