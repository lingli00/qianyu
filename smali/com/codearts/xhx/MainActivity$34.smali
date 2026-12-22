.class Lcom/codearts/xhx/MainActivity$34;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->pollLogin(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$ck:Ljava/lang/String;

.field final synthetic val$tok2:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2631
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$34;->val$tok2:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$34;->val$ck:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2633
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$34;->val$tok2:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->getInfo(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2634
    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    .line 2635
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$34;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/codearts/xhx/MainActivity$34$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/codearts/xhx/MainActivity$34$1;-><init>(Lcom/codearts/xhx/MainActivity$34;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2645
    return-void
.end method
