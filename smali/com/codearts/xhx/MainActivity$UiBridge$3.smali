.class Lcom/codearts/xhx/MainActivity$UiBridge$3;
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

.field final synthetic val$keyProbe:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1146
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->val$keyProbe:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1148
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 1149
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v1}, Lcom/codearts/xhx/MainActivity;->access$2500(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->val$keyProbe:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOneSync([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$2400(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    goto :goto_36

    .line 1150
    :cond_35
    goto :goto_11

    .line 1151
    :cond_36
    :goto_36
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$3;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$UiBridge$3$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$3$1;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1152
    return-void
.end method
