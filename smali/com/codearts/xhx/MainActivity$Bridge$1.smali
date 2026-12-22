.class Lcom/codearts/xhx/MainActivity$Bridge$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$Bridge;->r(Ljava/lang/String;ILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$Bridge;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$code:I

.field final synthetic val$generation:I

.field final synthetic val$kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$Bridge;ILjava/lang/String;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3863
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->this$1:Lcom/codearts/xhx/MainActivity$Bridge;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$generation:I

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$kind:Ljava/lang/String;

    iput p4, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$code:I

    iput-object p5, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 3864
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->this$1:Lcom/codearts/xhx/MainActivity$Bridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$Bridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$generation:I

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$kind:Ljava/lang/String;

    iget v3, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$code:I

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$body:Ljava/lang/String;

    if-nez v4, :cond_11

    const-string v4, ""

    goto :goto_13

    :cond_11
    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$Bridge$1;->val$body:Ljava/lang/String;

    :goto_13
    # invokes: Lcom/codearts/xhx/MainActivity;->onBridgeResult(ILjava/lang/String;ILjava/lang/String;)V
    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/MainActivity;->access$11500(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method
