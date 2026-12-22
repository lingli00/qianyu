.class Lcom/codearts/xhx/MainActivity$14$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$14;

.field final synthetic val$al:Ljava/lang/String;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$nm:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$14;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 330
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$14$1;->this$1:Lcom/codearts/xhx/MainActivity$14;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$14$1;->val$al:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$14$1;->val$id:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$14$1;->val$nm:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 332
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$14$1;->this$1:Lcom/codearts/xhx/MainActivity$14;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$14$1;->val$al:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$14$1;->this$1:Lcom/codearts/xhx/MainActivity$14;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$14;->val$tok0:Ljava/lang/String;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$14$1;->val$id:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$14$1;->val$nm:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/MainActivity;->access$900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$14$1;->this$1:Lcom/codearts/xhx/MainActivity$14;

    iget-boolean v0, v0, Lcom/codearts/xhx/MainActivity$14;->val$autorun:Z

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$14$1;->this$1:Lcom/codearts/xhx/MainActivity$14;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$14$1$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$14$1$1;-><init>(Lcom/codearts/xhx/MainActivity$14$1;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 334
    :cond_29
    return-void
.end method
