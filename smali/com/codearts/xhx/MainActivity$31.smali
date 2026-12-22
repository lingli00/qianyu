.class Lcom/codearts/xhx/MainActivity$31;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->startMiniMaxLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$verifier:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2494
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$31;->val$verifier:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 2496
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->val$verifier:Ljava/lang/String;

    const-string v1, "cn"

    invoke-static {v1, v0}, Lcom/codearts/xhx/MiniMaxProvider;->deviceCode(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2497
    if-nez v0, :cond_37

    .line 2498
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiniMax \u8bbe\u5907\u7801\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$7400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2499
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$31$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$31$1;-><init>(Lcom/codearts/xhx/MainActivity$31;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2500
    return-void

    .line 2502
    :cond_37
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiniMax \u8bbe\u5907\u7801: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "userCode"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " interval="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "interval"

    const/4 v5, 0x5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v2, v3}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2503
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/codearts/xhx/MainActivity$31$2;

    invoke-direct {v3, p0, v0}, Lcom/codearts/xhx/MainActivity$31$2;-><init>(Lcom/codearts/xhx/MainActivity$31;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2504
    const-string v2, "deviceCode"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2505
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-string v3, "expiresIn"

    const/16 v8, 0x258

    invoke-virtual {v0, v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    int-to-long v8, v3

    const-wide/16 v10, 0x3e8

    mul-long/2addr v8, v10

    add-long/2addr v6, v8

    .line 2506
    const/4 v3, 0x3

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2507
    const/4 v3, 0x0

    move v4, v3

    .line 2508
    :goto_96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v5, v8, v6

    const-string v8, ""

    if-gez v5, :cond_1b2

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v5}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v5

    if-nez v5, :cond_1b2

    .line 2509
    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->loginMode:Z
    invoke-static {v5}, Lcom/codearts/xhx/MainActivity;->access$1400(Lcom/codearts/xhx/MainActivity;)Z

    move-result v5

    if-nez v5, :cond_c9

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiniMax \u8f6e\u8be2\u88ab\u53d6\u6d88 tries="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void

    .line 2510
    :cond_c9
    int-to-long v12, v0

    mul-long/2addr v12, v10

    :try_start_cb
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_ce
    .catch Ljava/lang/InterruptedException; {:try_start_cb .. :try_end_ce} :catch_1b0

    .line 2511
    add-int/lit8 v4, v4, 0x1

    .line 2512
    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$31;->val$verifier:Ljava/lang/String;

    invoke-static {v1, v2, v5}, Lcom/codearts/xhx/MiniMaxProvider;->pollToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 2513
    if-nez v5, :cond_101

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "MiniMax \u8f6e\u8be2#"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u5f85\u6388\u6743: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v9}, Lcom/codearts/xhx/MainActivity;->access$7400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v5, v8}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    goto :goto_96

    .line 2514
    :cond_101
    const-string v0, "error"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_144

    .line 2515
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2516
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiniMax \u767b\u5f55\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " | "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3}, Lcom/codearts/xhx/MainActivity;->access$7400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2517
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$31$3;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$31$3;-><init>(Lcom/codearts/xhx/MainActivity$31;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2518
    return-void

    .line 2520
    :cond_144
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2521
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiniMax \u62ff\u5230 token: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$7400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2522
    invoke-static {v0}, Lcom/codearts/xhx/MiniMaxProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 2523
    if-nez v1, :cond_197

    .line 2524
    sget-object v0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$7400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2525
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiniMax \u8d26\u53f7\u8bfb\u53d6\u5931\u8d25\uff0c\u4e0d\u4fdd\u5b58: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2526
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$31$4;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$31$4;-><init>(Lcom/codearts/xhx/MainActivity$31;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2530
    return-void

    .line 2532
    :cond_197
    aget-object v2, v1, v3

    .line 2533
    const/4 v3, 0x1

    aget-object v4, v1, v3

    if-nez v4, :cond_19f

    goto :goto_1a1

    :cond_19f
    aget-object v8, v1, v3

    .line 2534
    :goto_1a1
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lcom/codearts/xhx/MainActivity$31$5;

    invoke-direct {v3, p0, v2, v8, v0}, Lcom/codearts/xhx/MainActivity$31$5;-><init>(Lcom/codearts/xhx/MainActivity$31;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2547
    return-void

    .line 2510
    :catch_1b0
    move-exception v0

    return-void

    .line 2549
    :cond_1b2
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "minimax"

    const-string v2, "\u8bbe\u5907\u7801\u5df2\u8fc7\u671f\uff08\u7b49\u5f85\u786e\u8ba4\u8d85\u65f6\uff09"

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v8, v2}, Lcom/codearts/xhx/MainActivity;->access$7800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2550
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiniMax \u8bbe\u5907\u7801\u8d85\u65f6 tries="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2551
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$31;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$31$6;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$31$6;-><init>(Lcom/codearts/xhx/MainActivity$31;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2552
    return-void
.end method
