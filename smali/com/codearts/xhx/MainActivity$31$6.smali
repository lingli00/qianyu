.class Lcom/codearts/xhx/MainActivity$31$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$31;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$31;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$31;)V
    .registers 2

    .line 2551
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$31$6;->this$1:Lcom/codearts/xhx/MainActivity$31;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2551
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$6;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v1, 0x0

    # setter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1402(Lcom/codearts/xhx/MainActivity;Z)Z

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31$6;->this$1:Lcom/codearts/xhx/MainActivity$31;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u8bbe\u5907\u7801\u5df2\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u751f\u6210"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
