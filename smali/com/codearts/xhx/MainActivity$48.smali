.class Lcom/codearts/xhx/MainActivity$48;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->next()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$generation:I

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3314
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$48;->val$token:Ljava/lang/String;

    iput p3, p0, Lcom/codearts/xhx/MainActivity$48;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3316
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$48;->val$token:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->fetchBalance(Ljava/lang/String;)I
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)I

    move-result v0

    .line 3317
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$48$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$48$1;-><init>(Lcom/codearts/xhx/MainActivity$48;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3324
    if-gez v0, :cond_30

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$9500(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->cur:I
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$9400(Lcom/codearts/xhx/MainActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/4 v2, -0x1

    # invokes: Lcom/codearts/xhx/MainActivity;->fillBefore([Ljava/lang/String;I)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$9600(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;I)V

    .line 3325
    :cond_30
    return-void
.end method
