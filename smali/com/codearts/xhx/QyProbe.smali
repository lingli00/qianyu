.class public Lcom/codearts/xhx/QyProbe;
.super Landroid/app/Application;

# 诊断用 Application：启动写标记文件，崩溃时把堆栈写入 Download 并复制到剪贴板。
# 不参与签到/网络逻辑，定位完成后整类删除。

.field private static volatile ctx:Landroid/content/Context;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public onCreate()V
    .registers 3

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    invoke-virtual {p0}, Lcom/codearts/xhx/QyProbe;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/QyProbe;->ctx:Landroid/content/Context;

    # 默认关闭：只有用户在「管理」里手动打开诊断才启用
    const-string v1, "qy_probe"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "diag_on"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :diag_off_return

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/QyProbe$1;

    invoke-direct {v1, v0}, Lcom/codearts/xhx/QyProbe$1;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    const-string v0, "boot 10115\n"

    const-string v1, "qianyu-boot.txt"

    invoke-static {v0, v1}, Lcom/codearts/xhx/QyProbe;->dump(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "\u7b7e\u5c7f\u8bca\u65ad\u5df2\u542f\u52a8"

    invoke-static {v0}, Lcom/codearts/xhx/QyProbe;->toast(Ljava/lang/String;)V

    :diag_off_return
    return-void
.end method

.method public static dump(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    :try_start_0
    sget-object v0, Lcom/codearts/xhx/QyProbe;->ctx:Landroid/content/Context;

    if-eqz v0, :try_end_0

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "_display_name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "mime_type"

    const-string v3, "text/plain"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "relative_path"

    const-string v3, "Download"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :no_uri_10116

    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2

    if-eqz v2, :no_stream_10116

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :no_uri_10116
    :no_stream_10116
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static toast(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    sget-object v0, Lcom/codearts/xhx/QyProbe;->ctx:Landroid/content/Context;

    if-eqz v0, :try_end_0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static clip(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    sget-object v0, Lcom/codearts/xhx/QyProbe;->ctx:Landroid/content/Context;

    if-eqz v0, :try_end_0

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :try_end_0

    const-string v1, "qianyu-diag"

    invoke-static {v1, p0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
