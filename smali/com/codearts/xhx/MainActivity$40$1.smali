.class Lcom/codearts/xhx/MainActivity$40$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$40;

.field final synthetic val$probeKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$40;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2792
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$40$1;->val$probeKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2795
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 2796
    :try_start_9
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40$1;->val$probeKey:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 2797
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_79

    .line 2798
    if-eqz v1, :cond_1f

    .line 2799
    :try_start_16
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOneSync([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$2400(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_1d} :catch_1e

    goto :goto_1f

    :catch_1e
    move-exception v0

    .line 2801
    :cond_1f
    :goto_1f
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$40$1$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$40$1$1;-><init>(Lcom/codearts/xhx/MainActivity$40$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2802
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u767b\u5f55\u540e\u5373\u65f6\u63a2\u6d3b\u5b8c\u6210\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40$1;->val$probeKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u72b6\u6001="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40$1;->this$1:Lcom/codearts/xhx/MainActivity$40;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$2000(Lcom/codearts/xhx/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "status_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$40$1;->val$probeKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2803
    return-void

    .line 2797
    :catchall_79
    move-exception v1

    :try_start_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_79

    throw v1
.end method
