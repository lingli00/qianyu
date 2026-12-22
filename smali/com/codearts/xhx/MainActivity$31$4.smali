.class Lcom/codearts/xhx/MainActivity$31$4;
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

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$31;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2526
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$31$4;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$31$4;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2527
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$4;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v1, 0x0

    # setter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1402(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 2528
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$4;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u8d26\u53f7\u5931\u8d25\uff0c\u672a\u4fdd\u5b58\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$31$4;->val$why:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2529
    return-void
.end method
