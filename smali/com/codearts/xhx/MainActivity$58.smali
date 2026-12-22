.class Lcom/codearts/xhx/MainActivity$58;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->feedStats([Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$balance:I

.field final synthetic val$copy:[Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3574
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$58;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$58;->val$copy:[Ljava/lang/String;

    iput p3, p0, Lcom/codearts/xhx/MainActivity$58;->val$balance:I

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$58;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 3577
    :try_start_0
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$58;->val$copy:[Ljava/lang/String;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$58;->val$balance:I

    invoke-static {v0, v1}, Lcom/codearts/xhx/StatsRepository;->fromCheckin([Ljava/lang/String;I)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object v0

    .line 3578
    if-eqz v0, :cond_7f

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$58;->val$key:Ljava/lang/String;

    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_7f

    .line 3582
    :cond_15
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$58;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->signStats:Ljava/util/concurrent/ConcurrentMap;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$11100(Lcom/codearts/xhx/MainActivity;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v1

    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3583
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$58;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->persistStatsEntry(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    invoke-static {v1, v0}, Lcom/codearts/xhx/MainActivity;->access$11200(Lcom/codearts/xhx/MainActivity;Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    .line 3584
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$58;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->adoptIntoSnapshot(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    invoke-static {v1, v0}, Lcom/codearts/xhx/MainActivity;->access$11300(Lcom/codearts/xhx/MainActivity;Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    .line 3585
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feed ok "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " provider="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " e24="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " e3="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " e7="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " todayIn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 3590
    goto :goto_c7

    .line 3579
    :cond_7f
    :goto_7f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "feed skip "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$58;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/codearts/xhx/MainActivity$58;->val$balance:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a3} :catch_a4

    .line 3580
    return-void

    .line 3588
    :catch_a4
    move-exception v0

    .line 3589
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feed err "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$58;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 3591
    :goto_c7
    return-void
.end method
