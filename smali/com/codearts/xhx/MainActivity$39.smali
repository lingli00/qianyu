.class Lcom/codearts/xhx/MainActivity$39;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->addTokenAccount(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$providerId:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2750
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$39;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$39;->val$token:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$39;->val$providerId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 2752
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$39;->val$token:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/QoderProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2753
    const-string v1, ""

    if-nez v0, :cond_56

    .line 2754
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    if-nez v0, :cond_10

    move-object v0, v1

    goto :goto_12

    :cond_10
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 2755
    :goto_12
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$39;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$39;->val$providerId:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u51ed\u636e\u6821\u9a8c\u672a\u901a\u8fc7"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_29

    move-object v5, v1

    goto :goto_3c

    :cond_29
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_3c
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v2, v3, v1, v4}, Lcom/codearts/xhx/MainActivity;->access$7800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2756
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$39;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$39$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$39$1;-><init>(Lcom/codearts/xhx/MainActivity$39;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2759
    return-void

    .line 2761
    :cond_56
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$39;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$39;->val$providerId:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$39;->val$token:Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v5, v0, v5

    const/4 v6, 0x1

    aget-object v7, v0, v6

    if-nez v7, :cond_65

    goto :goto_67

    :cond_65
    aget-object v1, v0, v6

    :goto_67
    # invokes: Lcom/codearts/xhx/MainActivity;->saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v2, v3, v4, v5, v1}, Lcom/codearts/xhx/MainActivity;->access$8300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2762
    return-void
.end method
