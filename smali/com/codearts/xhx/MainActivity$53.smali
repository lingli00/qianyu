.class Lcom/codearts/xhx/MainActivity$53;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->loadCurrent(ILcom/codearts/xhx/SignProviders$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$generation:I

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V
    .registers 4

    .line 3410
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$53;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 9

    .line 3413
    if-eqz p2, :cond_32

    invoke-static {p2}, Lcom/codearts/xhx/LoginFailure;->byUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 3414
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 p2, 0x1

    # setter for: Lcom/codearts/xhx/MainActivity;->finishing:Z
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$10302(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 3415
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string p2, "\u5c0f\u6d63\u718a\uff1a\u88ab\u91cd\u5b9a\u5411\u5230\u767b\u5f55\u9875\uff0c\u5224\u5b9a\u767b\u5f55\u5df2\u5931\u6548"

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 3416
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->curBefore:I
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$9200(Lcom/codearts/xhx/MainActivity;)I

    move-result v3

    const/4 v4, -0x1

    const-string v5, "\u767b\u5f55\u5df2\u5931\u6548"

    const-string v2, "fail"

    # invokes: Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V
    invoke-static/range {v0 .. v5}, Lcom/codearts/xhx/MainActivity;->access$10000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;IILjava/lang/String;)V

    .line 3417
    return-void

    .line 3419
    :cond_32
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-eqz v0, :cond_8b

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-ne p1, v0, :cond_8b

    if-eqz p2, :cond_8b

    const-string v0, "xiaohuanxiong.com"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4f

    goto :goto_8b

    .line 3420
    :cond_4f
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->startedRun:I
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$10200(Lcom/codearts/xhx/MainActivity;)I

    move-result p2

    iget v0, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    if-ne p2, v0, :cond_5a

    return-void

    .line 3421
    :cond_5a
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v0, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # setter for: Lcom/codearts/xhx/MainActivity;->startedRun:I
    invoke-static {p2, v0}, Lcom/codearts/xhx/MainActivity;->access$10202(Lcom/codearts/xhx/MainActivity;I)I

    .line 3422
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$53;->val$token:Ljava/lang/String;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->claimJs(Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p2, v0, v1}, Lcom/codearts/xhx/MainActivity;->access$10400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 3423
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    const-wide/16 v0, 0x708

    # invokes: Lcom/codearts/xhx/MainActivity;->scheduleCaptcha(IJ)V
    invoke-static {p1, p2, v0, v1}, Lcom/codearts/xhx/MainActivity;->access$10500(Lcom/codearts/xhx/MainActivity;IJ)V

    .line 3424
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    const-wide/16 v0, 0x1964

    # invokes: Lcom/codearts/xhx/MainActivity;->scheduleCaptcha(IJ)V
    invoke-static {p1, p2, v0, v1}, Lcom/codearts/xhx/MainActivity;->access$10500(Lcom/codearts/xhx/MainActivity;IJ)V

    .line 3425
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    const-wide/16 v0, 0x32c8

    # invokes: Lcom/codearts/xhx/MainActivity;->scheduleCaptcha(IJ)V
    invoke-static {p1, p2, v0, v1}, Lcom/codearts/xhx/MainActivity;->access$10500(Lcom/codearts/xhx/MainActivity;IJ)V

    .line 3426
    return-void

    .line 3419
    :cond_8b
    :goto_8b
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 4

    .line 3429
    if-eqz p2, :cond_1b

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result p1

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    const-string p3, "\u9875\u9762\u52a0\u8f7d\u5931\u8d25"

    # invokes: Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V
    invoke-static {p1, p2, p3}, Lcom/codearts/xhx/MainActivity;->access$10100(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    .line 3430
    :cond_1b
    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .registers 6

    .line 3433
    if-eqz p2, :cond_3a

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_3a

    if-eqz p3, :cond_3a

    .line 3434
    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p1

    const/16 p2, 0x190

    if-lt p1, p2, :cond_3a

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 3435
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    iget p2, p0, Lcom/codearts/xhx/MainActivity$53;->val$generation:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9875\u9762 HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    # invokes: Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V
    invoke-static {p1, p2, p3}, Lcom/codearts/xhx/MainActivity;->access$10100(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    .line 3437
    :cond_3a
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .registers 3

    .line 3440
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$53;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$53$1;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$53$1;-><init>(Lcom/codearts/xhx/MainActivity$53;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3448
    const/4 p1, 0x1

    return p1
.end method
