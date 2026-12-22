.class Lcom/codearts/xhx/MainActivity$38;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$ck:Ljava/lang/String;

.field final synthetic val$n:I

.field final synthetic val$providerId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2722
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$38;->val$providerId:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$38;->val$ck:Ljava/lang/String;

    iput p4, p0, Lcom/codearts/xhx/MainActivity$38;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 2724
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$38;->val$providerId:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$38;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOf(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$8100(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2725
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$38;->val$providerId:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$38;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->statusOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$8200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2726
    const-string v2, ""

    if-eqz v0, :cond_32

    const-string v3, "ok"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto :goto_32

    .line 2739
    :cond_1d
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$38;->val$providerId:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$38;->val$ck:Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v5, v0, v5

    const/4 v6, 0x1

    aget-object v7, v0, v6

    if-nez v7, :cond_2c

    goto :goto_2e

    :cond_2c
    aget-object v2, v0, v6

    :goto_2e
    # invokes: Lcom/codearts/xhx/MainActivity;->saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v3, v4, v5, v2}, Lcom/codearts/xhx/MainActivity;->access$8300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2740
    return-void

    .line 2727
    :cond_32
    :goto_32
    iget v0, p0, Lcom/codearts/xhx/MainActivity$38;->val$n:I

    const/16 v3, 0xc8

    if-le v0, v3, :cond_67

    .line 2728
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$38;->val$providerId:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u767b\u5f55\u6001\u6821\u9a8c\u672a\u901a\u8fc7\uff08status="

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

    .line 2729
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$38$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$38$1;-><init>(Lcom/codearts/xhx/MainActivity$38;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2732
    return-void

    .line 2734
    :cond_67
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$38$2;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$38$2;-><init>(Lcom/codearts/xhx/MainActivity$38;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2737
    return-void
.end method
