.class Lcom/codearts/xhx/MainActivity$UiBridge$18;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$UiBridge;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V
    .registers 2

    .line 1302
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1304
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$4000(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$4000(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_32

    .line 1305
    :cond_19
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$4000(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->copyText(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$4100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1306
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u767b\u5f55\u94fe\u63a5\u5df2\u590d\u5236"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1307
    return-void

    .line 1304
    :cond_32
    :goto_32
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$18;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u8bf7\u5148\u751f\u6210\u94fe\u63a5"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
