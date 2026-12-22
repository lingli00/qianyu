.class Lcom/codearts/xhx/MainActivity$UiBridge$2;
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

.field final synthetic val$pvProbe:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1134
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->val$pvProbe:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1136
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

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

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 1137
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->val$pvProbe:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->val$pvProbe:Ljava/lang/String;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v3, v3, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3, v1}, Lcom/codearts/xhx/MainActivity;->access$100(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    :cond_35
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOneSync([Ljava/lang/String;)V
    invoke-static {v2, v1}, Lcom/codearts/xhx/MainActivity;->access$2400(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    .line 1138
    :cond_3c
    goto :goto_11

    .line 1139
    :cond_3d
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$2;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$UiBridge$2$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$2$1;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1140
    return-void
.end method
