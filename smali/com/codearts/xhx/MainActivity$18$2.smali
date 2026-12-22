.class Lcom/codearts/xhx/MainActivity$18$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$18;

.field final synthetic val$pre:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$18;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 514
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$18$2;->this$1:Lcom/codearts/xhx/MainActivity$18;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$18$2;->val$pre:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 515
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$18$2;->this$1:Lcom/codearts/xhx/MainActivity$18;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$18;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9884\u68c0\u672a\u901a\u8fc7\uff0c\u672a\u4fdd\u5b58\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$18$2;->val$pre:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->shortReason(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$1900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$18$2;->this$1:Lcom/codearts/xhx/MainActivity$18;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$18;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 516
    return-void
.end method
