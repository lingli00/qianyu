.class Lcom/codearts/xhx/StatsRepository$AccountStats$3;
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
        "Lcom/codearts/xhx/StatsRepository$ExpiryItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/StatsRepository$AccountStats;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 2

    .line 1062
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats$3;->this$0:Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/codearts/xhx/StatsRepository$ExpiryItem;Lcom/codearts/xhx/StatsRepository$ExpiryItem;)I
    .registers 5

    .line 1065
    iget-wide v0, p1, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    iget-wide p1, p2, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1062
    check-cast p1, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    check-cast p2, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    invoke-virtual {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository$AccountStats$3;->compare(Lcom/codearts/xhx/StatsRepository$ExpiryItem;Lcom/codearts/xhx/StatsRepository$ExpiryItem;)I

    move-result p1

    return p1
.end method
