.class Lcom/codearts/xhx/MainActivity$50;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/SignProviders$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->dispatchCurrent(I)V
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

    .line 3362
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public complete(ILjava/lang/String;IILjava/lang/String;)V
    .registers 14

    .line 3364
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$50;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$50$1;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v6, p3

    move v7, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v7}, Lcom/codearts/xhx/MainActivity$50$1;-><init>(Lcom/codearts/xhx/MainActivity$50;ILjava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3375
    return-void
.end method
