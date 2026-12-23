#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

: "${QY_BASE_APK:=/sdcard/Download/ob/original-base.apk}"
export QY_BASE_APK
VERSION="$(tr -d '[:space:]' < VERSION)"

if [[ -z "${ANDROID_JAR:-}" ]]; then
  for candidate in \
    "${ANDROID_HOME:-}/platforms/android-36/android.jar" \
    "${ANDROID_HOME:-}/platforms/android-35/android.jar" \
    /usr/lib/android-sdk/platforms/android-23/android.jar; do
    if [[ -f "$candidate" ]]; then ANDROID_JAR="$candidate"; break; fi
  done
fi
: "${ANDROID_JAR:?set ANDROID_JAR to an Android platform android.jar}"

: "${AAPT2:=aapt2}"

export AAPT2
mkdir -p out
python3 tests/static_checks.py
python3 tests/smali_invoke_checks.py
smali a smali -o out/classes.dex
# 指令级校验：寄存器越界会在真机类加载时 VerifyError 闪退，构建期必须拦住
python3 tests/dex_verify_scan.py out/classes.dex
"$AAPT2" compile --dir res -o out/compiled-res.zip
"$AAPT2" link \
  -I "$ANDROID_JAR" \
  --manifest AndroidManifest.xml \
  --min-sdk-version 24 \
  --target-sdk-version 34 \
  --version-code 10126 \
  --version-name "$VERSION" \
  -o out/resource-template.apk \
  out/compiled-res.zip
python3 tools/build_apk.py

UNSIGNED="$ROOT/out/qianyu-$VERSION-unsigned.apk"
ALIGNED="$ROOT/out/qianyu-$VERSION-aligned.apk"
FINAL="$ROOT/out/qianyu-$VERSION.apk"
rm -f "$ALIGNED" "$FINAL" "$FINAL.idsig"
zipalign -p -f 4 "$UNSIGNED" "$ALIGNED"

if [[ -n "${QY_KEYSTORE:-}" ]]; then
  : "${QY_KEY_ALIAS:?set QY_KEY_ALIAS}"
  : "${QY_STORE_PASS:?set QY_STORE_PASS}"
  : "${QY_KEY_PASS:=$QY_STORE_PASS}"
  apksigner sign \
    --ks "$QY_KEYSTORE" \
    --ks-key-alias "$QY_KEY_ALIAS" \
    --ks-pass "pass:$QY_STORE_PASS" \
    --key-pass "pass:$QY_KEY_PASS" \
    --out "$FINAL" "$ALIGNED"
  apksigner verify --verbose "$FINAL"
  echo "Signed APK: $FINAL"
else
  echo "Unsigned aligned APK: $ALIGNED"
fi
