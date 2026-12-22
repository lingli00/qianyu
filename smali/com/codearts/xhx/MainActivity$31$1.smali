.class Lcom/codearts/xhx/MainActivity$31$1;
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


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$31;)V
    .registers 2

    .line 2499
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$31$1;->this$1:Lcom/codearts/xhx/MainActivity$31;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2499
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$1;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v1, 0x0

    # setter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1402(Lcom/codearts/xhx/MainActivity;Z)Z

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$1;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bbe\u5907\u7801\u751f\u6210\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$7400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
