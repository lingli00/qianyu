.class Lcom/codearts/xhx/StatsRepository$1$1;
.super Ljava/lang/Object;
.source "StatsRepository.java"

# interfaces
.implements Lcom/codearts/xhx/CheckinGate$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/StatsRepository$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/codearts/xhx/CheckinGate$Task<",
        "Lcom/codearts/xhx/StatsRepository$AccountStats;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/StatsRepository$1;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/StatsRepository$1;)V
    .registers 2

    .line 259
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$1$1;->this$0:Lcom/codearts/xhx/StatsRepository$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Lcom/codearts/xhx/StatsRepository$AccountStats;
    .registers 4

    .line 260
    iget-object v0, p0, Lcom/codearts/xhx/StatsRepository$1$1;->this$0:Lcom/codearts/xhx/StatsRepository$1;

    iget-object v0, v0, Lcom/codearts/xhx/StatsRepository$1;->val$account:[Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/StatsRepository$1$1;->this$0:Lcom/codearts/xhx/StatsRepository$1;

    iget-wide v1, v1, Lcom/codearts/xhx/StatsRepository$1;->val$now:J

    # invokes: Lcom/codearts/xhx/StatsRepository;->loadAccount([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/StatsRepository;->access$300([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic run()Ljava/lang/Object;
    .registers 2

    .line 259
    invoke-virtual {p0}, Lcom/codearts/xhx/StatsRepository$1$1;->run()Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object v0

    return-object v0
.end method
