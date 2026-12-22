.class Lcom/codearts/xhx/MainActivity$23$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$23;

.field final synthetic val$r:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$23;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2121
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$23$1;->val$r:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 2123
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_f7

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget v0, v0, Lcom/codearts/xhx/MainActivity$23;->val$gen:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthGeneration:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$6500(Lcom/codearts/xhx/MainActivity;)I

    move-result v1

    if-ne v0, v1, :cond_f7

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthBusy:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6600(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_f7

    .line 2124
    :cond_24
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->val$r:Lorg/json/JSONObject;

    const/4 v1, 0x0

    const-string v2, ")"

    if-nez v0, :cond_60

    .line 2125
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # setter for: Lcom/codearts/xhx/MainActivity;->oauthBusy:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$6602(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 2126
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "OAuth\uff1a\u7533\u8bf7\u767b\u5f55\u94fe\u63a5\u5931\u8d25\uff08\u7f51\u7edc\u6216\u63a5\u53e3\u8fd4\u56de\u5f02\u5e38\uff09"

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2127
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window.XHXUI&&XHXUI.onOAuth&&XHXUI.onOAuth(\'error\',\'\',"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2128
    const-string v3, "\u7533\u8bf7\u767b\u5f55\u94fe\u63a5\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    invoke-static {v3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2127
    # invokes: Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$3000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2129
    return-void

    .line 2131
    :cond_60
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$23$1;->val$r:Lorg/json/JSONObject;

    const-string v4, "state"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    # setter for: Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;
    invoke-static {v0, v3}, Lcom/codearts/xhx/MainActivity;->access$6702(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2132
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$23$1;->val$r:Lorg/json/JSONObject;

    const-string v4, "authUrl"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    # setter for: Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;
    invoke-static {v0, v3}, Lcom/codearts/xhx/MainActivity;->access$4002(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2133
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v3, v3, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;
    invoke-static {v3}, Lcom/codearts/xhx/MainActivity;->access$4000(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/codearts/xhx/MainActivity;->copyText(Ljava/lang/String;)V
    invoke-static {v0, v3}, Lcom/codearts/xhx/MainActivity;->access$4100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2134
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OAuth\uff1a\u94fe\u63a5\u5df2\u751f\u6210\u5e76\u590d\u5236 \u00b7 state="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v4, v4, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;
    invoke-static {v4}, Lcom/codearts/xhx/MainActivity;->access$6700(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v3}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2135
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window.XHXUI&&XHXUI.onOAuth&&XHXUI.onOAuth(\'ready\',"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v4, v4, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    .line 2136
    # getter for: Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;
    invoke-static {v4}, Lcom/codearts/xhx/MainActivity;->access$4000(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 2137
    const-string v4, "\u767b\u5f55\u94fe\u63a5\u5df2\u590d\u5236\uff0c\u53bb\u6d4f\u89c8\u5668\u767b\u5f55\u540e\u4f1a\u81ea\u52a8\u56de\u586b"

    invoke-static {v4}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2135
    # invokes: Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$3000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2138
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$23$1;->this$1:Lcom/codearts/xhx/MainActivity$23;

    iget v2, v2, Lcom/codearts/xhx/MainActivity$23;->val$gen:I

    # invokes: Lcom/codearts/xhx/MainActivity;->pollOAuth(II)V
    invoke-static {v0, v2, v1}, Lcom/codearts/xhx/MainActivity;->access$6800(Lcom/codearts/xhx/MainActivity;II)V

    .line 2139
    return-void

    .line 2123
    :cond_f7
    :goto_f7
    return-void
.end method
