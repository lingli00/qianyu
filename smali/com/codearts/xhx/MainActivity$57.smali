.class Lcom/codearts/xhx/MainActivity$57;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$generation:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3534
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$57;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$57;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3536
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$57;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$57;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->busy:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1300(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$57;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accountCompleted:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$10800(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget v0, p0, Lcom/codearts/xhx/MainActivity$57;->val$generation:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$57;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->runGeneration:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$10900(Lcom/codearts/xhx/MainActivity;)I

    move-result v1

    if-ne v0, v1, :cond_27

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$57;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->next()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$11000(Lcom/codearts/xhx/MainActivity;)V

    .line 3537
    :cond_27
    return-void
.end method
