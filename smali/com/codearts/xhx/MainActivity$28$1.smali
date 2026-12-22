.class Lcom/codearts/xhx/MainActivity$28$1;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$28;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$28;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$28;)V
    .registers 2

    .line 2309
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$28$1;->this$1:Lcom/codearts/xhx/MainActivity$28;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    .line 2311
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$1;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$finalUrl:[Ljava/lang/String;

    if-nez p2, :cond_8

    const-string p2, ""

    :cond_8
    const/4 v0, 0x0

    aput-object p2, p1, v0

    .line 2313
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$1;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$finalUrl:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-static {p1}, Lcom/codearts/xhx/LoginFailure;->byUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1e

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$1;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$settle:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 2314
    :cond_1e
    return-void
.end method
