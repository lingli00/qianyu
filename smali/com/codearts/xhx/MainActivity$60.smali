.class Lcom/codearts/xhx/MainActivity$60;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->onBridgeResult(ILjava/lang/String;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$before:I

.field final synthetic val$code:I

.field final synthetic val$generation:I

.field final synthetic val$status:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;ILjava/lang/String;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3692
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$60;->val$token:Ljava/lang/String;

    iput p3, p0, Lcom/codearts/xhx/MainActivity$60;->val$generation:I

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$60;->val$status:Ljava/lang/String;

    iput p5, p0, Lcom/codearts/xhx/MainActivity$60;->val$code:I

    iput p6, p0, Lcom/codearts/xhx/MainActivity$60;->val$before:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3694
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$60;->val$token:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->fetchBalance(Ljava/lang/String;)I
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)I

    move-result v0

    .line 3695
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$60;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$60$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$60$1;-><init>(Lcom/codearts/xhx/MainActivity$60;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3703
    return-void
.end method
