.class Lcom/codearts/xhx/MainActivity$56;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$retryGeneration:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3485
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$56;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$56;->val$retryGeneration:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3486
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$56;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$56;->val$retryGeneration:I

    # invokes: Lcom/codearts/xhx/MainActivity;->dispatchCurrent(I)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9300(Lcom/codearts/xhx/MainActivity;I)V

    return-void
.end method
