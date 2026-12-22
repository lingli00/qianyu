.class Lcom/codearts/xhx/MainActivity$28$2$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$28$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$28$2;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$28$2;)V
    .registers 2

    .line 2329
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2332
    :try_start_0
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v1, "window.__x"

    new-instance v2, Lcom/codearts/xhx/MainActivity$28$2$1$1;

    invoke-direct {v2, p0}, Lcom/codearts/xhx/MainActivity$28$2$1$1;-><init>(Lcom/codearts/xhx/MainActivity$28$2$1;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    .line 2353
    goto :goto_55

    .line 2348
    :catch_15
    move-exception v0

    .line 2349
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    .line 2350
    :try_start_1d
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-eqz v1, :cond_36

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4b

    :cond_36
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v3, "fail"

    aput-object v3, v1, v2

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "\u7f51\u9875\u7b7e\u5230\u4e0d\u53ef\u7528\uff08\u811a\u672c\u6267\u884c\u5931\u8d25\uff09"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 2351
    :cond_4b
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 2352
    monitor-exit v0

    .line 2354
    :goto_55
    return-void

    .line 2352
    :catchall_56
    move-exception v1

    monitor-exit v0
    :try_end_58
    .catchall {:try_start_1d .. :try_end_58} :catchall_56

    throw v1
.end method
