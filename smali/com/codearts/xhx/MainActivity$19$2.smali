.class Lcom/codearts/xhx/MainActivity$19$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$19;

.field final synthetic val$oc:Lcom/codearts/xhx/StatsRepository$Outcome;

.field final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$19;Ljava/util/List;Lcom/codearts/xhx/StatsRepository$Outcome;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1526
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$result:Ljava/util/List;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$oc:Lcom/codearts/xhx/StatsRepository$Outcome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1528
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_107

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget v0, v0, Lcom/codearts/xhx/MainActivity$19;->val$generation:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsGeneration:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$5700(Lcom/codearts/xhx/MainActivity;)I

    move-result v1

    if-eq v0, v1, :cond_1a

    goto/16 :goto_107

    .line 1529
    :cond_1a
    nop

    .line 1530
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$result:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_42

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1531
    iget-object v5, v4, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    const/4 v6, 0x1

    if-eqz v5, :cond_40

    iget-object v4, v4, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3e

    goto :goto_40

    :cond_3e
    move v3, v6

    goto :goto_41

    :cond_40
    :goto_40
    move v2, v6

    .line 1532
    :goto_41
    goto :goto_24

    .line 1533
    :cond_42
    if-nez v2, :cond_5a

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_4f

    goto :goto_5a

    .line 1534
    :cond_4f
    if-eqz v3, :cond_63

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v2, 0x0

    # setter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$5802(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/util/List;

    goto :goto_63

    .line 1533
    :cond_5a
    :goto_5a
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$result:Ljava/util/List;

    # setter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$5802(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/util/List;

    .line 1535
    :cond_63
    :goto_63
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # setter for: Lcom/codearts/xhx/MainActivity;->statsLoading:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$5602(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 1537
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$oc:Lcom/codearts/xhx/StatsRepository$Outcome;

    iget v2, v2, Lcom/codearts/xhx/StatsRepository$Outcome;->fresh:I

    # invokes: Lcom/codearts/xhx/MainActivity;->saveStatsSnapshot(Ljava/util/List;I)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$6100(Lcom/codearts/xhx/MainActivity;Ljava/util/List;I)V

    .line 1538
    :cond_87
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1539
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v3, v3, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v3}, Lcom/codearts/xhx/MainActivity;->access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;

    move-result-object v3

    # invokes: Lcom/codearts/xhx/MainActivity;->statsJson(Ljava/util/List;)Ljava/lang/String;
    invoke-static {v2, v3}, Lcom/codearts/xhx/MainActivity;->access$5900(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 1540
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "statsJsonMs="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1541
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushStats(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$6000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1542
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "done totalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$19$2;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-wide v3, v3, Lcom/codearts/xhx/MainActivity$19;->val$t0:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " fresh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$oc:Lcom/codearts/xhx/StatsRepository$Outcome;

    iget v1, v1, Lcom/codearts/xhx/StatsRepository$Outcome;->fresh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$19$2;->val$oc:Lcom/codearts/xhx/StatsRepository$Outcome;

    iget v1, v1, Lcom/codearts/xhx/StatsRepository$Outcome;->hit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " http="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1544
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->httpCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1542
    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1545
    return-void

    .line 1528
    :cond_107
    :goto_107
    return-void
.end method
