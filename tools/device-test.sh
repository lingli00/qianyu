#!/system/bin/sh
set -x
PKG=com.qianyu.sign
APK=/sdcard/Download/qianyu-0.1.11.apk
JSON=/sdcard/Download/dumate-import.json
mkdir -p /data/data/$PKG/files
cp "$JSON" /data/data/$PKG/files/dumate-import.json
OWNER=$(stat -c '%u:%g' /data/data/$PKG)
chown "$OWNER" /data/data/$PKG/files/dumate-import.json
chmod 600 /data/data/$PKG/files/dumate-import.json
pm install -r "$APK" || cmd package install -r "$APK"
dumpsys package $PKG | grep -E 'versionName|versionCode'
am force-stop $PKG
am start -a android.intent.action.VIEW -d file:///data/data/$PKG/files/dumate-import.json -n $PKG/com.codearts.xhx.MainActivity
sleep 12
dumpsys activity activities | grep -E 'mResumedActivity|topResumedActivity' | head
logcat -d -t 300 | grep -E '签屿|dumate|百度|AndroidRuntime|FATAL' | tail -80
screencap -p /sdcard/Download/qianyu-0.1.11-screen.png
