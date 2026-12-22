.class Lcom/codearts/xhx/MainActivity$32;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2591
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$32;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$32;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2592
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$32;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1400(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$32;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$32;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$32;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$32;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_23
    return-void
.end method
