.class Lcom/codearts/xhx/MainActivity$19$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/StatsRepository$Sink;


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


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$19;)V
    .registers 2

    .line 1511
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccount(ILcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 5

    .line 1513
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->destroyed:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5500(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsLoading:Z
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5600(Lcom/codearts/xhx/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget v0, v0, Lcom/codearts/xhx/MainActivity$19;->val$generation:I

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsGeneration:I
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$5700(Lcom/codearts/xhx/MainActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_5e

    .line 1515
    :cond_23
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;

    move-result-object v0

    .line 1516
    if-eqz v0, :cond_5d

    if-ltz p1, :cond_5d

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_36

    goto :goto_5d

    .line 1517
    :cond_36
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1519
    invoke-interface {v1, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1520
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # setter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {p1, v1}, Lcom/codearts/xhx/MainActivity;->access$5802(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/util/List;

    .line 1521
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object p2, p2, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$19$1;->this$1:Lcom/codearts/xhx/MainActivity$19;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$19;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;

    move-result-object v0

    # invokes: Lcom/codearts/xhx/MainActivity;->statsJson(Ljava/util/List;)Ljava/lang/String;
    invoke-static {p2, v0}, Lcom/codearts/xhx/MainActivity;->access$5900(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/codearts/xhx/MainActivity;->pushStats(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$6000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1522
    return-void

    .line 1516
    :cond_5d
    :goto_5d
    return-void

    .line 1513
    :cond_5e
    :goto_5e
    return-void
.end method
