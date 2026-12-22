.class Lcom/codearts/xhx/MainActivity$34$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$34;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$34;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$nm:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$34;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2635
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$nm:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2637
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$nm:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8d26\u53f7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2c

    :cond_2a
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$nm:Ljava/lang/String;

    .line 2638
    :goto_2c
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$34;->val$ck:Ljava/lang/String;

    const-string v3, "xhx"

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginOk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v3, v0, v2}, Lcom/codearts/xhx/MainActivity;->access$7000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2639
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u767b\u5f55\u6210\u529f\uff1auid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " name="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$nm:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2640
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$34;->val$tok2:Ljava/lang/String;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$id:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$34$1;->val$nm:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v0, v2, v3, v4}, Lcom/codearts/xhx/MainActivity;->access$900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2641
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->endLogin()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$400(Lcom/codearts/xhx/MainActivity;)V

    .line 2642
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a8

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$34$1;->this$1:Lcom/codearts/xhx/MainActivity$34;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOne([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$7200(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    .line 2643
    :cond_a8
    return-void
.end method
