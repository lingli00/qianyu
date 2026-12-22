.class Lcom/codearts/xhx/StatsRepository$AccountStats$2;
.super Ljava/lang/Object;
.source "StatsRepository.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/StatsRepository$AccountStats;->applyItems(Lorg/json/JSONArray;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/codearts/xhx/StatsRepository$Grant;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/StatsRepository$AccountStats;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 2

    .line 1013
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats$2;->this$0:Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/codearts/xhx/StatsRepository$Grant;Lcom/codearts/xhx/StatsRepository$Grant;)I
    .registers 8

    .line 1016
    iget-object v0, p1, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    const-wide v1, 0x7fffffffffffffffL

    if-nez v0, :cond_b

    move-wide v3, v1

    goto :goto_11

    :cond_b
    iget-object v0, p1, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 1017
    :goto_11
    iget-object v0, p2, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    if-nez v0, :cond_16

    goto :goto_1c

    :cond_16
    iget-object v0, p2, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 1018
    :goto_1c
    cmp-long v0, v3, v1

    if-eqz v0, :cond_25

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1

    .line 1019
    :cond_25
    iget-wide v0, p1, Lcom/codearts/xhx/StatsRepository$Grant;->createdAt:J

    iget-wide p1, p2, Lcom/codearts/xhx/StatsRepository$Grant;->createdAt:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1013
    check-cast p1, Lcom/codearts/xhx/StatsRepository$Grant;

    check-cast p2, Lcom/codearts/xhx/StatsRepository$Grant;

    invoke-virtual {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository$AccountStats$2;->compare(Lcom/codearts/xhx/StatsRepository$Grant;Lcom/codearts/xhx/StatsRepository$Grant;)I

    move-result p1

    return p1
.end method
