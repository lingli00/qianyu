.class Lcom/codearts/xhx/MainActivity$38$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$38;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$38;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$38;)V
    .registers 2

    .line 2729
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$38$1;->this$1:Lcom/codearts/xhx/MainActivity$38;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2730
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$38$1;->this$1:Lcom/codearts/xhx/MainActivity$38;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u767b\u5f55\u6001\u6821\u9a8c\u672a\u901a\u8fc7\uff0c\u8bf7\u91cd\u8bd5\u6216\u6362\u4e00\u79cd\u767b\u5f55\u65b9\u5f0f"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
