.class Lcom/codearts/xhx/MainActivity$UiBridge$25;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

.field final synthetic val$f:Z

.field final synthetic val$manual:Z


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;ZZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1357
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-boolean p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->val$manual:Z

    iput-boolean p3, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->val$f:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1359
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->val$manual:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # setter for: Lcom/codearts/xhx/MainActivity;->userActed:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$4802(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 1360
    :cond_c
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-boolean v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->val$f:Z

    iget-boolean v3, p0, Lcom/codearts/xhx/MainActivity$UiBridge$25;->val$manual:Z

    xor-int/2addr v1, v3

    # invokes: Lcom/codearts/xhx/MainActivity;->loadStats(ZZ)V
    invoke-static {v0, v2, v1}, Lcom/codearts/xhx/MainActivity;->access$4900(Lcom/codearts/xhx/MainActivity;ZZ)V

    .line 1361
    return-void
.end method
