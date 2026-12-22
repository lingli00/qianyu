.class Lcom/codearts/xhx/MainActivity$54$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$54;->onReceiveValue(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$54;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$54;)V
    .registers 2

    .line 3456
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3458
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$54;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_19

    goto :goto_51

    .line 3459
    :cond_19
    :try_start_19
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_20} :catch_21

    goto :goto_22

    :catch_21
    move-exception v0

    .line 3460
    :goto_22
    :try_start_22
    invoke-static {}, Landroid/webkit/WebStorage;->getInstance()Landroid/webkit/WebStorage;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebStorage;->deleteAllData()V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    move-exception v0

    .line 3461
    :goto_2b
    :try_start_2b
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_41} :catch_42

    goto :goto_43

    :catch_42
    move-exception v0

    .line 3462
    :goto_43
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$54$1;->this$1:Lcom/codearts/xhx/MainActivity$54;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v1, "https://xiaohuanxiong.com/work/home"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 3463
    return-void

    .line 3458
    :cond_51
    :goto_51
    return-void
.end method
