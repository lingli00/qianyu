.class Lcom/codearts/xhx/MainActivity$44;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->pullCookieNow(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$ck:Ljava/lang/String;

.field final synthetic val$providerId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2912
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 2914
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOf(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$8100(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2915
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->statusOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$8200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2916
    const-string v2, ""

    if-eqz v0, :cond_37

    const-string v3, "ok"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto :goto_37

    .line 2926
    :cond_1d
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v3, 0x1

    # setter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v1, v3}, Lcom/codearts/xhx/MainActivity;->access$1402(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 2927
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    const/4 v6, 0x0

    aget-object v6, v0, v6

    aget-object v7, v0, v3

    if-nez v7, :cond_31

    goto :goto_33

    :cond_31
    aget-object v2, v0, v3

    :goto_33
    # invokes: Lcom/codearts/xhx/MainActivity;->saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v4, v5, v6, v2}, Lcom/codearts/xhx/MainActivity;->access$8300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2928
    return-void

    .line 2917
    :cond_37
    :goto_37
    const-string v0, "trae-cn"

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 2918
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/TraeProvider;->diag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4e

    :cond_48
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->diag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2919
    :goto_4e
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u63d0\u53d6\u5931\u8d25\u8bca\u65ad\uff08"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\uff09\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u00b7 cookie\u952e="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$44;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->cookieKeys(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v4}, Lcom/codearts/xhx/MainActivity;->access$8400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V
    invoke-static {v3, v0}, Lcom/codearts/xhx/MainActivity;->access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2920
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$44;->val$providerId:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u767b\u5f55\u6001\u672a\u901a\u8fc7\u6821\u9a8c\uff08status="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\uff09"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v3, v2, v1}, Lcom/codearts/xhx/MainActivity;->access$7800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2921
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$44$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$44$1;-><init>(Lcom/codearts/xhx/MainActivity$44;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2924
    return-void
.end method
