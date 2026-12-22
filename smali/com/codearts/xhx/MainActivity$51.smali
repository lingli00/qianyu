.class Lcom/codearts/xhx/MainActivity$51;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->startWatchdog(I)V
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

    .line 3380
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$51;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$51;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3381
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$51;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$51;->val$generation:I

    const-string v2, "\u8d26\u53f7\u8d85\u65f6"

    # invokes: Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$10100(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    return-void
.end method
