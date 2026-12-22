.class Lcom/codearts/xhx/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$al0:Ljava/lang/String;

.field final synthetic val$autorun:Z

.field final synthetic val$tok0:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 325
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$14;->val$tok0:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$14;->val$al0:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/codearts/xhx/MainActivity$14;->val$autorun:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 327
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$14;->val$tok0:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->getInfo(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 328
    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    .line 329
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$14;->val$al0:Ljava/lang/String;

    if-eqz v3, :cond_1e

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$14;->val$al0:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_1e

    :cond_1b
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$14;->val$al0:Ljava/lang/String;

    goto :goto_3c

    :cond_1e
    :goto_1e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8d26\u53f7"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v4}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 330
    :goto_3c
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/codearts/xhx/MainActivity$14$1;

    invoke-direct {v4, p0, v2, v1, v0}, Lcom/codearts/xhx/MainActivity$14$1;-><init>(Lcom/codearts/xhx/MainActivity$14;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 336
    return-void
.end method
