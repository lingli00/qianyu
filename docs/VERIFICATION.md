# 1.1.10 验证记录

## 源码与构建

- 基线：本地最新版个人签到助手 v562；APK 中的 dex、app.js、app.css、index.html 与工作源码逐项一致。
- `python3 tests/static_checks.py`：通过。
- `smali a smali -o out/classes.dex`：通过。
- `aapt2 compile` / `aapt2 link`：通过；不再使用旧工程的手写损坏资源表。
- APK v2、v3 签名：通过。
- `zipalign -c 4`：通过。

## 包信息

```text
package: com.qianyu.sign
versionName: 1.1.10
versionCode: 10110
label: 签屿
launchable activity: com.codearts.xhx.MainActivity
icon: res/mipmap/ic_launcher.png
```

dex 内类命名空间保持 `com.codearts.xhx`，Manifest 使用绝对 Activity 类名，避免更换 applicationId 后启动失败。

## 自动化界面回归

`tests/ui-smoke.mjs` 已覆盖：

- 六个保留模块显示，百度搭子不存在。
- 模块管理弹层、两个模块隐藏、关闭后生效。
- 刷新后隐藏选择保持。
- 全部显示恢复。
- 全部隐藏后的空态与管理入口。
- 新模块开发页。
- 36 条长账单，无重复积分包区域、无横向溢出。
- 390px 与 360px 视口。
- 统计页账号列表、日志页操作入口。
- 浏览器 `pageerror` 为零。

详情页位移动画已关闭：该动画在 Chromium 合成层中会造成长账单绘制裁切，关闭后稳定帧显示完整。

## 本轮边界

- 未重新调用各供应商的真实签到接口，避免为用户账号产生额外领取或消耗。
- 新包名应用需在用户安装后做真机启动与旧备份导入确认。
- GitHub 凭据、仓库地址和发布操作尚未提供，本轮只整理本地源码与初始提交，不声称已经上传。
