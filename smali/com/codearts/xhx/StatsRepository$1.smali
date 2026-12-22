.class Lcom/codearts/xhx/StatsRepository$1;
.super Ljava/lang/Object;
.source "StatsRepository.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/StatsRepository;->loadDirtyEx(Ljava/util/List;Ljava/util/Map;JLjava/util/List;Lcom/codearts/xhx/StatsRepository$Sink;)Lcom/codearts/xhx/StatsRepository$Outcome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$account:[Ljava/lang/String;

.field final synthetic val$idx:I

.field final synthetic val$now:J

.field final synthetic val$sink:Lcom/codearts/xhx/StatsRepository$Sink;

.field final synthetic val$slots:[Lcom/codearts/xhx/StatsRepository$AccountStats;


# direct methods
.method constructor <init>([Ljava/lang/String;J[Lcom/codearts/xhx/StatsRepository$AccountStats;ILcom/codearts/xhx/StatsRepository$Sink;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$1;->val$account:[Ljava/lang/String;

    iput-wide p2, p0, Lcom/codearts/xhx/StatsRepository$1;->val$now:J

    iput-object p4, p0, Lcom/codearts/xhx/StatsRepository$1;->val$slots:[Lcom/codearts/xhx/StatsRepository$AccountStats;

    iput p5, p0, Lcom/codearts/xhx/StatsRepository$1;->val$idx:I

    iput-object p6, p0, Lcom/codearts/xhx/StatsRepository$1;->val$sink:Lcom/codearts/xhx/StatsRepository$Sink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 256
    new-instance v0, Lcom/codearts/xhx/StatsRepository$AccountStats;

    iget-object v1, p0, Lcom/codearts/xhx/StatsRepository$1;->val$account:[Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 257
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 258
    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    iget-object v4, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    new-instance v5, Lcom/codearts/xhx/StatsRepository$1$1;

    invoke-direct {v5, p0}, Lcom/codearts/xhx/StatsRepository$1$1;-><init>(Lcom/codearts/xhx/StatsRepository$1;)V

    invoke-static {v3, v4, v5}, Lcom/codearts/xhx/CheckinGate;->guard(Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 262
    if-nez v3, :cond_23

    .line 263
    nop

    .line 264
    const-string v3, "\u540c\u8d26\u53f7\u4e0a\u4e00\u6b21\u7edf\u8ba1\u8fd8\u5728\u8fdb\u884c\uff0c\u5df2\u8df3\u8fc7"

    iput-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    move-object v3, v0

    .line 266
    :cond_23
    iget-object v4, p0, Lcom/codearts/xhx/StatsRepository$1;->val$slots:[Lcom/codearts/xhx/StatsRepository$AccountStats;

    iget v5, p0, Lcom/codearts/xhx/StatsRepository$1;->val$idx:I

    aput-object v3, v4, v5

    .line 267
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "acct i="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/codearts/xhx/StatsRepository$1;->val$idx:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " provider="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 268
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 267
    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 269
    iget-object v0, p0, Lcom/codearts/xhx/StatsRepository$1;->val$sink:Lcom/codearts/xhx/StatsRepository$Sink;

    if-eqz v0, :cond_69

    .line 270
    :try_start_60
    iget-object v0, p0, Lcom/codearts/xhx/StatsRepository$1;->val$sink:Lcom/codearts/xhx/StatsRepository$Sink;

    iget v1, p0, Lcom/codearts/xhx/StatsRepository$1;->val$idx:I

    invoke-interface {v0, v1, v3}, Lcom/codearts/xhx/StatsRepository$Sink;->onAccount(ILcom/codearts/xhx/StatsRepository$AccountStats;)V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_67} :catch_68

    goto :goto_69

    :catch_68
    move-exception v0

    .line 272
    :cond_69
    :goto_69
    return-void
.end method
