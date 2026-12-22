.class Lcom/codearts/xhx/MainActivity$UiBridge$3$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$UiBridge$3;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge$3;)V
    .registers 2

    .line 1151
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1151
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$3;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    return-void
.end method
