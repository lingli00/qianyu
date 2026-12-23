.class public Lcom/codearts/xhx/QyBack33;
.super Ljava/lang/Object;
.implements Landroid/window/OnBackInvokedCallback;

.field private final act:Lcom/codearts/xhx/MainActivity;

.method public constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/codearts/xhx/QyBack33;->act:Lcom/codearts/xhx/MainActivity;
    return-void
.end method

.method public static install(Lcom/codearts/xhx/MainActivity;)V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    if-eqz v0, :done

    new-instance v1, Lcom/codearts/xhx/QyBack33;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/QyBack33;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    :done
    return-void
.end method

.method public onBackInvoked()V
    .registers 2

    iget-object v0, p0, Lcom/codearts/xhx/QyBack33;->act:Lcom/codearts/xhx/MainActivity;

    if-eqz v0, :done

    invoke-virtual {v0}, Lcom/codearts/xhx/MainActivity;->onBackPressed()V

    :done
    return-void
.end method
