.class public final Lcom/codearts/xhx/StatsRepository$AccountStats;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AccountStats"
.end annotation


# instance fields
.field public final alias:Ljava/lang/String;

.field public final dailyUsage:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$DailyUsage;",
            ">;"
        }
    .end annotation
.end field

.field public error:Ljava/lang/String;

.field public expiry24h:J

.field public expiry3d:J

.field public expiry7d:J

.field public final expiryItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$ExpiryItem;",
            ">;"
        }
    .end annotation
.end field

.field public fetchedAt:J

.field public final key:Ljava/lang/String;

.field public final manualAbnormal:Z

.field public minExpireMs:J

.field public final providerId:Ljava/lang/String;

.field private final raw:[Ljava/lang/String;

.field public final source:Ljava/lang/String;

.field public todayEarn:J

.field public todayIn:J

.field public todayUse:J

.field public totalUsage:J

.field public usageCount:I


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 13

    .line 945
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 925
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->dailyUsage:Ljava/util/List;

    .line 926
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    .line 946
    const-string v0, ""

    if-nez p1, :cond_16

    move-object p1, v0

    :cond_16
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    .line 947
    if-nez p2, :cond_1b

    move-object p2, v0

    :cond_1b
    iput-object p2, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    .line 948
    if-eqz p3, :cond_25

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_27

    :cond_25
    const-string p3, "xhx"

    :cond_27
    iput-object p3, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    .line 949
    if-eqz p4, :cond_31

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_33

    :cond_31
    const-string p4, "\u5b98\u7f51\u767b\u5f55"

    :cond_33
    iput-object p4, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->source:Ljava/lang/String;

    .line 950
    iput-boolean p5, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->manualAbnormal:Z

    .line 951
    iget-object v4, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    iget-object v5, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->source:Ljava/lang/String;

    .line 952
    invoke-static {p5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    const-string v0, ""

    const-string v1, ""

    const-string v2, ""

    const-string v3, ""

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->raw:[Ljava/lang/String;

    .line 953
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/StatsRepository$1;)V
    .registers 7

    .line 903
    invoke-direct/range {p0 .. p5}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>([Ljava/lang/String;)V
    .registers 8

    .line 928
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 925
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->dailyUsage:Ljava/util/List;

    .line 926
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    .line 929
    const/4 v0, 0x0

    # invokes: Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p1, v0}, Lcom/codearts/xhx/StatsRepository;->access$900([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    .line 930
    const/4 v1, 0x2

    # invokes: Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p1, v1}, Lcom/codearts/xhx/StatsRepository;->access$900([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 931
    const/4 v2, 0x3

    # invokes: Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p1, v2}, Lcom/codearts/xhx/StatsRepository;->access$900([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 932
    const/4 v3, 0x4

    # invokes: Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p1, v3}, Lcom/codearts/xhx/StatsRepository;->access$900([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 933
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "xhx"

    if-nez v4, :cond_30

    move-object v3, v5

    :cond_30
    iput-object v3, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    .line 934
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_39

    move-object v1, v2

    .line 936
    :cond_39
    iget-object v2, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    goto :goto_5b

    :cond_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_5b
    iput-object v1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    .line 937
    const/4 v1, 0x5

    # invokes: Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p1, v1}, Lcom/codearts/xhx/StatsRepository;->access$900([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 938
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_6a

    const-string v1, "\u5b98\u7f51\u767b\u5f55"

    :cond_6a
    iput-object v1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->source:Ljava/lang/String;

    .line 939
    if-eqz p1, :cond_7e

    array-length v1, p1

    const/4 v2, 0x6

    if-le v1, v2, :cond_7e

    .line 940
    # invokes: Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {p1, v2}, Lcom/codearts/xhx/StatsRepository;->access$900([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7e

    const/4 v0, 0x1

    goto :goto_7f

    :cond_7e
    nop

    :goto_7f
    iput-boolean v0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->manualAbnormal:Z

    .line 941
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->raw:[Ljava/lang/String;

    .line 942
    return-void
.end method

.method synthetic constructor <init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V
    .registers 3

    .line 903
    invoke-direct {p0, p1}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/codearts/xhx/StatsRepository$AccountStats;J)V
    .registers 3

    .line 903
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository$AccountStats;->stamp(J)V

    return-void
.end method

.method static synthetic access$500(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V
    .registers 4

    .line 903
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/StatsRepository$AccountStats;->applyItems(Lorg/json/JSONArray;J)V

    return-void
.end method

.method static synthetic access$600(Lcom/codearts/xhx/StatsRepository$AccountStats;)[Ljava/lang/String;
    .registers 1

    .line 903
    iget-object p0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->raw:[Ljava/lang/String;

    return-object p0
.end method

.method private applyItems(Lorg/json/JSONArray;J)V
    .registers 34

    .line 970
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 971
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    iput v5, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->usageCount:I

    .line 972
    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    .line 973
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd"

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 974
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 977
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 978
    const/4 v10, 0x0

    :goto_2b
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_3f

    .line 979
    move-object/from16 v11, p1

    invoke-virtual {v11, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 980
    if-eqz v12, :cond_3c

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 978
    :cond_3c
    add-int/lit8 v10, v10, 0x1

    goto :goto_2b

    .line 982
    :cond_3f
    new-instance v10, Lcom/codearts/xhx/StatsRepository$AccountStats$1;

    invoke-direct {v10, v0}, Lcom/codearts/xhx/StatsRepository$AccountStats$1;-><init>(Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    invoke-static {v8, v10}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 993
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 994
    const/4 v11, 0x0

    :goto_4d
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v12

    const-wide/16 v14, 0x0

    if-ge v11, v12, :cond_175

    .line 995
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/json/JSONObject;

    .line 996
    const-string v9, "points"

    invoke-virtual {v12, v9, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 997
    cmp-long v9, v1, v14

    move-wide/from16 v16, v14

    const-string v14, "grant_at"

    const-string v15, "created_at"

    const-string v13, ""

    if-gez v9, :cond_fb

    .line 998
    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    .line 999
    move-wide/from16 v18, v1

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    add-long v1, v1, v18

    iput-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    .line 1000
    invoke-virtual {v12, v15, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1001
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_8b

    .line 1002
    invoke-virtual {v12, v14, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1004
    :cond_8b
    invoke-static {v1}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    .line 1005
    if-eqz v1, :cond_c2

    .line 1006
    new-instance v2, Ljava/util/Date;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-direct {v2, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 1007
    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 1008
    if-nez v2, :cond_a9

    move-wide/from16 v12, v16

    goto :goto_ad

    :cond_a9
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    :goto_ad
    add-long v12, v12, v18

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1009
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c2

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayUse:J

    add-long v1, v1, v18

    iput-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayUse:J

    .line 1012
    :cond_c2
    nop

    .line 1013
    new-instance v1, Lcom/codearts/xhx/StatsRepository$AccountStats$2;

    invoke-direct {v1, v0}, Lcom/codearts/xhx/StatsRepository$AccountStats$2;-><init>(Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    invoke-static {v10, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1022
    move-wide/from16 v1, v18

    const/4 v9, 0x0

    :goto_ce
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v9, v12, :cond_f7

    cmp-long v12, v1, v16

    if-lez v12, :cond_f7

    .line 1023
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/codearts/xhx/StatsRepository$Grant;

    .line 1024
    iget-wide v13, v12, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    cmp-long v13, v13, v16

    if-gtz v13, :cond_e5

    goto :goto_f4

    .line 1025
    :cond_e5
    iget-wide v13, v12, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    invoke-static {v1, v2, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    .line 1026
    move-wide/from16 v18, v1

    iget-wide v1, v12, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    sub-long/2addr v1, v13

    iput-wide v1, v12, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    .line 1027
    sub-long v1, v18, v13

    .line 1022
    :goto_f4
    add-int/lit8 v9, v9, 0x1

    goto :goto_ce

    .line 1029
    :cond_f7
    move-wide/from16 v18, v3

    goto/16 :goto_16d

    :cond_fb
    if-lez v9, :cond_16b

    .line 1030
    invoke-virtual {v12, v15, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1031
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_10f

    invoke-virtual {v12, v14, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1032
    :cond_10f
    invoke-static {v9}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    .line 1033
    if-eqz v9, :cond_135

    new-instance v14, Ljava/util/Date;

    move-wide/from16 v18, v3

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-direct {v14, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v14}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_137

    .line 1034
    iget-wide v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayEarn:J

    add-long/2addr v3, v1

    iput-wide v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayEarn:J

    .line 1035
    iget-wide v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    add-long/2addr v3, v1

    iput-wide v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    goto :goto_137

    .line 1033
    :cond_135
    move-wide/from16 v18, v3

    .line 1037
    :cond_137
    :goto_137
    new-instance v3, Lcom/codearts/xhx/StatsRepository$Grant;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/codearts/xhx/StatsRepository$Grant;-><init>(Lcom/codearts/xhx/StatsRepository$1;)V

    .line 1038
    iput-wide v1, v3, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    .line 1039
    const-string v1, "expire_at"

    invoke-virtual {v12, v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, v3, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    .line 1040
    invoke-virtual {v12, v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lcom/codearts/xhx/StatsRepository$Grant;->expireRaw:Ljava/lang/String;

    .line 1041
    const-string v1, "event_name"

    invoke-virtual {v12, v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lcom/codearts/xhx/StatsRepository$Grant;->name:Ljava/lang/String;

    .line 1042
    if-nez v9, :cond_161

    const-wide v1, 0x7fffffffffffffffL

    goto :goto_165

    :cond_161
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_165
    iput-wide v1, v3, Lcom/codearts/xhx/StatsRepository$Grant;->createdAt:J

    .line 1043
    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16d

    .line 1029
    :cond_16b
    move-wide/from16 v18, v3

    .line 994
    :goto_16d
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v1, p2

    move-wide/from16 v3, v18

    goto/16 :goto_4d

    .line 1047
    :cond_175
    move-wide/from16 v18, v3

    move-wide/from16 v16, v14

    const/4 v9, 0x0

    :goto_17a
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v9, v1, :cond_208

    .line 1048
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codearts/xhx/StatsRepository$Grant;

    .line 1049
    iget-wide v2, v1, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    cmp-long v2, v2, v16

    if-lez v2, :cond_204

    iget-object v2, v1, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    if-eqz v2, :cond_204

    iget-object v2, v1, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, p2

    if-gtz v2, :cond_19b

    goto :goto_204

    .line 1050
    :cond_19b
    iget-object v2, v1, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v2, p2

    .line 1051
    sget-object v4, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x18

    invoke-virtual {v4, v6, v7}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    cmp-long v4, v2, v6

    if-gtz v4, :cond_1b6

    iget-wide v6, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    iget-wide v11, v1, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    add-long/2addr v6, v11

    iput-wide v6, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 1052
    :cond_1b6
    sget-object v4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x3

    invoke-virtual {v4, v6, v7}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    cmp-long v4, v2, v6

    if-gtz v4, :cond_1c9

    iget-wide v6, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    iget-wide v11, v1, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    add-long/2addr v6, v11

    iput-wide v6, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 1053
    :cond_1c9
    sget-object v4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x7

    invoke-virtual {v4, v6, v7}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    cmp-long v2, v2, v6

    if-gtz v2, :cond_204

    .line 1054
    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    add-long/2addr v2, v6

    iput-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 1055
    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v20, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    iget-object v4, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$Grant;->left:J

    iget-object v8, v1, Lcom/codearts/xhx/StatsRepository$Grant;->expireRaw:Ljava/lang/String;

    iget-object v11, v1, Lcom/codearts/xhx/StatsRepository$Grant;->name:Ljava/lang/String;

    iget-object v1, v1, Lcom/codearts/xhx/StatsRepository$Grant;->expireAt:Ljava/lang/Long;

    .line 1056
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v27

    const/16 v29, 0x0

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-wide/from16 v23, v6

    move-object/from16 v25, v8

    move-object/from16 v26, v11

    invoke-direct/range {v20 .. v29}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    .line 1055
    move-object/from16 v1, v20

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1047
    :cond_204
    :goto_204
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_17a

    .line 1059
    :cond_208
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_210
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_238

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1060
    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->dailyUsage:Ljava/util/List;

    new-instance v4, Lcom/codearts/xhx/StatsRepository$DailyUsage;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    const/4 v2, 0x0

    invoke-direct {v4, v5, v6, v7, v2}, Lcom/codearts/xhx/StatsRepository$DailyUsage;-><init>(Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1061
    goto :goto_210

    .line 1062
    :cond_238
    iget-object v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v2, Lcom/codearts/xhx/StatsRepository$AccountStats$3;

    invoke-direct {v2, v0}, Lcom/codearts/xhx/StatsRepository$AccountStats$3;-><init>(Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1068
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v18

    invoke-static {v1, v2}, Lcom/codearts/xhx/StatsTrace;->addParse(J)V

    .line 1069
    return-void
.end method

.method private stamp(J)V
    .registers 8

    .line 961
    iput-wide p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    .line 962
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    .line 963
    const/4 v0, 0x0

    :goto_7
    iget-object v1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    .line 964
    iget-object v1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    iget-wide v1, v1, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    .line 965
    cmp-long v3, v1, p1

    if-lez v3, :cond_2b

    iget-wide v3, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    cmp-long v3, v3, p1

    if-eqz v3, :cond_29

    iget-wide v3, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    cmp-long v3, v1, v3

    if-gez v3, :cond_2b

    :cond_29
    iput-wide v1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    .line 963
    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 967
    :cond_2e
    return-void
.end method


# virtual methods
.method public isSuccess()Z
    .registers 2

    .line 956
    iget-object v0, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
