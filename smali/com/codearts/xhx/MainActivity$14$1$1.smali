.class Lcom/codearts/xhx/MainActivity$14$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$14$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$14$1;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$14$1;)V
    .registers 2

    .line 333
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$14$1$1;->this$2:Lcom/codearts/xhx/MainActivity$14$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 333
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$14$1$1;->this$2:Lcom/codearts/xhx/MainActivity$14$1;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$14$1;->this$1:Lcom/codearts/xhx/MainActivity$14;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$14;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v1, 0x1

    # invokes: Lcom/codearts/xhx/MainActivity;->startAll(Z)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1000(Lcom/codearts/xhx/MainActivity;Z)V

    return-void
.end method
