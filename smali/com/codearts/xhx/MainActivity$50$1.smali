.class Lcom/codearts/xhx/MainActivity$50$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$50;->complete(ILjava/lang/String;IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$50;

.field final synthetic val$balance:I

.field final synthetic val$before:I

.field final synthetic val$g:I

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$status:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$50;ILjava/lang/String;Ljava/lang/String;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3364
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$g:I

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$status:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$message:Ljava/lang/String;

    iput p5, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$before:I

    iput p6, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$balance:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 3366
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$g:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 3370
    :cond_d
    const-string v0, "fail"

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$message:Ljava/lang/String;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 3371
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$message:Ljava/lang/String;

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    move-object v6, v0

    .line 3372
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iget-object v1, v0, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v2, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$g:I

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$status:Ljava/lang/String;

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iget-object v4, v4, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iget-object v5, v5, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;
    invoke-static {v5}, Lcom/codearts/xhx/MainActivity;->access$9500(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v5

    iget-object v7, p0, Lcom/codearts/xhx/MainActivity$50$1;->this$1:Lcom/codearts/xhx/MainActivity$50;

    iget-object v7, v7, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->cur:I
    invoke-static {v7}, Lcom/codearts/xhx/MainActivity;->access$9400(Lcom/codearts/xhx/MainActivity;)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v4, v5}, Lcom/codearts/xhx/MainActivity;->access$2500(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$before:I

    # invokes: Lcom/codearts/xhx/MainActivity;->beforeFor(Ljava/lang/String;I)I
    invoke-static {v0, v4, v5}, Lcom/codearts/xhx/MainActivity;->access$9900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;I)I

    move-result v4

    iget v5, p0, Lcom/codearts/xhx/MainActivity$50$1;->val$balance:I

    # invokes: Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V
    invoke-static/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity;->access$10000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;IILjava/lang/String;)V

    .line 3373
    return-void
.end method
