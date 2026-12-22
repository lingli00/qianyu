.class Lcom/codearts/xhx/MainActivity$25;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->finishOAuth(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$nick0:Ljava/lang/String;

.field final synthetic val$state:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;

.field final synthetic val$uid0:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2181
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$25;->val$uid0:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$25;->val$nick0:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$25;->val$state:Ljava/lang/String;

    iput-object p5, p0, Lcom/codearts/xhx/MainActivity$25;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2183
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25;->val$uid0:Ljava/lang/String;

    .line 2184
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$25;->val$nick0:Ljava/lang/String;

    .line 2185
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, ""

    if-nez v2, :cond_12

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 2186
    :cond_12
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$25;->val$state:Ljava/lang/String;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$25;->val$token:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->oauthAccount(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 2187
    if-eqz v2, :cond_46

    .line 2188
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2e

    const-string v0, "userId"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "uid"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2189
    :cond_2e
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_46

    .line 2190
    const-string v1, "email"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "name"

    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "nickname"

    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2193
    :cond_46
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_52

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$25;->val$token:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/WorkBuddyProvider;->uid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2194
    :cond_52
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5e

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$25;->val$token:Ljava/lang/String;

    invoke-static {v1}, Lcom/codearts/xhx/WorkBuddyProvider;->nickname(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2196
    :cond_5e
    if-nez v0, :cond_61

    move-object v0, v3

    .line 2197
    :cond_61
    if-nez v1, :cond_64

    goto :goto_65

    :cond_64
    move-object v3, v1

    .line 2198
    :goto_65
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$25;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$25$1;

    invoke-direct {v2, p0, v3, v0}, Lcom/codearts/xhx/MainActivity$25$1;-><init>(Lcom/codearts/xhx/MainActivity$25;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2209
    return-void
.end method
