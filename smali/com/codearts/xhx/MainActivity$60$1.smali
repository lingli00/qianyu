.class Lcom/codearts/xhx/MainActivity$60$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$60;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$60;

.field final synthetic val$balance:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$60;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3695
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$60$1;->val$balance:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 3697
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v1, 0x0

    # setter for: Lcom/codearts/xhx/MainActivity;->finishing:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$10302(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 3698
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$60;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-nez v0, :cond_17

    return-void

    .line 3699
    :cond_17
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$60;->val$status:Ljava/lang/String;

    const-string v1, "fail"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$60;->val$generation:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9886\u53d6 HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget v3, v3, Lcom/codearts/xhx/MainActivity$60;->val$code:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$10100(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    goto :goto_5b

    .line 3700
    :cond_46
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$60;->val$generation:I

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$60;->val$status:Ljava/lang/String;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$60$1;->this$1:Lcom/codearts/xhx/MainActivity$60;

    iget v3, v3, Lcom/codearts/xhx/MainActivity$60;->val$before:I

    iget v4, p0, Lcom/codearts/xhx/MainActivity$60$1;->val$balance:I

    # invokes: Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;II)V
    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/MainActivity;->access$11400(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;II)V

    .line 3701
    :goto_5b
    return-void
.end method
