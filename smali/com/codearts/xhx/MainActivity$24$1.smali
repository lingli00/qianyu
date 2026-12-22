.class Lcom/codearts/xhx/MainActivity$24$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$24;

.field final synthetic val$r:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$24;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2159
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$24$1;->val$r:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2161
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_86

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthBusy:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6600(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_86

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget v0, v0, Lcom/codearts/xhx/MainActivity$24;->val$gen:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthGeneration:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$6500(Lcom/codearts/xhx/MainActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_86

    .line 2162
    :cond_23
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->val$r:Lorg/json/JSONObject;

    const-string v1, "error"

    if-nez v0, :cond_2b

    move-object v0, v1

    goto :goto_33

    :cond_2b
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->val$r:Lorg/json/JSONObject;

    const-string v2, "status"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2163
    :goto_33
    const-string v2, "ok"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$24$1;->val$r:Lorg/json/JSONObject;

    # invokes: Lcom/codearts/xhx/MainActivity;->finishOAuth(Lorg/json/JSONObject;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$6900(Lcom/codearts/xhx/MainActivity;Lorg/json/JSONObject;)V

    return-void

    .line 2164
    :cond_45
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_73

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->val$r:Lorg/json/JSONObject;

    if-eqz v0, :cond_73

    .line 2165
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OAuth \u8f6e\u8be2\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$24$1;->val$r:Lorg/json/JSONObject;

    const-string v3, "msg"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2167
    :cond_73
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24$1;->this$1:Lcom/codearts/xhx/MainActivity$24;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$24$1$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$24$1$1;-><init>(Lcom/codearts/xhx/MainActivity$24$1;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2168
    return-void

    .line 2161
    :cond_86
    :goto_86
    return-void
.end method
