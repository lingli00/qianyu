.class Lcom/codearts/xhx/MainActivity$21$1;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$21;->onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$21;

.field final synthetic val$tmp:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$21;Landroid/webkit/WebView;)V
    .registers 3

    .line 1982
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$21$1;->this$1:Lcom/codearts/xhx/MainActivity$21;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$21$1;->val$tmp:Landroid/webkit/WebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 3

    .line 1985
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$21$1;->this$1:Lcom/codearts/xhx/MainActivity$21;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$21;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$21$1;->this$1:Lcom/codearts/xhx/MainActivity$21;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$21;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 1986
    :cond_15
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$21$1;->val$tmp:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 1987
    const/4 p1, 0x1

    return p1
.end method
