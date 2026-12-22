.class Lcom/codearts/xhx/MainActivity$28$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 2321
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2323
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->val$finalUrl:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/codearts/xhx/LoginFailure;->byUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->val$settle:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 2324
    :cond_15
    const-string v0, "(function(){window.__x=\'-\';fetch(\'/api/dumate/points/loginBonus\',{method:\'POST\',headers:{\'Content-Type\':\'application/json\'},credentials:\'include\',body:\'{}\'}).then(function(r){return r.text()}).then(function(t){window.__x=t}).catch(function(e){window.__x=\'ERR:\'+e});return 1})()"

    .line 2328
    :try_start_17
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_23} :catch_24

    goto :goto_25

    :catch_24
    move-exception v0

    .line 2329
    :goto_25
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$28$2$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$28$2$1;-><init>(Lcom/codearts/xhx/MainActivity$28$2;)V

    const-wide/16 v2, 0xdac

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2356
    return-void
.end method
