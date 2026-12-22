.class Lcom/codearts/xhx/MainActivity$54;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->loadCurrent(ILcom/codearts/xhx/SignProviders$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$generation:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3454
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$54;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceiveValue(Ljava/lang/Boolean;)V
    .registers 3

    .line 3456
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$54;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/codearts/xhx/MainActivity$54$1;

    invoke-direct {v0, p0}, Lcom/codearts/xhx/MainActivity$54$1;-><init>(Lcom/codearts/xhx/MainActivity$54;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3465
    return-void
.end method

.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .registers 2

    .line 3454
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/codearts/xhx/MainActivity$54;->onReceiveValue(Ljava/lang/Boolean;)V

    return-void
.end method
