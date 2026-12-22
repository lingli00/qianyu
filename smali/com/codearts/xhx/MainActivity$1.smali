.class Lcom/codearts/xhx/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/RenewContract$RenewListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2

    .line 169
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRenewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 171
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 172
    :try_start_7
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 173
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3, v2}, Lcom/codearts/xhx/MainActivity;->access$100(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_53

    const/4 v3, 0x1

    aget-object v4, v2, v3

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_53

    .line 174
    aput-object p3, v2, v3

    .line 175
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->saveAccounts()V
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$200(Lcom/codearts/xhx/MainActivity;)V

    .line 176
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u767b\u5f55\u6001\u5df2\u81ea\u52a8\u7eed\u671f\uff08\u5df2\u56de\u5199\u8be5\u8d26\u53f7\uff09"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {p2, p1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 177
    monitor-exit v0

    return-void

    .line 179
    :cond_53
    goto :goto_11

    .line 180
    :cond_54
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$1;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u7eed\u671f\u56de\u5199\u672a\u547d\u4e2d\u8d26\u53f7\uff08\u5df2\u5ffd\u7565\uff0c\u4e0d\u4e71\u5199\uff09"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {p2, p1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 181
    monitor-exit v0

    .line 182
    return-void

    .line 181
    :catchall_6e
    move-exception p1

    monitor-exit v0
    :try_end_70
    .catchall {:try_start_7 .. :try_end_70} :catchall_6e

    throw p1
.end method
