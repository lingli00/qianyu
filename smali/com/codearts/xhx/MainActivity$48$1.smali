.class Lcom/codearts/xhx/MainActivity$48$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$48;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$48;

.field final synthetic val$before:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$48;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3317
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$48$1;->this$1:Lcom/codearts/xhx/MainActivity$48;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$48$1;->val$before:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3319
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$48$1;->this$1:Lcom/codearts/xhx/MainActivity$48;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$48$1;->this$1:Lcom/codearts/xhx/MainActivity$48;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$48;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 3320
    :cond_f
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$48$1;->this$1:Lcom/codearts/xhx/MainActivity$48;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$48$1;->val$before:I

    # setter for: Lcom/codearts/xhx/MainActivity;->curBefore:I
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9202(Lcom/codearts/xhx/MainActivity;I)I

    .line 3321
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$48$1;->this$1:Lcom/codearts/xhx/MainActivity$48;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$48;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$48$1;->this$1:Lcom/codearts/xhx/MainActivity$48;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$48;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->dispatchCurrent(I)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9300(Lcom/codearts/xhx/MainActivity;I)V

    .line 3322
    return-void
.end method
