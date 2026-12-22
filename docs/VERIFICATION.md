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
