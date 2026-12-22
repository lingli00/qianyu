.class Lcom/codearts/xhx/MainActivity$UiBridge$24$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$UiBridge$24;

.field final synthetic val$json:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge$24;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1346
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$24$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$24;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$24$1;->val$json:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1346
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$24$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge$24;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$24$1;->val$json:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushBills(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$4700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
