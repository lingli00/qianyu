.class Lcom/codearts/xhx/MainActivity$31$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$31;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$31;

.field final synthetic val$cred:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$31;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2534
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$uid:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$cred:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 2536
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$uid:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$name:Ljava/lang/String;

    const-string v2, "minimax"

    # invokes: Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v0, v1}, Lcom/codearts/xhx/MainActivity;->access$7600(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2537
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$cred:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginOk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v2, v0, v3}, Lcom/codearts/xhx/MainActivity;->access$7000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2538
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiniMax \u767b\u5f55\u6210\u529f: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " uid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$uid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/codearts/xhx/MainActivity;->access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2539
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$cred:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$uid:Ljava/lang/String;

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$name:Ljava/lang/String;

    const-string v6, "verified"

    # invokes: Lcom/codearts/xhx/MainActivity;->upsertMiniMax(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v3, v4, v5, v6}, Lcom/codearts/xhx/MainActivity;->access$7700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2540
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->endLogin()V
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$400(Lcom/codearts/xhx/MainActivity;)V

    .line 2541
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8d26\u53f7\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2542
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_75
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 2543
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v3, v3, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3, v1}, Lcom/codearts/xhx/MainActivity;->access$100(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$31$5;->val$uid:Ljava/lang/String;

    const/4 v4, 0x2

    aget-object v4, v1, v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a2

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$5;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOne([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$7200(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    goto :goto_a3

    .line 2544
    :cond_a2
    goto :goto_75

    .line 2545
    :cond_a3
    :goto_a3
    return-void
.end method
