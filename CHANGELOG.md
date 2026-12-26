# 更新记录

## 0.1.19（versionCode 10139）

- 修复 `parseTime` 日期格式顺序：`yyyy-MM-dd HH:mm` 排在带秒格式前，WorkBuddy 的 expireAtMillis 会被截掉秒。
- 修复停用模块时 `effectiveTotals()` 取错字段（`points`/`account` → 应为 `quantity`/`key`）导致顶部临期汇总变成 0。

## 0.1.18（versionCode 10138）

- 修复 Trae CN / MiniMax 临期积分读取结果为 0：`loadAccountBody` 的 `applyOf` 返回新对象，原来只给 `windowCheck`，最终返回的还是没有任何过期字段的原对象；现在把返回对象接回。

## 0.1.17（versionCode 10137）

- 修复百度搭子 Provider 未调用 `SignProviders.register` 的问题：覆盖安装/重启后 `dedupeAccounts()` 把百度搭子账号当作未注册模块丢弃，登录状态因此丢失。
- 百度搭子 Provider 现在和其余模块一样在启动时注册，账号与登录态可在覆盖安装后保留。

## 0.1.16（versionCode 10136）

- 百度搭子等多账号登录前统一清空 WebView cookie 与 WebStorage，修复添加第二个账号时仍默认使用第一个账号的问题；账号 cookie 继续按账号独立保存，模块间不再复用登录会话。

## 0.1.15（versionCode 10135）

- 百度搭子登录入口改为直接打开 `https://login.bce.baidu.com/?from=oa_dumate&redirect=https%3A%2F%2Fconsole.bce.baidu.com%2F`（`DumateProvider.LOGIN_URL`），不再打开没有登录入口的 `dumate.baidu.com` 首页。

## 0.1.14（versionCode 10134）

- 修复 `startAll` 两个分支判断写反的问题：全部签到/模块签到把**已启用模块跳过**、只处理已停用模块，队列始终为空，于是反复提示“没有待签到账号”。
- 同时保留 0.1.13 的修复：`doneToday` 只认 `done_<今天>_<账号键>`，不再把昨日 `claimed` 算作今天已签。

## 0.1.13（versionCode 10133）

- 修复跨天后“无待签账号”误判：`doneToday` 之前把昨日的 `status=claimed` 也算作今天已签，导致首页/模块页显示全部已签并跳过自动签到；现在只认 `done_<今天>_<账号键>`。
- 保留原生 `startAll` 的同一判定，界面与队列不再矛盾。

## 0.1.12（versionCode 10132）

- 修复删除智谱清言/TeleAgent 统计规格后 `StatsRepository.<clinit>` 的寄存器类型冲突：移除 zhipu 规格时，后续 loomy 规格依赖的 `v5=0` 丢失，ART 校验报 `String` vs `Integer`，启动即 `VerifyError`。
- 现已在 loomy 规格前显式补回 `const/4 v5, 0x0`，其余构造参数保持不变。

## 0.1.11（versionCode 10131）

- 删除智谱清言、TeleAgent 两个签到模块：首页卡片、模块管理、登录入口、图标、原生 Provider 与全部分发/统计分支均已移除。
- 恢复百度搭子模块：模块图标取自本机百度搭子 APK，使用百度网页登录态（BDUSS）签到，支持积分、流水/签到记录与临期读取。
- 旧数据中的 zhipu / teleagent 账号会在启动时按“未知 Provider”清理，不再参与签到与统计。
- 模块数由 6 个调整为 5 个；百度搭子模块可隐藏、可停用，也可继续添加多账号。

## 0.1.10 hotfix10（versionCode 10130）

- 修复“只有手动签到日志”：自动签到在网页加载前就执行，`onLog` 推送丢失，而原生日志只在首次迁移时导入一次。现在每次 data 加载都按内容去重合并原生日志。
- 日志列表不再过滤“启动自动签到”标记，自动签到那一轮的开头、每个账号结果、完成行都能看到。

## 0.1.10 hotfix9（versionCode 10129）

- 修复“账号页显示待签到、点签到却提示没有待签到账号”：不再在网页层把 doneToday 清零，签到状态一律以原生 done_ 为准。
- 自动签到触发条件改为“原生确实有未签账号”，同一天只触发一次。
- 状态栏透明主题（10128 引入）继续生效。

## 0.1.10 hotfix8（versionCode 10128）

- 自动签到改为网页层触发：当天首次打开、有未签账号且开启自动签到时自动发起一次，不再依赖原生启动时机（旧版“没有执行的模块”即此问题）。
- 状态栏改为透明并让内容延伸到状态栏下方（自定义 QyAppTheme），消除打孔屏状态栏区域的系统遮罩阴影。
- 原生代码保持 10124 已验证版本不变。

## 0.1.10 hotfix7（versionCode 10126）

- 跨天自动刷新：新增 `refreshDay()`，onCreate 与每次 onResume 比较 `ui_day`，换日立刻重算完成态、推送界面并重新探活，不再等约 4 秒。
- 换日且开启自动签到时立刻补跑一轮，无需手动点「补签」。
- 空队列提示改为「账号状态正在刷新，请稍后再试」，不再误报“已签/已暂停”。
- 恢复码道 Qoder 模块（注册、登录入口、模块卡）。

## 0.1.10 hotfix6（versionCode 10121）

- 修复返回键失效：重建清单时丢了 `enableOnBackInvokedCallback="false"`，Android 15/16 改用预测返回直接结束 Activity；已恢复，返回按页面层级逐级退出。
- 管理与「模块」合并为一行：同一行内「隐藏/显示」+「启用/停用」，不再上下两段。

## 0.1.10 hotfix5（versionCode 10120）

- 「管理」重构：模块展示 / 模块停用 / 应用（诊断、开源地址、版本）三段。
- 新增诊断日志开关，默认关闭；关闭时不再安装崩溃处理、不写文件、不写剪贴板。
- 新增模块停用：停用后不参与签到、不计入统计与到期合计、不产生任何提示；管理页与首页都有明确状态。
- 预留开源项目地址入口（复制链接）。

## 0.1.10 hotfix4（versionCode 10119）

- 修复导入崩溃：`importBackup` 改为 public 后，类内调用仍是 `invoke-direct`，运行期抛 IncompatibleClassChangeError。
- 新增 `tests/smali_invoke_checks.py`：校验 invoke-direct/virtual/static 与目标访问标志一致，已接入构建。
- 导入完成后主动刷新界面；新增「用签屿打开备份 JSON」入口（ACTION_VIEW / ACTION_SEND）。

## 0.1.10 hotfix3（versionCode 10117）

- 修复 10116 的 VerifyError：`probeOneSyncCore` 里把账号键寄存器 `v0` 覆盖成 `Editor`，合并点之后仍按 String 使用被 ART 拒绝；现改为只读 `v0`。
- 诊断版附带启动标记与崩溃落盘（MediaStore 写入 Download）。

## 0.1.10 hotfix2（versionCode 10113）

- 修复 10112 在 `dispatchCurrent` 里 `range` 越界（声明 12 个寄存器却编码 v12–v15），类加载即 VerifyError、打开闪退的问题。
- 新增 `tests/dex_verify_scan.py`：构建期逐方法校验寄存器下标与 range 宽度，同类问题以后直接构建失败。

## 0.1.10 hotfix（versionCode 10112）

- 修复 `dispatchCurrent` 提前完成分支调用 `completeCurrent` 时 range 少一个寄存器参数，导致自动签到启动闪退的问题。

## 0.1.10（versionCode 10111）

- 修复单账号、自动签到和实际派发前的完成标记检查，避免重复领取；MainActivity 改为单实例。
- 小浣熊探活同步当天 claimed 状态，非明确成功响应不再直接记为成功。
- 历史按账号+日期幂等保存并携带 provider:uid，旧重复记录显示时合并；earned 不再重复累计。
- 模块页签到只签当前模块，顶栏按钮正确携带账号/模块参数。
- 重做模块开关、长文本截断、小屏布局与 Tab 动画；减少动效模式下直接到位。
- 修复弹层返回、异常标注切换、账单重复请求与超时/解析失败状态。

## 1.1.10（versionCode 10110）

- 应用更名为「签屿」，包名改为 `com.qianyu.sign`，启用新图标。
- 新增首页模块展示管理，选择保存在本机，隐藏不影响账号和自动签到。
- 删除百度搭子模块、桌面登录入口及旧图标；旧备份中的废弃账号自动跳过。
- 增加「接入新模块」开发入口与统一适配文档。
- 账号详情仅保留临期积分和积分流水，移除重复积分包区域。
- 修复长账单卡片在 Android WebView 中可能出现的大片空白，去掉会导致详情列表绘制裁切的位移动画，优化小屏布局、弹层滚动和触控目标。
- 备份标识改为 `qianyu-assistant`，默认导出文件名改为「签屿-账号备份-日期.json」。
