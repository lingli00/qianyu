.class Lcom/codearts/xhx/StatsRepository$AccountStats$1;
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
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/StatsRepository$AccountStats;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 2

    .line 982
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats$1;->this$0:Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 982
    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository$AccountStats$1;->compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .registers 7

    .line 985
    const-string v0, "created_at"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    .line 986
    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p2

    .line 987
    const-wide v0, 0x7fffffffffffffffL

    if-nez p1, :cond_1d

    move-wide v2, v0

    goto :goto_21

    :cond_1d
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 988
    :goto_21
    if-nez p2, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 989
    :goto_28
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method
