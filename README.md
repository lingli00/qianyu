# 签屿

签屿是一款本地多平台签到助手。当前版本 **0.1.16**，安装包名为 **com.qianyu.sign**。

## 当前功能

- 小浣熊、WorkBuddy、Trae CN、MiniMax Code、百度搭子五个模块。
- 同模块多账号、单账号/全部签到、自动签到、暂停与失效提示。
- 积分余额、临期积分、积分流水、签到历史、热力图与日志。
- 首页「模块展示」可逐个显示或隐藏模块；隐藏只影响首页入口，不暂停签到或删除账号。
- 「接入新模块」开发入口和统一适配规范。
- 本地账号备份与恢复。备份含登录凭据，只应保存在可信位置。

智谱清言、TeleAgent 及此前废弃的码道、Qoder、Loomy、AStudio 入口已移除；旧备份中的这些账号会被跳过，不再产生失效报错。
百度搭子已恢复：使用百度网页登录态（BDUSS），支持每日签到、积分与临期读取。

## 从旧版迁移

新包名意味着系统会把它安装为新应用，账号数据库不会自动复制。请先保留旧版：

1. 在旧版「个人签到助手」中导出账号备份。
2. 安装签屿 0.1.16；它可以与旧版共存。
3. 在签屿首页点「一键导入账号」，选择旧版 JSON。
4. 核对账号、签到和统计后，再决定是否卸载旧版。

详见 [迁移说明](docs/MIGRATION.md)。

## 源码结构

```text
assets/www/       WebView 界面、样式和模块图标
res/mipmap/       启动图标
smali/            已审计的 Android 原生逻辑
tools/            可复现构建脚本
docs/             迁移与模块开发文档
tests/            静态回归检查
```

这是当前 APK 的可维护反编译源码工程，不是重新编排过的 Gradle 项目。基础 APK 仅作为二进制 XML/ZIP 模板，不提交到仓库；后续可在此基础上继续恢复完整 Java/Gradle 源码。

## 构建

依赖：Python 3、smali、zipalign、apksigner、aapt2 和 Android Platform `android.jar`。

```bash
export QY_BASE_APK=/path/to/original-base.apk
export ANDROID_JAR=/path/to/android.jar
python3 tests/static_checks.py
./tools/build.sh
```

签名时额外设置：

```bash
export QY_KEYSTORE=/path/to/release.keystore
export QY_KEY_ALIAS=your_alias
export QY_STORE_PASS='...'
export QY_KEY_PASS='...'
./tools/build.sh
```

密钥、口令、账号备份、构建产物均已在 `.gitignore` 中排除，不要提交到 GitHub。

## 发布前检查

- `node --check assets/www/app.js`
- `python3 tests/static_checks.py`
- smali 可重新汇编，APK v2/v3 签名验证通过
- `aapt2 dump badging` 显示 `com.qianyu.sign` / `0.1.16` / `10136`
- 模块隐藏持久化、全部隐藏空态、恢复全部显示、新模块入口正常
- 首页、统计、日志、账号详情和长账单无横向溢出或大片空白
- 旧版备份可导入，废弃模块账号被跳过

有 Playwright 环境时可运行界面回归：

```bash
NODE_PATH=/path/to/node_modules node tests/ui-smoke.mjs
NODE_PATH=/path/to/node_modules node tests/ui-advanced.mjs
```

供应商名称和图标归各自权利人所有。本项目仅用于管理用户自己的账号，不伪造签到成功或额度数据。
