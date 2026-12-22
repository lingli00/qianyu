.class Lcom/codearts/xhx/MainActivity$53$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$53;->onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$53;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$53;)V
    .registers 2

    .line 3440
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3442
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 3443
    :cond_f
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "WebView \u6e32\u67d3\u5f02\u5e38\uff0c\u5df2\u91cd\u5efa"

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 3444
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->recreateWebView()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$10600(Lcom/codearts/xhx/MainActivity;)V

    .line 3445
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$53$1;->this$1:Lcom/codearts/xhx/MainActivity$53;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    const-string v2, "renderer gone"

    # invokes: Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$10100(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    .line 3446
    return-void
.end method
