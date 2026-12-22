.class Lcom/codearts/xhx/MainActivity$52;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->loadCurrent(ILcom/codearts/xhx/SignProviders$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$generation:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3397
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$52;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 3399
    const-string v1, ""

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v2, p0, Lcom/codearts/xhx/MainActivity$52;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-eqz v0, :cond_77

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->startedRun:I
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$10200(Lcom/codearts/xhx/MainActivity;)I

    move-result v0

    iget v2, p0, Lcom/codearts/xhx/MainActivity$52;->val$generation:I

    if-ne v0, v2, :cond_17

    goto :goto_77

    .line 3400
    :cond_17
    nop

    .line 3401
    :try_start_18
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_21

    goto :goto_2e

    :cond_21
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_2b} :catch_2d

    move-object v1, v0

    goto :goto_2e

    :catch_2d
    move-exception v0

    .line 3402
    :goto_2e
    invoke-static {v1}, Lcom/codearts/xhx/LoginFailure;->byUrl(Ljava/lang/String;)Z

    move-result v0

    .line 3403
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5c0f\u6d63\u718a\uff1a\u9875\u9762 18s \u672a\u5c31\u7eea\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_47

    const-string v1, "\u65e0\u5730\u5740"

    :cond_47
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\uff09"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v2, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 3404
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v2, 0x1

    # setter for: Lcom/codearts/xhx/MainActivity;->finishing:Z
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$10302(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 3405
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v4, p0, Lcom/codearts/xhx/MainActivity$52;->val$generation:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$52;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->curBefore:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$9200(Lcom/codearts/xhx/MainActivity;)I

    move-result v6

    .line 3406
    if-eqz v0, :cond_6d

    const-string v0, "\u767b\u5f55\u5df2\u5931\u6548"

    goto :goto_6f

    :cond_6d
    const-string v0, "\u7b7e\u5230\u5931\u8d25\uff08\u9875\u9762\u52a0\u8f7d\u8d85\u65f6\uff09"

    :goto_6f
    move-object v8, v0

    .line 3405
    const-string v5, "fail"

    const/4 v7, -0x1

    # invokes: Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V
    invoke-static/range {v3 .. v8}, Lcom/codearts/xhx/MainActivity;->access$10000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;IILjava/lang/String;)V

    .line 3407
    return-void

    .line 3399
    :cond_77
    :goto_77
    return-void
.end method
