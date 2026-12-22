.class Lcom/codearts/xhx/MainActivity$24$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$24$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$24$1;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$24$1;)V
    .registers 2

    .line 2167
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$24$1$1;->this$2:Lcom/codearts/xhx/MainActivity$24$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2167
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1$1;->this$2:Lcom/codearts/xhx/MainActivity$24$1;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$24$1$1;->this$2:Lcom/codearts/xhx/MainActivity$24$1;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$24;->val$gen:I

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$24$1$1;->this$2:Lcom/codearts/xhx/MainActivity$24$1;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget v2, v2, Lcom/codearts/xhx/MainActivity$24;->val$n:I

    add-int/lit8 v2, v2, 0x1

    # invokes: Lcom/codearts/xhx/MainActivity;->pollOAuth(II)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$6800(Lcom/codearts/xhx/MainActivity;II)V

    return-void
.end method
