.class Lcom/codearts/xhx/MainActivity$17;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 344
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$17;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 345
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$17;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->busy:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1300(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$17;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1400(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$17;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->autoCheckIn()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1500(Lcom/codearts/xhx/MainActivity;)V

    :cond_15
    return-void
.end method
