.class Lcom/codearts/xhx/MainActivity$41;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->onLoginPageFinished(Ljava/lang/String;)V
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

    .line 2825
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$41;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2826
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$41;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1400(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$41;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$41;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v1, "https://dumate.baidu.com/"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1b
    return-void
.end method
