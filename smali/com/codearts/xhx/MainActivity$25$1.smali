.class Lcom/codearts/xhx/MainActivity$25$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$25;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$25;

.field final synthetic val$fNick:Ljava/lang/String;

.field final synthetic val$fUid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$25;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2198
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$25$1;->val$fNick:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$25$1;->val$fUid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 2200
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->val$fNick:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WorkBuddy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2c

    :cond_2a
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->val$fNick:Ljava/lang/String;

    :goto_2c
    move-object v2, v0

    .line 2201
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$25;->val$token:Ljava/lang/String;

    const-string v3, "workbuddy"

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginOk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v3, v2, v1}, Lcom/codearts/xhx/MainActivity;->access$7000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2202
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v1, v0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v3, v0, Lcom/codearts/xhx/MainActivity$25;->val$token:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$25$1;->val$fUid:Ljava/lang/String;

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$25$1;->val$fNick:Ljava/lang/String;

    const-string v6, "workbuddy"

    const-string v7, "OAuth \u94fe\u63a5\u767b\u5f55"

    # invokes: Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static/range {v1 .. v7}, Lcom/codearts/xhx/MainActivity;->access$7100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2203
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window.XHXUI&&XHXUI.onOAuth&&XHXUI.onOAuth(\'ok\',\'\',"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u6dfb\u52a0\u8d26\u53f7\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2204
    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2203
    # invokes: Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$3000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2205
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 2206
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_bc

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$25$1;->this$1:Lcom/codearts/xhx/MainActivity$25;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->probeOne([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$7200(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    .line 2207
    :cond_bc
    return-void
.end method
