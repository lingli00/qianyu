# GitHub 发布约定

- 仓库只提交源码、文档、测试和文本 Manifest。
- `out/`、APK、签名、口令、账号 JSON、基础模板 APK 均被忽略。
- 不把 GitHub Token 写进源码、远程 URL、提交信息或 Issue。
- 发布前运行静态检查、UI 回归和签名 APK 检查。
- 版本标签使用 `v0.1.10` 形式；Release 附件使用 `qianyu-0.1.10.apk`。
- 后续上传前核对 `git status --short` 和实际 diff，不覆盖用户已有远端历史。
