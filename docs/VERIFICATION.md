# 0.1.19 验证记录（离线部分）

## 0.1.19 真机实测（2026-12-26 20:50）——原签名丢失后重签恢复

- 原 `xhxfix.keystore` 已丢失；生成新 keystore `/root/workspace/qianyu-keystore/qianyu-release.keystore`（alias qianyu）签 0.1.19（10139）。
- 用 MT 将 `/data/data/com.qianyu.sign` 压成 178 项 / 1.77M 的完整备份 `/sdcard/com.qianyu.sign.zip`，并备份 `/data/misc/keystore`（含 xhx_cred_v1）；备份复制到 `/root/workspace/qianyu-appdata-backup-20261226.zip`（SHA256 b9330a34…）。
- `pm uninstall com.qianyu.sign` → MT 安装新签名 0.1.19 → 恢复 `/data/data/com.qianyu.sign`（uid 10443→10447）与 keystore DB（xhx_cred_v1 namespace 10443→10447）→ 打开 app。
- 恢复结果：13 个账号、今日已签 13/13、5 个有账号模块；`accts` 与卸载前逐字节一致；`xhx.xml` sha 9b5f9c25…→ 恢复后一致。
- 0.1.19 刷新后 stats：24h 185、3天 264、7天 6999；WorkBuddy 10 条 expireAtMillis 的秒截断已修（bad 0，原 12）。
- 停用 Trae CN 实测：顶部 7天 6999→5499、总积分 126658→117453、今日已签 13/13→10/13、有账号模块 5→4；重新启用后恢复 6999/126658/13/13/5。

## 0.1.19 真机实测（2026-12-26 19:30）

- 后台屏 MT管理器 + 系统安装器覆盖安装 0.1.19（10139），页脚确认 `签屿 0.1.19`。
- 修复前（0.1.17 的 stats_accounts）：Trae CN 3 个账号、MiniMax 3 个账号 expiry24h/3d/7d 全 0、expiryItems 0。
- 修复后“到期明细”：Trae CN 3 个账号各 `7天内 500`；MiniMax 3 个账号 `7天内 800/400/400`；顶部合计 `24h 200 · 3天 514 · 7天 7255`。
- `stats_accounts`（19:31）：Trae 三个账号 expiry7d=500，expiryItems 各 1 条 `每月登录赠送` 500 分，`expireAt 2026-12-31 23:59`；MiniMax expiry7d=800/400/400，items 为 `签到赠送` 400，`expireAt 2027-01-01/01-02 00:00`。

## 模块变更

- 智谱清言、TeleAgent 的 UI 注册、图标、Provider 类、签到/探活/统计/登录/备份分发分支已全部删除。
- 百度搭子恢复为第五个模块，使用百度网页登录态（BDUSS + bce-session）；图标取自本机百度搭子 APK 的启动图标。
- 旧数据中的 zhipu / teleagent 账号会因 Provider 未注册而在启动去重时被清理。

## 已完成的检查

- `python3 tests/static_checks.py`：通过，模块顺序为 xhx / workbuddy / trae-cn / minimax / dumate。
- `smali a smali -o out/classes.dex`：通过；`tests/smali_invoke_checks.py` 与 `tests/dex_verify_scan.py` 通过。
- `classes.dex` 中已无 `ZhipuProvider`、`TeleAgentProvider`、`chatglm.cn`、`teleai.com.cn`。
- `NODE_PATH=/root/tools/pw/node_modules node tests/ui-smoke.mjs`：通过。
- `NODE_PATH=/root/tools/pw/node_modules node tests/ui-advanced.mjs`：通过。
- `NODE_PATH=/root/tools/pw/node_modules node tests/ui-dumate.mjs`：通过（百度搭子模块卡、图标、16620 积分、账号行和今日已签状态）。
- 使用本机百度搭子登录 Cookie 实测：`GET /api/dumate/user/info`、`GET /api/dumate/points/loginBonusInfo`、带 csrftoken 的 `POST /api/dumate/points/loginBonus` 均返回 `code:0`，签到返回 `result:true`。
- APK：`0.1.19` / `10139`，v2/v3 签名通过，包内只有 dumate.png，无 zhipu/teleagent 图标或字符串。
- 0.1.11 真机闪退定位：`StatsRepository.<clinit>` 在删除 zhipu 规格后，后续 loomy 规格缺失 `v5=0`，ART 报 `String` vs `Integer` 的 VerifyError；已在 loomy 规格前补回 `const/4 v5, 0x0`。

## 0.1.19 真机实测（2026-12-25 10:24）

- 在 DSH 后台屏内用 MT管理器 + 系统软件包安装程序覆盖安装 0.1.19（10139），未切到用户前台。
- 安装后首页显示 `11 / 11`、四个业务模块均 `100%`，界面底部版本为 `签屿 0.1.19`。
- 日志逐条可见 10 个原未签账号成功：商汤小浣熊 2、WorkBuddy 2、Trae CN 3、MiniMax Code 3；加上此前已签的 1 个，共 11/11。
- 0.1.13 的对照：首页为 `1 / 11` 且点“补签 10 个”弹出“没有待签到账号”，确认是 `startAll` 两个过滤器写反。
- 百度搭子模块卡与图标正常显示（当前 0 个账号；其接口此前已用本机 cookie 实测签到返回 `result:true`）。
- 全程使用后台屏，未占用用户前台。

---

# 0.1.10 验证记录

## 原生与包信息

- `python3 tests/static_checks.py`：通过。
- `smali a smali -o out/classes.dex`：通过，无寄存器或方法签名错误。
- 最终 dex 反编译确认：
  - `startModule(provider)` 只过滤当前模块账号；空 provider 仍为全部签到。
  - `startOne` 与 `dispatchCurrent` 在实际执行前检查当天 `done_`。
  - 小浣熊探活到 `claimed` 时补齐当天 `done_`。
  - `onBridgeResult` 仅在明确成功载荷时记 success，HTTP 200 本身不再算成功。
  - 历史新增第六列账号键 `provider:uid`，重复成功/同状态不再追加。
- AndroidManifest：`com.qianyu.sign`、`0.1.10`、`10111`、`singleTask`。
- 新包名继续使用绝对 Activity 类名，避免启动找不到 dex 类。

## 界面回归

`tests/ui-smoke.mjs` 与 `tests/ui-advanced.mjs` 均通过：

- 模块显示/隐藏、全部隐藏、全部恢复和选择持久化。
- 模块级签到 provider 参数、账号 key 参数和已完成禁用状态。
- 重复历史合并，成功 > 已领 > 失败；同名不同 provider 的账号不串历史。
- 账单进入只请求一次；缓存重绘、解析失败、乱序响应、手动重试均正常。
- 暂停账号不误报“全部已签”。
- 弹层 Escape/Android back、焦点恢复、aria-hidden 状态正确。
- 390px 正常动画和减少动效立即到位。
- 320px 长账号名、160 字 UID、18 位余额、长来源/积分包/WorkBuddy 任务均无横向溢出或文字按钮重叠。
- 统计、日志、长账单、空态和新模块入口正常。
- 浏览器 `pageerror` 为零。

## 构建产物

- `aapt2 compile` / `aapt2 link`：标准资源构建通过。
- `aapt2 dump badging`：包名、版本、应用名和图标正确。
- `zipalign -c 4`：通过。
- APK v2/v3 签名：通过。
- 源码包仅含 Git 跟踪文件，不含账号、密钥、APK 或构建临时文件。

## 边界

- Hotfix 10113：`tests/dex_verify_scan.py` 对 10112 的 dex 复现出 `dispatchCurrent` 的 v12–v15 越界（VerifyError 根因），对 10113 的 dex 校验通过；该检查已加入 `tools/build.sh`。
- Hotfix 10112：已修正 `dispatchCurrent` 调用 `completeCurrent` 的 range 参数个数，并用 smali 重新汇编及反编译复核调用点。
- 本轮未重新调用各供应商真实签到接口，避免给用户账号造成额外领取或消耗。
- 真机启动、覆盖升级和旧备份导入仍需用户确认；浏览器/反编译结果不等同于所有厂商 WebView 的保证。
- GitHub 仓库与凭据尚未提供，本轮仍只做本地提交和产物整理，未上传。
