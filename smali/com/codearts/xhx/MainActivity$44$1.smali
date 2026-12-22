.class Lcom/codearts/xhx/MainActivity$44$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$44;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$44;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$44;)V
    .registers 2

    .line 2921
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$44$1;->this$1:Lcom/codearts/xhx/MainActivity$44;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2922
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$44$1;->this$1:Lcom/codearts/xhx/MainActivity$44;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$44;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u63d0\u53d6\u5931\u8d25\uff1a\u767b\u5f55\u6001\u672a\u901a\u8fc7\u6821\u9a8c\uff0c\u8bf7\u5148\u5728\u9875\u9762\u767b\u5f55\u5b8c\u6210"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
