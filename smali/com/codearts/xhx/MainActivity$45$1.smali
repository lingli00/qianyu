.class Lcom/codearts/xhx/MainActivity$45$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$45;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$45;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$45;)V
    .registers 2

    .line 2951
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$45$1;->this$1:Lcom/codearts/xhx/MainActivity$45;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2952
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$45$1;->this$1:Lcom/codearts/xhx/MainActivity$45;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$45;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$45$1;->this$1:Lcom/codearts/xhx/MainActivity$45;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$45;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u72b6\u6001\u5df2\u5237\u65b0"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
