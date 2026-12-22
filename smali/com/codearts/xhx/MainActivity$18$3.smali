.class Lcom/codearts/xhx/MainActivity$18$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$18;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$18;)V
    .registers 2

    .line 521
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$18$3;->this$1:Lcom/codearts/xhx/MainActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 522
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$18$3;->this$1:Lcom/codearts/xhx/MainActivity$18;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$18;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u684c\u9762\u767b\u5f55\u5df2\u5bfc\u5165\uff0cPC \u7aef\u4e0b\u6b21\u7b7e\u5230\u751f\u6548"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 523
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$18$3;->this$1:Lcom/codearts/xhx/MainActivity$18;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$18;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 524
    return-void
.end method
