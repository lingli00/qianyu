.class Lcom/codearts/xhx/MainActivity$49$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$49;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$49;

.field final synthetic val$b:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$49;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3348
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$49$1;->this$1:Lcom/codearts/xhx/MainActivity$49;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$49$1;->val$b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3348
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$49$1;->this$1:Lcom/codearts/xhx/MainActivity$49;

    iget v0, v0, Lcom/codearts/xhx/MainActivity$49;->val$seq:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$49$1;->this$1:Lcom/codearts/xhx/MainActivity$49;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$49;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->beforeSeq:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$9800(Lcom/codearts/xhx/MainActivity;)I

    move-result v1

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$49$1;->this$1:Lcom/codearts/xhx/MainActivity$49;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$49;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$49$1;->val$b:I

    # setter for: Lcom/codearts/xhx/MainActivity;->curBefore:I
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9202(Lcom/codearts/xhx/MainActivity;I)I

    :cond_17
    return-void
.end method
