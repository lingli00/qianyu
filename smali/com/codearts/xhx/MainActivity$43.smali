.class Lcom/codearts/xhx/MainActivity$43;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->captureLoginNow(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$ck:Ljava/lang/String;

.field final synthetic val$providerId:Ljava/lang/String;

.field final synthetic val$reason:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2887
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$43;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$43;->val$providerId:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$43;->val$ck:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$43;->val$reason:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 2889
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$43;->val$providerId:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$43;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOf(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$8100(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2890
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$43;->val$providerId:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$43;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->statusOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$8200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2891
    if-eqz v0, :cond_37

    const-string v2, "ok"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_37

    .line 2897
    :cond_1b
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$43;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v2, 0x1

    # setter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$1402(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 2898
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$43;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$43;->val$providerId:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$43;->val$ck:Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v5, v0, v5

    aget-object v6, v0, v2

    if-nez v6, :cond_31

    const-string v0, ""

    goto :goto_33

    :cond_31
    aget-object v0, v0, v2

    :goto_33
    # invokes: Lcom/codearts/xhx/MainActivity;->saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v3, v4, v5, v0}, Lcom/codearts/xhx/MainActivity;->access$8300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2899
    return-void

    .line 2892
    :cond_37
    :goto_37
    const-string v0, "dumate"

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$43;->val$providerId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 2893
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$43;->val$ck:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->diag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5b

    :cond_48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2894
    :goto_5b
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$43;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u767b\u5f55\u6293\u53d6\uff1a\u6821\u9a8c\u672a\u901a\u8fc7\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$43;->val$reason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09\u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2895
    return-void
.end method
