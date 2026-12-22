.class Lcom/codearts/xhx/MainActivity$19;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->loadStats(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$base:Ljava/util/HashMap;

.field final synthetic val$generation:I

.field final synthetic val$input:Ljava/util/ArrayList;

.field final synthetic val$seed:Ljava/util/List;

.field final synthetic val$t0:J


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/util/List;IJ)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1508
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$19;->val$input:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$19;->val$base:Ljava/util/HashMap;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$19;->val$seed:Ljava/util/List;

    iput p5, p0, Lcom/codearts/xhx/MainActivity$19;->val$generation:I

    iput-wide p6, p0, Lcom/codearts/xhx/MainActivity$19;->val$t0:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1510
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19;->val$input:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$19;->val$base:Ljava/util/HashMap;

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$19;->val$seed:Ljava/util/List;

    new-instance v5, Lcom/codearts/xhx/MainActivity$19$1;

    invoke-direct {v5, p0}, Lcom/codearts/xhx/MainActivity$19$1;-><init>(Lcom/codearts/xhx/MainActivity$19;)V

    .line 1511
    const-wide/32 v2, 0x927c0

    invoke-static/range {v0 .. v5}, Lcom/codearts/xhx/StatsRepository;->loadDirtyEx(Ljava/util/List;Ljava/util/Map;JLjava/util/List;Lcom/codearts/xhx/StatsRepository$Sink;)Lcom/codearts/xhx/StatsRepository$Outcome;

    move-result-object v0

    .line 1524
    iget-object v1, v0, Lcom/codearts/xhx/StatsRepository$Outcome;->list:Ljava/util/List;

    .line 1525
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadReturn ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/codearts/xhx/MainActivity$19;->val$t0:J

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1526
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/codearts/xhx/MainActivity$19$2;

    invoke-direct {v3, p0, v1, v0}, Lcom/codearts/xhx/MainActivity$19$2;-><init>(Lcom/codearts/xhx/MainActivity$19;Ljava/util/List;Lcom/codearts/xhx/StatsRepository$Outcome;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1547
    return-void
.end method
