.class Lcom/codearts/xhx/MainActivity$22;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->createWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2

    .line 1996
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 2025
    if-eqz p2, :cond_f

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1400(Lcom/codearts/xhx/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->onLoginPageFinished(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$6400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2026
    :cond_f
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 6

    .line 2018
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u9875\u9519\u8bef "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getErrorCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ") @"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 2019
    if-nez p2, :cond_2e

    const-string p2, ""

    goto :goto_32

    :cond_2e
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    :goto_32
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2018
    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2020
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .registers 7

    .line 2031
    if-nez p3, :cond_5

    const-string p1, ""

    goto :goto_d

    :cond_5
    invoke-virtual {p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 2032
    :goto_d
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SSL \u9519\u8bef("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p3, :cond_1e

    const/4 p3, -0x1

    goto :goto_22

    :cond_1e
    invoke-virtual {p3}, Landroid/net/http/SslError;->getPrimaryError()I

    move-result p3

    :goto_22
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ") @"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, p3}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2035
    const-string p3, "codebuddy.cn"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_64

    const-string p3, "workbuddy.cn"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_64

    const-string p3, "workbuddy.ai"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_64

    .line 2036
    const-string p3, "codebuddy.ai"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_64

    const-string p3, "weixin.qq.com"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_60

    goto :goto_64

    .line 2039
    :cond_60
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    goto :goto_67

    .line 2037
    :cond_64
    :goto_64
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 2041
    :goto_67
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 5

    .line 1999
    const/4 p1, 0x0

    if-nez p2, :cond_4

    return p1

    .line 2000
    :cond_4
    const-string v0, "http://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1c

    const-string v0, "https://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_1c

    .line 2012
    :cond_16
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->openExternal(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$2800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2013
    return v1

    .line 2002
    :cond_1c
    :goto_1c
    const-string v0, "open.weixin.qq.com/connect/oauth2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_36

    .line 2003
    const-string v0, "graph.qq.com/oauth2.0/authorize"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_36

    .line 2004
    const-string v0, "ssl.ptlogin2.qq.com"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_35

    goto :goto_36

    .line 2009
    :cond_35
    return p1

    .line 2005
    :cond_36
    :goto_36
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->openExternal(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$2800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2006
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$22;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string p2, "\u5df2\u8f6c\u5230\u5fae\u4fe1/QQ\uff1b\u6388\u6743\u5b8c\u8bf7\u56de\u672c App \u7528\u624b\u673a\u53f7\u767b\u5f55"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2007
    return v1
.end method
