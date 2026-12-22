.class Lcom/codearts/xhx/MainActivity$28;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->webDumateCheckin()[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$finalUrl:[Ljava/lang/String;

.field final synthetic val$lock:Ljava/lang/Object;

.field final synthetic val$out:[Ljava/lang/String;

.field final synthetic val$settle:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/Object;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2302
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$28;->val$finalUrl:[Ljava/lang/String;

    iput-object p5, p0, Lcom/codearts/xhx/MainActivity$28;->val$settle:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2304
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_23

    .line 2305
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v4, "fail"

    aput-object v4, v3, v2

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v3, "\u7f51\u9875\u7b7e\u5230\u4e0d\u53ef\u7528\uff08WebView \u672a\u5c31\u7eea\uff09"

    aput-object v3, v2, v1

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    .line 2306
    return-void

    .line 2305
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_d .. :try_end_22} :catchall_20

    throw v1

    .line 2309
    :cond_23
    :try_start_23
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v3, Lcom/codearts/xhx/MainActivity$28$1;

    invoke-direct {v3, p0}, Lcom/codearts/xhx/MainActivity$28$1;-><init>(Lcom/codearts/xhx/MainActivity$28;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 2316
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v3, "https://console.bce.baidu.com/"

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_3c} :catch_4e

    .line 2320
    nop

    .line 2321
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$28$2;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$28$2;-><init>(Lcom/codearts/xhx/MainActivity$28;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2358
    return-void

    .line 2317
    :catch_4e
    move-exception v0

    .line 2318
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_52
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v4, "fail"

    aput-object v4, v3, v2

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v3, "\u7f51\u9875\u7b7e\u5230\u4e0d\u53ef\u7528\uff08\u52a0\u8f7d\u5931\u8d25\uff09"

    aput-object v3, v2, v1

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    .line 2319
    return-void

    .line 2318
    :catchall_65
    move-exception v1

    monitor-exit v0
    :try_end_67
    .catchall {:try_start_52 .. :try_end_67} :catchall_65

    throw v1
.end method
