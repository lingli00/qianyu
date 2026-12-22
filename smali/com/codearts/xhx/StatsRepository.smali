.class public final Lcom/codearts/xhx/StatsRepository;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/StatsRepository$AccountStats;,
        Lcom/codearts/xhx/StatsRepository$Spec;,
        Lcom/codearts/xhx/StatsRepository$Sink;,
        Lcom/codearts/xhx/StatsRepository$Outcome;,
        Lcom/codearts/xhx/StatsRepository$ExpiryItem;,
        Lcom/codearts/xhx/StatsRepository$Fetch;,
        Lcom/codearts/xhx/StatsRepository$DailyUsage;,
        Lcom/codearts/xhx/StatsRepository$Grant;
    }
.end annotation


# static fields
.field private static final BALANCE_ONLY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final BILLS_URL:Ljava/lang/String; = "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=100&type=all"

.field private static final BILLS_URL_300:Ljava/lang/String; = "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=300&type=all"

.field private static final BILLS_URL_V1:Ljava/lang/String; = "https://xiaohuanxiong.com/api/web/points/v1/bills?paging.limit=100&type=all"

.field private static final MAX_PARALLEL:I = 0x4

.field private static final SPECS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$Spec;",
            ">;"
        }
    .end annotation
.end field

.field private static final TIMEOUT_MS:I = 0x3a98

.field private static final UTF_8:Ljava/nio/charset/Charset;

.field public static final WINDOW_DUMATE_DAYS:I = 0x9

.field public static final WINDOW_HUAWEI_DAYS:I = 0x9

.field public static final WINDOW_LONG_DAYS:I = 0x190

.field public static final WINDOW_MINIMAX_DAYS:I = 0x20

.field public static final WINDOW_NONE_DAYS:I = 0x0

.field public static final WINDOW_TELEAGENT_DAYS:I = 0x20

.field public static final WINDOW_TRAE_DAYS:I = 0x9

.field public static final WINDOW_WB_DAYS:I = 0x9

.field public static final WINDOW_XHX_DAYS:I = 0x9


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 43
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/StatsRepository;->UTF_8:Ljava/nio/charset/Charset;

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codearts/xhx/StatsRepository;->SPECS:Ljava/util/Map;

    .line 80
    new-instance v1, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v5, "setting_info.data.available_points"

    const/4 v6, 0x1

    const-string v2, "xhx"

    const/4 v3, 0x7

    const/16 v4, 0x9

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v1}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 81
    new-instance v2, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v6, "Packages[].CycleRemainCapacity"

    const/4 v7, 0x0

    const-string v3, "workbuddy"

    const/4 v4, 0x7

    const/16 v5, 0x9

    invoke-direct/range {v2 .. v7}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v2}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 82
    new-instance v3, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v7, "total_balance"

    const/4 v8, 0x0

    const-string v4, "trae-cn"

    const/4 v5, 0x7

    const/16 v6, 0x9

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v3}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 83
    new-instance v4, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v8, "quota_overview.result.totalPoints"

    const/4 v9, 0x0

    const-string v5, "dumate"

    const/4 v6, 0x7

    const/16 v7, 0x9

    invoke-direct/range {v4 .. v9}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v4}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 84
    new-instance v5, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v9, "package_credit_remain"

    const/4 v10, 0x0

    const-string v6, "huawei"

    const/4 v7, 0x7

    const/16 v8, 0x9

    invoke-direct/range {v5 .. v10}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v5}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 85
    new-instance v6, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v10, "op_credit_summary.total_remaining_amount"

    const/4 v11, 0x0

    const-string v7, "minimax"

    const/16 v8, 0x1e

    const/16 v9, 0x20

    invoke-direct/range {v6 .. v11}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v6}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 86
    new-instance v0, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v4, "points/detail.data.pointsBalance"

    const/4 v5, 0x0

    const-string v1, "teleagent"

    const/16 v2, 0x1e

    const/16 v3, 0x20

    invoke-direct/range {v0 .. v5}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v0}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 87
    new-instance v1, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v5, "usageDoc.total"

    const/4 v6, 0x0

    const-string v2, "qoder"

    const/4 v3, 0x7

    const/16 v4, 0x9

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v1}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 88
    new-instance v2, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v6, "member_info.left_score"

    const/4 v7, 0x0

    const-string v3, "zhipu"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v2}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 89
    new-instance v3, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v7, "points-summary"

    const/4 v8, 0x0

    const-string v4, "loomy"

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v3}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 90
    new-instance v4, Lcom/codearts/xhx/StatsRepository$Spec;

    const-string v8, "/points/v1/balance"

    const/4 v9, 0x0

    const-string v5, "astudio"

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-static {v4}, Lcom/codearts/xhx/StatsRepository;->put(Lcom/codearts/xhx/StatsRepository$Spec;)V

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    .line 103
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "xhx"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "workbuddy"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "trae-cn"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "dumate"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "huawei"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "minimax"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "teleagent"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "qoder"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "loomy"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    const-string v1, "astudio"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    return-void
.end method

.method static synthetic access$000(I)J
    .registers 3

    .line 35
    invoke-static {p0}, Lcom/codearts/xhx/StatsRepository;->windowMs(I)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$300([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;
    .registers 3

    .line 35
    invoke-static {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository;->loadAccount([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-static {p0}, Lcom/codearts/xhx/StatsRepository;->readBody(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900([Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    .line 35
    invoke-static {p0, p1}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static applyGeneric(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V
    .registers 30

    .line 566
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    if-nez v1, :cond_9

    return-void

    .line 567
    :cond_9
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 568
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd"

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    .line 569
    const/4 v7, 0x0

    :goto_20
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_e4

    .line 570
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 571
    if-nez v8, :cond_2e

    goto/16 :goto_dc

    .line 572
    :cond_2e
    const-string v9, "points"

    const-wide/16 v10, 0x0

    invoke-virtual {v8, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 573
    const-string v9, "used"

    invoke-virtual {v8, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 574
    sub-long v1, v12, v14

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    const-string v3, "remaining"

    invoke-virtual {v8, v3, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v19

    .line 575
    const-string v1, "grant"

    const-string v2, ""

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 576
    const-string v3, "expire"

    invoke-virtual {v8, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 577
    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    add-long/2addr v2, v14

    iput-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    .line 579
    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6b

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayEarn:J

    add-long/2addr v1, v12

    iput-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayEarn:J

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    add-long/2addr v1, v12

    iput-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    .line 580
    :cond_6b
    invoke-static/range {v21 .. v21}, Lcom/codearts/xhx/StatsRepository;->parseAny(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    .line 581
    cmp-long v2, v19, v10

    if-lez v2, :cond_dc

    if-eqz v1, :cond_dc

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, p2

    if-gtz v2, :cond_7e

    goto :goto_dc

    .line 582
    :cond_7e
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v2, p2

    .line 583
    sget-object v9, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x18

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v9, v2, v9

    if-gtz v9, :cond_96

    iget-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    add-long v9, v9, v19

    iput-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 584
    :cond_96
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x3

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v9, v2, v9

    if-gtz v9, :cond_a8

    iget-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    add-long v9, v9, v19

    iput-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 585
    :cond_a8
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x7

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v2, v2, v9

    if-gtz v2, :cond_dc

    .line 586
    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    add-long v2, v2, v19

    iput-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 587
    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v16, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    iget-object v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    .line 588
    const-string v10, "name"

    const-string v11, "\u79ef\u5206\u5238"

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v23

    const/16 v25, 0x0

    move-object/from16 v17, v3

    move-object/from16 v18, v9

    invoke-direct/range {v16 .. v25}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    .line 587
    move-object/from16 v1, v16

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 569
    :cond_dc
    :goto_dc
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    goto/16 :goto_20

    .line 591
    :cond_e4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Lcom/codearts/xhx/StatsTrace;->addParse(J)V

    .line 592
    return-void
.end method

.method private static applyItemExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V
    .registers 23

    .line 631
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_7

    return-void

    .line 632
    :cond_7
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 633
    const/4 v4, 0x0

    :goto_c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_b4

    .line 634
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 635
    if-nez v5, :cond_1a

    goto/16 :goto_b0

    .line 636
    :cond_1a
    const-string v6, "points"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 637
    const-string v6, "expire"

    const-string v9, ""

    invoke-virtual {v5, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 638
    invoke-static {v14}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    .line 639
    const-string v9, "expireDays"

    invoke-virtual {v5, v9, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 640
    if-nez v6, :cond_4b

    cmp-long v11, v9, v7

    if-lez v11, :cond_4b

    .line 641
    sget-object v6, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    move-wide v15, v7

    const-wide/16 v7, 0x1

    invoke-virtual {v6, v7, v8}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    mul-long/2addr v9, v6

    add-long v9, p2, v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    goto :goto_4c

    .line 640
    :cond_4b
    move-wide v15, v7

    .line 643
    :goto_4c
    cmp-long v7, v12, v15

    if-lez v7, :cond_b0

    if-eqz v6, :cond_b0

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v7, p2

    if-gtz v7, :cond_5b

    goto :goto_b0

    .line 644
    :cond_5b
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long v7, v7, p2

    .line 645
    sget-object v9, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x18

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v9, v7, v9

    if-gtz v9, :cond_72

    iget-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    add-long/2addr v9, v12

    iput-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 646
    :cond_72
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x3

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v9, v7, v9

    if-gtz v9, :cond_83

    iget-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    add-long/2addr v9, v12

    iput-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 647
    :cond_83
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x7

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-gtz v7, :cond_b0

    .line 648
    iget-wide v7, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    add-long/2addr v7, v12

    iput-wide v7, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 649
    iget-object v7, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v9, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    iget-object v10, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    iget-object v11, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    .line 650
    const-string v8, "name"

    const-string v15, "\u79ef\u5206\u5305"

    invoke-virtual {v5, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    const/16 v18, 0x0

    invoke-direct/range {v9 .. v18}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    .line 649
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 633
    :cond_b0
    :goto_b0
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_c

    .line 653
    :cond_b4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/codearts/xhx/StatsTrace;->addParse(J)V

    .line 654
    return-void
.end method

.method private static applyOf(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)Lcom/codearts/xhx/StatsRepository$AccountStats;
    .registers 6

    .line 540
    new-instance v0, Lcom/codearts/xhx/StatsRepository$AccountStats;

    # getter for: Lcom/codearts/xhx/StatsRepository$AccountStats;->raw:[Ljava/lang/String;
    invoke-static {p0}, Lcom/codearts/xhx/StatsRepository$AccountStats;->access$600(Lcom/codearts/xhx/StatsRepository$AccountStats;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 541
    invoke-static {v0, p1, p2, p3}, Lcom/codearts/xhx/StatsRepository;->applyWorkBuddyExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 542
    return-object v0
.end method

.method private static applyWorkBuddyExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V
    .registers 23

    .line 609
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 610
    const/4 v3, 0x0

    :goto_7
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_93

    .line 611
    move-object/from16 v4, p1

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 612
    if-nez v5, :cond_17

    goto/16 :goto_8f

    .line 613
    :cond_17
    const-string v6, "points"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 614
    const-string v6, "expire"

    const-string v9, ""

    invoke-virtual {v5, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 615
    invoke-static {v14}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    .line 616
    cmp-long v7, v12, v7

    if-lez v7, :cond_8f

    if-eqz v6, :cond_8f

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v7, p2

    if-gtz v7, :cond_3a

    goto :goto_8f

    .line 617
    :cond_3a
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long v7, v7, p2

    .line 618
    sget-object v9, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x18

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v9, v7, v9

    if-gtz v9, :cond_51

    iget-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    add-long/2addr v9, v12

    iput-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 619
    :cond_51
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x3

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v9, v7, v9

    if-gtz v9, :cond_62

    iget-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    add-long/2addr v9, v12

    iput-wide v9, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 620
    :cond_62
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v10, 0x7

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-gtz v7, :cond_8f

    .line 621
    iget-wide v7, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    add-long/2addr v7, v12

    iput-wide v7, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 622
    iget-object v7, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v9, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    iget-object v10, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    iget-object v11, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    .line 623
    const-string v8, "name"

    const-string v15, "\u79ef\u5206\u5305"

    invoke-virtual {v5, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    const/16 v18, 0x0

    invoke-direct/range {v9 .. v18}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    .line 622
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 610
    :cond_8f
    :goto_8f
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_7

    .line 626
    :cond_93
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-static {v3, v4}, Lcom/codearts/xhx/StatsTrace;->addParse(J)V

    .line 627
    return-void
.end method

.method public static balanceBefore(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 19

    .line 757
    move-object/from16 v0, p1

    const-string v1, "has_more"

    const-string v2, "next_cursor"

    const-string v3, "data"

    const-string v4, "HTTP:"

    const-string v5, ""

    const-string v6, "xhx"

    move-object/from16 v7, p0

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_167

    if-eqz v0, :cond_167

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_20

    goto/16 :goto_167

    .line 759
    :cond_20
    :try_start_20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v6, v7, v8}, Lcom/codearts/xhx/StatsRepository;->windowCutoff(Ljava/lang/String;J)J

    move-result-wide v6

    .line 760
    const-string v8, "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=100&type=all"

    .line 761
    const/4 v9, 0x0

    move v10, v9

    :goto_2c
    const/4 v11, 0x2

    if-ge v10, v11, :cond_165

    .line 762
    invoke-static {v8, v0}, Lcom/codearts/xhx/StatsRepository;->fetchBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 763
    if-nez v11, :cond_36

    return p2

    .line 764
    :cond_36
    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_56

    .line 765
    const-string v12, "HTTP:403"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4e

    const-string v12, "HTTP:429"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4d

    goto :goto_4e

    .line 766
    :cond_4d
    return p2

    .line 765
    :cond_4e
    :goto_4e
    const-wide/16 v11, 0x384

    invoke-static {v11, v12}, Lcom/codearts/xhx/StatsRepository;->sleep(J)V

    .line 761
    add-int/lit8 v10, v10, 0x1

    goto :goto_2c

    .line 768
    :cond_56
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_5f} :catch_164

    .line 769
    const-string v12, "items"

    if-nez v10, :cond_65

    const/4 v13, 0x0

    goto :goto_69

    :cond_65
    :try_start_65
    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    .line 770
    :goto_69
    if-nez v13, :cond_6c

    return p2

    .line 771
    :cond_6c
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    .line 772
    move v15, v9

    :goto_72
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v15, v11, :cond_82

    invoke-virtual {v13, v15}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v14, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v15, v15, 0x1

    goto :goto_72

    .line 773
    :cond_82
    invoke-static {v13, v6, v7}, Lcom/codearts/xhx/StatsRepository;->pageAllBeforeCutoff(Lorg/json/JSONArray;J)Z

    move-result v11

    .line 774
    invoke-virtual {v10, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 775
    invoke-virtual {v10, v1, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    .line 776
    move v15, v9

    :goto_8f
    if-eqz v10, :cond_fd

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_fd

    const/16 v10, 0x3c

    if-ge v15, v10, :cond_fd

    if-nez v11, :cond_fd

    .line 777
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "&cursor="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "UTF-8"

    invoke-static {v13, v11}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v0}, Lcom/codearts/xhx/StatsRepository;->fetchBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 778
    if-eqz v10, :cond_fd

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_c7

    goto :goto_fd

    .line 779
    :cond_c7
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 780
    if-nez v10, :cond_d4

    const/4 v11, 0x0

    goto :goto_d8

    :cond_d4
    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 781
    :goto_d8
    if-nez v11, :cond_db

    goto :goto_fd

    .line 782
    :cond_db
    move v13, v9

    :goto_dc
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v13, v9, :cond_ed

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v14, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v13, v13, 0x1

    const/4 v9, 0x0

    goto :goto_dc

    .line 783
    :cond_ed
    invoke-static {v11, v6, v7}, Lcom/codearts/xhx/StatsRepository;->pageAllBeforeCutoff(Lorg/json/JSONArray;J)Z

    move-result v11

    .line 784
    invoke-virtual {v10, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 785
    const/4 v9, 0x0

    invoke-virtual {v10, v1, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    .line 776
    add-int/lit8 v15, v15, 0x1

    goto :goto_8f

    .line 787
    :cond_fd
    :goto_fd
    nop

    .line 788
    nop

    .line 789
    const-wide/high16 v1, -0x8000000000000000L

    move-object v3, v5

    :goto_102
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v9, v4, :cond_14f

    .line 790
    invoke-virtual {v14, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 791
    if-eqz v4, :cond_14c

    const-string v6, "points"

    const-wide/16 v7, 0x0

    invoke-virtual {v4, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v6, v10, v7

    if-gtz v6, :cond_11b

    goto :goto_14c

    .line 792
    :cond_11b
    const-string v6, "created_at"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 793
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_131

    const-string v6, "grant_at"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 794
    :cond_131
    invoke-static {v6}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    .line 795
    if-nez v4, :cond_138

    goto :goto_14c

    .line 796
    :cond_138
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v6, v6, v1

    if-lez v6, :cond_14c

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/codearts/xhx/StatsRepository;->utcStamp(J)Ljava/lang/String;

    move-result-object v3

    .line 789
    :cond_14c
    :goto_14c
    add-int/lit8 v9, v9, 0x1

    goto :goto_102

    .line 798
    :cond_14f
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_156

    return p2

    .line 799
    :cond_156
    const-string v1, "https://xiaohuanxiong.com/api/web/office/v3/setting_info"

    invoke-static {v1, v0}, Lcom/codearts/xhx/StatsRepository$Fetch;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 800
    if-nez v0, :cond_15f

    return p2

    .line 801
    :cond_15f
    invoke-static {v0, v3}, Lcom/codearts/xhx/StatsRepository;->pointsAt(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_163
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_163} :catch_164

    return v0

    .line 803
    :catch_164
    move-exception v0

    :cond_165
    nop

    .line 804
    return p2

    .line 757
    :cond_167
    :goto_167
    return p2
.end method

.method public static balanceOf(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 728
    if-nez p0, :cond_4

    const-string p0, ""

    .line 730
    :cond_4
    const/4 v0, -0x1

    :try_start_5
    const-string v1, "xhx"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 731
    const-string p0, "https://xiaohuanxiong.com/api/web/office/v3/setting_info"

    invoke-static {p0, p1}, Lcom/codearts/xhx/StatsRepository$Fetch;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 732
    if-nez p0, :cond_16

    return v0

    .line 733
    :cond_16
    const-string p1, "\"available_points\"\\s*:\\s*(\\d+)"

    .line 734
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 735
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_2f

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :cond_2f
    return v0

    .line 737
    :cond_30
    const-string v1, "workbuddy"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-static {p1}, Lcom/codearts/xhx/WorkBuddyProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 738
    :cond_3d
    const-string v1, "trae-cn"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-static {p1}, Lcom/codearts/xhx/TraeProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 739
    :cond_4a
    const-string v1, "dumate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-static {p1}, Lcom/codearts/xhx/DumateProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 740
    :cond_57
    const-string v1, "huawei"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-static {p1}, Lcom/codearts/xhx/HuaweiProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 741
    :cond_64
    const-string v1, "teleagent"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-static {p1}, Lcom/codearts/xhx/TeleAgentProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 742
    :cond_71
    const-string v1, "qoder"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7e

    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 743
    :cond_7e
    const-string v1, "zhipu"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b

    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 744
    :cond_8b
    const-string v1, "loomy"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-static {p1}, Lcom/codearts/xhx/LoomyProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 745
    :cond_98
    const-string v1, "astudio"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a5

    invoke-static {p1}, Lcom/codearts/xhx/AStudioProvider;->balance(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 746
    :cond_a5
    const-string v1, "minimax"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b3

    invoke-static {p1}, Lcom/codearts/xhx/MiniMaxProvider;->balance(Ljava/lang/String;)I

    move-result p0
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b1} :catch_b2

    return p0

    .line 747
    :catch_b2
    move-exception p0

    :cond_b3
    nop

    .line 748
    return v0
.end method

.method public static balanceOnly(Ljava/lang/String;)Z
    .registers 2

    .line 117
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->BALANCE_ONLY:Ljava/util/Map;

    if-nez p0, :cond_6

    const-string p0, ""

    :cond_6
    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static cacheJson(Ljava/util/List;)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1113
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1114
    if-eqz p0, :cond_116

    .line 1115
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_116

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1116
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1117
    iget-object v3, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    const-string v4, "alias"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1118
    iget-object v3, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    const-string v5, "key"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1119
    const-string v3, "providerId"

    iget-object v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1120
    const-string v3, "source"

    iget-object v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->source:Ljava/lang/String;

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1121
    const-string v3, "manualAbnormal"

    iget-boolean v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->manualAbnormal:Z

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1122
    const-string v3, "totalUsage"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1123
    const-string v3, "todayEarn"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayEarn:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1124
    const-string v3, "todayUse"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayUse:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1125
    const-string v3, "todayIn"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1126
    const-string v3, "usageCount"

    iget v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->usageCount:I

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1127
    const-string v3, "expiry24h"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1128
    const-string v3, "expiry3d"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1129
    const-string v3, "expiry7d"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1130
    iget-object v3, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    if-nez v3, :cond_7e

    const-string v3, ""

    goto :goto_80

    :cond_7e
    iget-object v3, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    :goto_80
    const-string v6, "error"

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1131
    const-string v3, "fetchedAt"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1132
    const-string v3, "minExpireMs"

    iget-wide v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1133
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 1134
    iget-object v6, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->dailyUsage:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_9e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/codearts/xhx/StatsRepository$DailyUsage;

    .line 1135
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1136
    const-string v9, "date"

    iget-object v10, v7, Lcom/codearts/xhx/StatsRepository$DailyUsage;->date:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1137
    const-string v9, "usage"

    iget-wide v10, v7, Lcom/codearts/xhx/StatsRepository$DailyUsage;->usage:J

    invoke-virtual {v8, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1138
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1139
    goto :goto_9e

    .line 1140
    :cond_c1
    const-string v6, "daily"

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1141
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 1142
    iget-object v1, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    .line 1143
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 1144
    iget-object v8, v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->alias:Ljava/lang/String;

    invoke-virtual {v7, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1145
    iget-object v8, v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->account:Ljava/lang/String;

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1146
    const-string v8, "quantity"

    iget-wide v9, v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1147
    const-string v8, "expireAt"

    iget-object v9, v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAt:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1148
    const-string v8, "eventName"

    iget-object v9, v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->eventName:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1149
    const-string v8, "expireAtMillis"

    iget-wide v9, v6, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1150
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1151
    goto :goto_d1

    .line 1152
    :cond_10c
    const-string v1, "expiryItems"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1153
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1154
    goto/16 :goto_b

    .line 1156
    :cond_116
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static entryJson(Lcom/codearts/xhx/StatsRepository$AccountStats;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1212
    new-instance v0, Lorg/json/JSONArray;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/StatsRepository;->cacheJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static expiryFromPacks(Lorg/json/JSONArray;JJ)Lorg/json/JSONArray;
    .registers 19

    .line 515
    const-string v1, "name"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 516
    if-nez p0, :cond_a

    return-object v2

    .line 517
    :cond_a
    const/4 v0, 0x0

    move v3, v0

    :goto_c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_8b

    .line 518
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 519
    if-nez v0, :cond_1a

    goto/16 :goto_88

    .line 520
    :cond_1a
    const-string v4, ""

    const-string v5, "expire"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 521
    invoke-static {v4}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    .line 522
    const-string v7, "expireSec"

    const-wide/16 v8, 0x0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 523
    if-nez v6, :cond_45

    cmp-long v7, v10, v8

    if-lez v7, :cond_45

    const-wide v6, 0x174876e800L

    cmp-long v6, v10, v6

    if-lez v6, :cond_3e

    goto :goto_41

    :cond_3e
    const-wide/16 v6, 0x3e8

    mul-long/2addr v10, v6

    :goto_41
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 524
    :cond_45
    const-string v7, "remaining"

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    const-string v7, "points"

    invoke-virtual {v0, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 525
    if-eqz v6, :cond_88

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    cmp-long v12, v12, p1

    if-lez v12, :cond_88

    cmp-long v12, v10, v8

    if-gtz v12, :cond_60

    goto :goto_88

    .line 526
    :cond_60
    cmp-long v8, p3, v8

    if-lez v8, :cond_6e

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long/2addr v8, p1

    cmp-long v6, v8, p3

    if-lez v6, :cond_6e

    goto :goto_88

    .line 528
    :cond_6e
    :try_start_6e
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 529
    const-string v8, "\u79ef\u5206\u5305"

    invoke-virtual {v0, v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 530
    invoke-virtual {v6, v7, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 531
    invoke-virtual {v6, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 532
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_85} :catch_86

    goto :goto_87

    .line 533
    :catch_86
    move-exception v0

    :goto_87
    nop

    .line 517
    :cond_88
    :goto_88
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 535
    :cond_8b
    return-object v2
.end method

.method private static fetchBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 657
    const-string v0, "https://xiaohuanxiong.com"

    .line 658
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 660
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11} :catch_be
    .catchall {:try_start_6 .. :try_end_11} :catchall_b7

    .line 661
    :try_start_11
    const-string v2, "GET"

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 662
    const/16 v2, 0x3a98

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 663
    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 664
    const-string v2, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    const-string p1, "X-Client-Platform"

    const-string v2, "web"

    invoke-virtual {p0, p1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 666
    const-string p1, "X-Raccoon-Language"

    const-string v2, "zh"

    invoke-virtual {p0, p1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 667
    const-string p1, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p0, p1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    const-string p1, "Referer"

    const-string v2, "https://xiaohuanxiong.com/work/points"

    invoke-virtual {p0, p1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    const-string p1, "Origin"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_57} :catch_b5
    .catchall {:try_start_11 .. :try_end_57} :catchall_b2

    .line 670
    nop

    .line 671
    :try_start_58
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_60} :catch_61
    .catchall {:try_start_58 .. :try_end_60} :catchall_b2

    goto :goto_63

    :catch_61
    move-exception p1

    move-object p1, v1

    .line 672
    :goto_63
    if-eqz p1, :cond_70

    :try_start_65
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_70

    const-string v0, "Cookie"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 673
    :cond_70
    const-string p1, "X-Requested-With"

    const-string v0, "XMLHttpRequest"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    const-string p1, "User-Agent"

    const-string v0, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 677
    const/16 v0, 0xc8

    if-lt p1, v0, :cond_99

    const/16 v0, 0x12c

    if-lt p1, v0, :cond_8b

    goto :goto_99

    .line 678
    :cond_8b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->readBody(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_93} :catch_b5
    .catchall {:try_start_65 .. :try_end_93} :catchall_b2

    .line 682
    if-eqz p0, :cond_98

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 678
    :cond_98
    return-object p1

    .line 677
    :cond_99
    :goto_99
    :try_start_99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_ac} :catch_b5
    .catchall {:try_start_99 .. :try_end_ac} :catchall_b2

    .line 682
    if-eqz p0, :cond_b1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 677
    :cond_b1
    return-object p1

    .line 682
    :catchall_b2
    move-exception p1

    move-object v1, p0

    goto :goto_b8

    .line 679
    :catch_b5
    move-exception p1

    goto :goto_c0

    .line 682
    :catchall_b7
    move-exception p1

    :goto_b8
    if-eqz v1, :cond_bd

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 683
    :cond_bd
    throw p1

    .line 679
    :catch_be
    move-exception p0

    move-object p0, v1

    .line 680
    :goto_c0
    nop

    .line 682
    if-eqz p0, :cond_c6

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 680
    :cond_c6
    return-object v1
.end method

.method public static fromCheckin([Ljava/lang/String;I)Lcom/codearts/xhx/StatsRepository$AccountStats;
    .registers 6

    .line 339
    const/4 v0, 0x4

    const/4 v1, 0x0

    :try_start_2
    invoke-static {p0, v0}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 340
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    const-string v0, "xhx"

    .line 341
    :cond_e
    invoke-static {v0}, Lcom/codearts/xhx/StatsRepository;->balanceOnly(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    if-gez p1, :cond_17

    goto :goto_30

    .line 342
    :cond_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p0, v2, v3}, Lcom/codearts/xhx/StatsRepository;->loadAccount([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object p0

    .line 343
    if-eqz p0, :cond_2f

    iget-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2b} :catch_31

    if-nez p1, :cond_2e

    goto :goto_2f

    .line 344
    :cond_2e
    return-object p0

    .line 343
    :cond_2f
    :goto_2f
    return-object v1

    .line 341
    :cond_30
    :goto_30
    return-object v1

    .line 345
    :catch_31
    move-exception p0

    .line 346
    return-object v1
.end method

.method public static fromJson(Ljava/lang/String;)Ljava/util/List;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 1242
    const-string v0, "expireAt"

    const/4 v1, 0x0

    if-eqz p0, :cond_156

    :try_start_5
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    move-object/from16 v25, v1

    goto/16 :goto_158

    .line 1243
    :cond_13
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1244
    const-string v3, "accounts"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 1245
    if-nez v3, :cond_25

    return-object v1

    .line 1246
    :cond_25
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 1248
    const/4 v7, 0x0

    move v8, v7

    :goto_30
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v9
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_34} :catch_152

    const-string v10, "key"

    const-string v11, "alias"

    const-wide/16 v12, 0x0

    const-string v14, ""

    if-ge v8, v9, :cond_a9

    .line 1249
    :try_start_3e
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 1250
    if-nez v9, :cond_45

    goto :goto_a6

    .line 1251
    :cond_45
    new-instance v15, Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v9, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-string v10, "providerId"

    const-string v11, "xhx"

    .line 1252
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v10, "source"

    invoke-virtual {v9, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v10, "manualAbnormal"

    .line 1253
    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v20

    const/16 v21, 0x0

    invoke-direct/range {v15 .. v21}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/StatsRepository$1;)V

    .line 1254
    const-string v10, "totalUsage"

    invoke-virtual {v9, v10, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    iput-wide v10, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    .line 1255
    const-string v10, "usageCount"

    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->usageCount:I

    .line 1256
    const-string v10, "expiry24h"

    invoke-virtual {v9, v10, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    iput-wide v10, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 1257
    const-string v10, "expiry3d"

    invoke-virtual {v9, v10, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    iput-wide v10, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 1258
    const-string v10, "expiry7d"

    invoke-virtual {v9, v10, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    iput-wide v10, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 1259
    const-string v10, "error"

    invoke-virtual {v9, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1260
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_9d

    move-object v9, v1

    :cond_9d
    iput-object v9, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 1262
    iput-wide v5, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    .line 1263
    iput-wide v12, v15, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    .line 1264
    invoke-interface {v4, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1248
    :goto_a6
    add-int/lit8 v8, v8, 0x1

    goto :goto_30

    .line 1266
    :cond_a9
    const-string v3, "expiryItems"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1267
    if-eqz v2, :cond_151

    .line 1268
    nop

    :goto_b2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v7, v3, :cond_151

    .line 1269
    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 1270
    if-nez v3, :cond_c4

    move-object/from16 v25, v1

    move-wide/from16 v17, v12

    goto/16 :goto_149

    .line 1271
    :cond_c4
    invoke-virtual {v3, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1272
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cc
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_145

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1273
    iget-object v9, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_e1

    goto :goto_cc

    .line 1274
    :cond_e1
    invoke-virtual {v3, v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    if-nez v9, :cond_ee

    .line 1275
    move-wide/from16 v22, v12

    goto :goto_fc

    :cond_ee
    invoke-virtual {v3, v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    move-wide/from16 v22, v15

    .line 1276
    :goto_fc
    iget-object v9, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v15, Lcom/codearts/xhx/StatsRepository$ExpiryItem;
    :try_end_100
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_100} :catch_152

    move-object/from16 v25, v1

    :try_start_102
    iget-object v1, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    invoke-virtual {v3, v11, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-string v1, "quantity"

    .line 1277
    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v18

    invoke-virtual {v3, v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v1, "eventName"

    .line 1278
    invoke-virtual {v3, v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const/16 v24, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v15 .. v24}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    .line 1276
    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1279
    move-wide/from16 v17, v12

    iget-wide v12, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    cmp-long v1, v12, v17

    if-nez v1, :cond_12b

    goto :goto_135

    .line 1280
    :cond_12b
    cmp-long v1, v22, v17

    if-lez v1, :cond_138

    iget-wide v12, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    cmp-long v1, v22, v12

    if-gez v1, :cond_138

    :goto_135
    move-wide/from16 v12, v22

    goto :goto_13a

    :cond_138
    iget-wide v12, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    :goto_13a
    iput-wide v12, v8, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J
    :try_end_13c
    .catch Ljava/lang/Exception; {:try_start_102 .. :try_end_13c} :catch_143

    .line 1281
    move-object/from16 v5, v16

    move-wide/from16 v12, v17

    move-object/from16 v1, v25

    goto :goto_cc

    .line 1285
    :catch_143
    move-exception v0

    goto :goto_155

    .line 1272
    :cond_145
    move-object/from16 v25, v1

    move-wide/from16 v17, v12

    .line 1268
    :goto_149
    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v12, v17

    move-object/from16 v1, v25

    goto/16 :goto_b2

    .line 1284
    :cond_151
    return-object v4

    .line 1285
    :catch_152
    move-exception v0

    move-object/from16 v25, v1

    .line 1286
    :goto_155
    return-object v25

    .line 1242
    :cond_156
    move-object/from16 v25, v1

    :goto_158
    return-object v25
.end method

.method public static load(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 191
    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    invoke-static {p0, v0, v1, v2, v0}, Lcom/codearts/xhx/StatsRepository;->loadDirty(Ljava/util/List;Ljava/util/Map;JLcom/codearts/xhx/StatsRepository$Sink;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static loadAccount([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;
    .registers 3

    .line 325
    invoke-static {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository;->loadAccountBody([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object p0

    .line 326
    if-eqz p0, :cond_d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    # invokes: Lcom/codearts/xhx/StatsRepository$AccountStats;->stamp(J)V
    invoke-static {p0, p1, p2}, Lcom/codearts/xhx/StatsRepository$AccountStats;->access$400(Lcom/codearts/xhx/StatsRepository$AccountStats;J)V

    .line 327
    :cond_d
    return-object p0
.end method

.method private static loadAccountBody([Ljava/lang/String;J)Lcom/codearts/xhx/StatsRepository$AccountStats;
    .registers 30

    .line 351
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-string v3, "has_more"

    const-string v4, ""

    const-string v5, "next_cursor"

    const-string v6, "data"

    new-instance v7, Lcom/codearts/xhx/StatsRepository$AccountStats;

    const/4 v8, 0x0

    invoke-direct {v7, v0, v8}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 352
    iget-object v9, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    const-string v10, "trae-cn"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v11, 0x1

    if-eqz v9, :cond_41

    .line 353
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/TraeProvider;->packs(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 354
    invoke-static {v10}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/StatsRepository;->expiryFromPacks(Lorg/json/JSONArray;JJ)Lorg/json/JSONArray;

    move-result-object v3

    .line 355
    iget-object v4, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-static {v7, v3, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyOf(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object v1

    invoke-static {v0}, Lcom/codearts/xhx/TraeProvider;->expiryItems(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v4, v1, v0, v7}, Lcom/codearts/xhx/StatsRepository;->windowCheck(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    .line 356
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 357
    return-object v7

    .line 359
    :cond_41
    iget-object v9, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    const-string v10, "dumate"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_72

    .line 360
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->quota(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 361
    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->expiryItems(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 362
    invoke-static {v10}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/StatsRepository;->expiryFromPacks(Lorg/json/JSONArray;JJ)Lorg/json/JSONArray;

    move-result-object v0

    .line 363
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_6c

    .line 364
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 365
    return-object v7

    .line 367
    :cond_6c
    invoke-static {v7, v0, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyWorkBuddyExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 368
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 369
    return-object v7

    .line 371
    :cond_72
    iget-object v9, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    const-string v10, "workbuddy"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9b

    .line 372
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/WorkBuddyProvider;->expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 373
    invoke-static {v10}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/StatsRepository;->windowItems(Lorg/json/JSONArray;JJ)Lorg/json/JSONArray;

    move-result-object v3

    .line 374
    invoke-static {v7, v3, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyWorkBuddyExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 375
    iget-object v1, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-static {v1, v7, v0, v7}, Lcom/codearts/xhx/StatsRepository;->windowCheck(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    .line 376
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 377
    return-object v7

    .line 379
    :cond_9b
    const-string v9, "minimax"

    iget-object v10, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_bd

    .line 380
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/MiniMaxProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 381
    iget-object v3, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-static {v7, v0, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyOf(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)Lcom/codearts/xhx/StatsRepository$AccountStats;

    move-result-object v4

    .line 382
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MiniMaxProvider;->expiryFromDetails(Lorg/json/JSONArray;J)Lorg/json/JSONArray;

    move-result-object v0

    .line 381
    invoke-static {v3, v4, v0, v7}, Lcom/codearts/xhx/StatsRepository;->windowCheck(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    .line 383
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 384
    return-object v7

    .line 386
    :cond_bd
    const-string v9, "teleagent"

    iget-object v10, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_de

    .line 387
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/TeleAgentProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 388
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/TeleAgentProvider;->windowedBills(Lorg/json/JSONArray;J)Lorg/json/JSONArray;

    move-result-object v3

    .line 389
    invoke-static {v7, v3, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyGeneric(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 390
    iget-object v1, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-static {v1, v7, v0, v7}, Lcom/codearts/xhx/StatsRepository;->windowCheck(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    .line 391
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 392
    return-object v7

    .line 394
    :cond_de
    const-string v9, "qoder"

    iget-object v10, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f6

    .line 395
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/QoderProvider;->expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v7, v0, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyItemExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 396
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 397
    return-object v7

    .line 399
    :cond_f6
    const-string v9, "huawei"

    iget-object v10, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10e

    .line 401
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/HuaweiProvider;->expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v7, v0, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyItemExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 402
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 403
    return-object v7

    .line 405
    :cond_10e
    iget-object v9, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    const-string v10, "xhx"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_11b

    .line 406
    iput-object v8, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 407
    return-object v7

    .line 411
    :cond_11b
    invoke-static {v0, v11}, Lcom/codearts/xhx/StatsRepository;->value([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    .line 412
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_12a

    .line 413
    const-string v0, "\u7f3a\u5c11\u8bbf\u95ee\u51ed\u8bc1"

    iput-object v0, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 414
    return-object v7

    .line 417
    :cond_12a
    const-string v0, "https://xiaohuanxiong.com/api/web/points/v1/bills?paging.limit=100&type=all"

    const-string v12, "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=300&type=all"

    const-string v13, "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=100&type=all"

    filled-new-array {v12, v13, v0}, [Ljava/lang/String;

    move-result-object v14

    .line 418
    nop

    .line 419
    const-string v0, "\u8bf7\u6c42\u5931\u8d25"

    const/4 v11, 0x0

    :goto_138
    const/4 v8, 0x3

    if-ge v11, v8, :cond_3ed

    aget-object v8, v14, v11

    .line 420
    const/4 v15, 0x0

    :goto_13e
    move-object/from16 v16, v0

    const/4 v0, 0x2

    if-ge v15, v0, :cond_3c3

    .line 421
    invoke-static {v8, v9}, Lcom/codearts/xhx/StatsRepository;->fetchBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 422
    if-nez v0, :cond_150

    const-string v0, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25"

    move-object/from16 v17, v10

    move/from16 v18, v11

    goto :goto_19c

    .line 423
    :cond_150
    move-object/from16 v17, v10

    const-string v10, "HTTP:"

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_1a3

    .line 424
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v11

    const-string v11, "\u8bf7\u6c42\u5931\u8d25\uff08"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\uff09"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 425
    const-string v11, "HTTP:403"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_196

    const-string v11, "HTTP:429"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_186

    goto :goto_196

    :cond_186
    move-wide/from16 v21, v1

    move-object v1, v7

    move-wide/from16 v7, v21

    move-object v0, v10

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v21, v14

    const/4 v2, 0x0

    const/4 v12, 0x0

    goto/16 :goto_3d6

    .line 426
    :cond_196
    :goto_196
    const-wide/16 v19, 0x384

    invoke-static/range {v19 .. v20}, Lcom/codearts/xhx/StatsRepository;->sleep(J)V

    .line 427
    move-object v0, v10

    .line 420
    :goto_19c
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v10, v17

    move/from16 v11, v18

    goto :goto_13e

    .line 432
    :cond_1a3
    move/from16 v18, v11

    :try_start_1a5
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 433
    invoke-virtual {v11, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1ae
    .catch Ljava/lang/Exception; {:try_start_1a5 .. :try_end_1ae} :catch_3b1

    .line 434
    const-string v11, "items"

    if-nez v0, :cond_1b4

    const/4 v15, 0x0

    goto :goto_1b8

    :cond_1b4
    :try_start_1b4
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 435
    :goto_1b8
    if-nez v15, :cond_1cb

    const-string v0, "\u54cd\u5e94\u4e2d\u7f3a\u5c11 data.items"
    :try_end_1bc
    .catch Ljava/lang/Exception; {:try_start_1b4 .. :try_end_1bc} :catch_3b1

    move-wide/from16 v21, v1

    move-object v1, v7

    move-wide/from16 v7, v21

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v21, v14

    const/4 v2, 0x0

    const/4 v12, 0x0

    goto/16 :goto_3d6

    .line 436
    :cond_1cb
    move-object/from16 v19, v13

    :try_start_1cd
    const-string v13, "https://xiaohuanxiong.com/api/web/points/v2/bills"

    invoke-virtual {v8, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    .line 437
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16
    :try_end_1d7
    .catch Ljava/lang/Exception; {:try_start_1cd .. :try_end_1d7} :catch_3a8

    move/from16 v20, v13

    if-eqz v16, :cond_1f3

    :try_start_1db
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v13
    :try_end_1df
    .catch Ljava/lang/Exception; {:try_start_1db .. :try_end_1df} :catch_1e7

    move-object/from16 v21, v14

    const/16 v14, 0x64

    if-le v13, v14, :cond_1f5

    const/4 v13, 0x1

    goto :goto_1f6

    .line 479
    :catch_1e7
    move-exception v0

    move-object/from16 v21, v14

    :goto_1ea
    move-wide/from16 v25, v1

    move-object v1, v7

    move-wide/from16 v7, v25

    move-object/from16 v22, v12

    goto/16 :goto_3bd

    .line 437
    :cond_1f3
    move-object/from16 v21, v14

    :cond_1f5
    const/4 v13, 0x0

    .line 438
    :goto_1f6
    :try_start_1f6
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_231

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v8

    const/16 v14, 0x64

    if-gt v8, v14, :cond_233

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "xhx limit300 rejected (page="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ")"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 441
    const-string v0, "limit 300 \u672a\u751f\u6548"
    :try_end_226
    .catch Ljava/lang/Exception; {:try_start_1f6 .. :try_end_226} :catch_3a5

    .line 442
    move-wide/from16 v25, v1

    move-object v1, v7

    move-wide/from16 v7, v25

    move-object/from16 v22, v12

    const/4 v2, 0x0

    const/4 v12, 0x0

    goto/16 :goto_3d6

    .line 438
    :cond_231
    const/16 v14, 0x64

    .line 444
    :cond_233
    if-eqz v20, :cond_390

    .line 445
    :try_start_235
    invoke-static/range {v17 .. v17}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object v8

    invoke-virtual {v8}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v22

    .line 446
    move-object v8, v15

    sub-long v14, v1, v22

    .line 447
    move-object/from16 v20, v8

    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V
    :try_end_247
    .catch Ljava/lang/Exception; {:try_start_235 .. :try_end_247} :catch_386

    .line 448
    move-object/from16 v22, v12

    const/4 v12, 0x0

    :goto_24a
    move/from16 v23, v13

    :try_start_24c
    invoke-virtual/range {v20 .. v20}, Lorg/json/JSONArray;->length()I

    move-result v13
    :try_end_250
    .catch Ljava/lang/Exception; {:try_start_24c .. :try_end_250} :catch_37f

    if-ge v12, v13, :cond_26c

    move-object/from16 v13, v20

    :try_start_254
    invoke-virtual {v13, v12}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v8, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_25b
    .catch Ljava/lang/Exception; {:try_start_254 .. :try_end_25b} :catch_264

    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v1, p1

    move-object/from16 v20, v13

    move/from16 v13, v23

    goto :goto_24a

    .line 479
    :catch_264
    move-exception v0

    move-object v1, v7

    const/4 v2, 0x0

    const/4 v12, 0x0

    move-wide/from16 v7, p1

    goto/16 :goto_3bf

    .line 449
    :cond_26c
    move-object/from16 v13, v20

    .line 450
    :try_start_26e
    invoke-static {v13, v14, v15}, Lcom/codearts/xhx/StatsRepository;->pageAllBeforeCutoff(Lorg/json/JSONArray;J)Z

    move-result v1

    .line 451
    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_276
    .catch Ljava/lang/Exception; {:try_start_26e .. :try_end_276} :catch_379

    .line 452
    const/4 v12, 0x0

    :try_start_277
    invoke-virtual {v0, v3, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_27b
    .catch Ljava/lang/Exception; {:try_start_277 .. :try_end_27b} :catch_376

    .line 453
    if-eqz v23, :cond_280

    move-object/from16 v12, v22

    goto :goto_282

    :cond_280
    move-object/from16 v12, v19

    .line 454
    :goto_282
    move/from16 v20, v0

    const/4 v0, 0x1

    const/4 v13, 0x0

    :goto_286
    if-eqz v20, :cond_314

    :try_start_288
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v20
    :try_end_28c
    .catch Ljava/lang/Exception; {:try_start_288 .. :try_end_28c} :catch_30f

    if-lez v20, :cond_314

    move-object/from16 v20, v7

    const/16 v7, 0x3c

    if-ge v13, v7, :cond_316

    if-nez v1, :cond_316

    .line 455
    :try_start_296
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v24, v12

    const-string v12, "&cursor="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, "UTF-8"

    .line 456
    invoke-static {v2, v12}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 455
    invoke-static {v2, v9}, Lcom/codearts/xhx/StatsRepository;->fetchBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 457
    if-eqz v2, :cond_30b

    invoke-virtual {v2, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2c3

    const/4 v12, 0x0

    goto :goto_317

    .line 458
    :cond_2c3
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 459
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 460
    if-nez v2, :cond_2d0

    const/4 v7, 0x0

    goto :goto_2d4

    :cond_2d0
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 461
    :goto_2d4
    if-nez v7, :cond_2d8

    const/4 v12, 0x0

    goto :goto_317

    .line 462
    :cond_2d8
    const/4 v12, 0x0

    :goto_2d9
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v1
    :try_end_2dd
    .catch Ljava/lang/Exception; {:try_start_296 .. :try_end_2dd} :catch_30d

    if-ge v12, v1, :cond_2f0

    :try_start_2df
    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v8, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2e6
    .catch Ljava/lang/Exception; {:try_start_2df .. :try_end_2e6} :catch_2e9

    add-int/lit8 v12, v12, 0x1

    goto :goto_2d9

    .line 479
    :catch_2e9
    move-exception v0

    move-wide/from16 v7, p1

    move-object/from16 v1, v20

    goto/16 :goto_3bd

    .line 464
    :cond_2f0
    :try_start_2f0
    invoke-static {v7, v14, v15}, Lcom/codearts/xhx/StatsRepository;->pageAllBeforeCutoff(Lorg/json/JSONArray;J)Z

    move-result v1

    .line 465
    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_2f8
    .catch Ljava/lang/Exception; {:try_start_2f0 .. :try_end_2f8} :catch_30d

    .line 466
    const/4 v12, 0x0

    :try_start_2f9
    invoke-virtual {v2, v3, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 467
    add-int/lit8 v0, v0, 0x1

    .line 454
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v12, v20

    move/from16 v20, v2

    move-object v2, v7

    move-object v7, v12

    move-object/from16 v12, v24

    goto/16 :goto_286

    .line 457
    :cond_30b
    const/4 v12, 0x0

    goto :goto_317

    .line 479
    :catch_30d
    move-exception v0

    goto :goto_312

    :catch_30f
    move-exception v0

    move-object/from16 v20, v7

    :goto_312
    const/4 v12, 0x0

    goto :goto_371

    .line 454
    :cond_314
    move-object/from16 v20, v7

    :cond_316
    const/4 v12, 0x0

    .line 469
    :goto_317
    invoke-static {v8, v14, v15}, Lcom/codearts/xhx/StatsRepository;->windowSlice(Lorg/json/JSONArray;J)Lorg/json/JSONArray;

    move-result-object v2

    .line 470
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "xhx window pages="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " fetched="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " windowed="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 471
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " limit="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v23, :cond_351

    const/16 v13, 0x12c

    goto :goto_353

    :cond_351
    const/16 v13, 0x64

    :goto_353
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " stopAtCutoff="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 470
    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V
    :try_end_368
    .catch Ljava/lang/Exception; {:try_start_2f9 .. :try_end_368} :catch_370

    .line 473
    move-wide/from16 v7, p1

    move-object/from16 v1, v20

    :try_start_36c
    # invokes: Lcom/codearts/xhx/StatsRepository$AccountStats;->applyItems(Lorg/json/JSONArray;J)V
    invoke-static {v1, v2, v7, v8}, Lcom/codearts/xhx/StatsRepository$AccountStats;->access$500(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 474
    goto :goto_39c

    .line 479
    :catch_370
    move-exception v0

    :goto_371
    move-wide/from16 v7, p1

    move-object/from16 v1, v20

    goto :goto_3a3

    :catch_376
    move-exception v0

    move-object v1, v7

    goto :goto_37c

    :catch_379
    move-exception v0

    move-object v1, v7

    const/4 v12, 0x0

    :goto_37c
    move-wide/from16 v7, p1

    goto :goto_3a3

    :catch_37f
    move-exception v0

    move-wide/from16 v25, v1

    move-object v1, v7

    move-wide/from16 v7, v25

    goto :goto_38e

    :catch_386
    move-exception v0

    move-wide/from16 v25, v1

    move-object v1, v7

    move-wide/from16 v7, v25

    move-object/from16 v22, v12

    :goto_38e
    const/4 v12, 0x0

    goto :goto_3a3

    .line 475
    :cond_390
    move-wide/from16 v25, v1

    move-object v1, v7

    move-wide/from16 v7, v25

    move-object/from16 v22, v12

    move-object v13, v15

    const/4 v12, 0x0

    # invokes: Lcom/codearts/xhx/StatsRepository$AccountStats;->applyItems(Lorg/json/JSONArray;J)V
    invoke-static {v1, v13, v7, v8}, Lcom/codearts/xhx/StatsRepository$AccountStats;->access$500(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V
    :try_end_39c
    .catch Ljava/lang/Exception; {:try_start_36c .. :try_end_39c} :catch_3a2

    .line 477
    :goto_39c
    const/4 v2, 0x0

    :try_start_39d
    iput-object v2, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;
    :try_end_39f
    .catch Ljava/lang/Exception; {:try_start_39d .. :try_end_39f} :catch_3a0

    .line 478
    return-object v1

    .line 479
    :catch_3a0
    move-exception v0

    goto :goto_3bf

    :catch_3a2
    move-exception v0

    :goto_3a3
    const/4 v2, 0x0

    goto :goto_3bf

    :catch_3a5
    move-exception v0

    goto/16 :goto_1ea

    :catch_3a8
    move-exception v0

    move-wide/from16 v21, v1

    move-object v1, v7

    move-wide/from16 v7, v21

    move-object/from16 v22, v12

    goto :goto_3bb

    :catch_3b1
    move-exception v0

    move-wide/from16 v21, v1

    move-object v1, v7

    move-wide/from16 v7, v21

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    :goto_3bb
    move-object/from16 v21, v14

    :goto_3bd
    const/4 v2, 0x0

    const/4 v12, 0x0

    .line 480
    :goto_3bf
    nop

    .line 481
    const-string v0, "\u54cd\u5e94\u89e3\u6790\u5931\u8d25"

    goto :goto_3d6

    .line 420
    :cond_3c3
    move-wide/from16 v17, v1

    move-object v1, v7

    move-wide/from16 v7, v17

    move-object/from16 v17, v10

    move/from16 v18, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v21, v14

    const/4 v2, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, v16

    .line 484
    :goto_3d6
    const-wide/16 v10, 0xfa

    invoke-static {v10, v11}, Lcom/codearts/xhx/StatsRepository;->sleep(J)V

    .line 419
    add-int/lit8 v11, v18, 0x1

    move-object/from16 v10, v17

    move-object/from16 v13, v19

    move-object/from16 v14, v21

    move-object/from16 v12, v22

    move-wide/from16 v25, v7

    move-object v7, v1

    move-object v8, v2

    move-wide/from16 v1, v25

    goto/16 :goto_138

    .line 486
    :cond_3ed
    move-object v1, v7

    iput-object v0, v1, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 487
    return-object v1
.end method

.method public static loadDirty(Ljava/util/List;Ljava/util/Map;JLcom/codearts/xhx/StatsRepository$Sink;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;J",
            "Lcom/codearts/xhx/StatsRepository$Sink;",
            ")",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 198
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/codearts/xhx/StatsRepository;->loadDirty(Ljava/util/List;Ljava/util/Map;JLjava/util/List;Lcom/codearts/xhx/StatsRepository$Sink;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static loadDirty(Ljava/util/List;Ljava/util/Map;JLjava/util/List;Lcom/codearts/xhx/StatsRepository$Sink;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;J",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;",
            "Lcom/codearts/xhx/StatsRepository$Sink;",
            ")",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 206
    invoke-static/range {p0 .. p5}, Lcom/codearts/xhx/StatsRepository;->loadDirtyEx(Ljava/util/List;Ljava/util/Map;JLjava/util/List;Lcom/codearts/xhx/StatsRepository$Sink;)Lcom/codearts/xhx/StatsRepository$Outcome;

    move-result-object p0

    iget-object p0, p0, Lcom/codearts/xhx/StatsRepository$Outcome;->list:Ljava/util/List;

    return-object p0
.end method

.method public static loadDirtyEx(Ljava/util/List;Ljava/util/Map;JLjava/util/List;Lcom/codearts/xhx/StatsRepository$Sink;)Lcom/codearts/xhx/StatsRepository$Outcome;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;J",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;",
            "Lcom/codearts/xhx/StatsRepository$Sink;",
            ")",
            "Lcom/codearts/xhx/StatsRepository$Outcome;"
        }
    .end annotation

    .line 214
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 215
    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v1, :cond_13

    .line 216
    new-instance v0, Lcom/codearts/xhx/StatsRepository$Outcome;

    invoke-direct {v0, v2, v4, v4, v3}, Lcom/codearts/xhx/StatsRepository$Outcome;-><init>(Ljava/util/List;IILcom/codearts/xhx/StatsRepository$1;)V

    return-object v0

    .line 218
    :cond_13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 219
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 220
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->reset()V

    .line 221
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v14

    .line 222
    new-array v9, v14, [Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 223
    nop

    .line 224
    move v5, v4

    move v15, v5

    :goto_27
    if-ge v5, v14, :cond_be

    .line 225
    new-instance v6, Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Ljava/lang/String;

    invoke-direct {v6, v10, v3}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 226
    if-nez v0, :cond_38

    move-object v10, v3

    goto :goto_40

    :cond_38
    iget-object v10, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 227
    :goto_40
    if-eqz v10, :cond_8f

    .line 228
    invoke-static {v10, v7, v8}, Lcom/codearts/xhx/StatsRepository;->rebase(Lcom/codearts/xhx/StatsRepository$AccountStats;J)Z

    .line 229
    aput-object v10, v9, v5

    .line 230
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cache hit i="

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, " provider="

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " e24="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move v11, v5

    iget-wide v5, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " e3="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " e7="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    goto :goto_b8

    .line 232
    :cond_8f
    move v11, v5

    if-eqz p4, :cond_b6

    .line 234
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_96
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 235
    if-eqz v5, :cond_b1

    iget-object v10, v5, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    iget-object v3, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b1

    aput-object v5, v9, v11

    goto :goto_b3

    .line 236
    :cond_b1
    const/4 v3, 0x0

    goto :goto_96

    .line 237
    :cond_b3
    :goto_b3
    add-int/lit8 v15, v15, 0x1

    goto :goto_b8

    .line 239
    :cond_b6
    add-int/lit8 v15, v15, 0x1

    .line 224
    :goto_b8
    add-int/lit8 v5, v11, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_27

    .line 242
    :cond_be
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dirty="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " cached="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-int v4, v14, v15

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 243
    const/4 v3, 0x4

    const/4 v5, 0x1

    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    .line 244
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 245
    new-array v10, v14, [Z

    .line 246
    const/4 v11, 0x0

    :goto_f6
    if-ge v11, v14, :cond_121

    .line 247
    new-instance v5, Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v6

    move-object/from16 v6, v16

    check-cast v6, [Ljava/lang/String;

    move-wide/from16 v18, v7

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 248
    if-eqz v0, :cond_116

    iget-object v5, v5, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_116

    const/4 v5, 0x1

    goto :goto_117

    :cond_116
    const/4 v5, 0x0

    :goto_117
    aput-boolean v5, v10, v11

    .line 246
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v6, v17

    move-wide/from16 v7, v18

    const/4 v5, 0x1

    goto :goto_f6

    .line 250
    :cond_121
    move-object/from16 v17, v6

    move-wide/from16 v18, v7

    move-object v0, v10

    const/4 v10, 0x0

    :goto_127
    if-ge v10, v14, :cond_155

    .line 251
    aget-boolean v5, v0, v10

    if-eqz v5, :cond_132

    move-object/from16 v16, v0

    move-object/from16 v0, v17

    goto :goto_14e

    .line 252
    :cond_132
    nop

    .line 253
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, [Ljava/lang/String;

    .line 254
    new-instance v5, Lcom/codearts/xhx/StatsRepository$1;

    move-object/from16 v11, p5

    move-object/from16 v16, v0

    move-object/from16 v0, v17

    move-wide/from16 v7, v18

    invoke-direct/range {v5 .. v11}, Lcom/codearts/xhx/StatsRepository$1;-><init>([Ljava/lang/String;J[Lcom/codearts/xhx/StatsRepository$AccountStats;ILcom/codearts/xhx/StatsRepository$Sink;)V

    invoke-interface {v3, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    :goto_14e
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v17, v0

    move-object/from16 v0, v16

    goto :goto_127

    .line 275
    :cond_155
    move-object/from16 v0, v17

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_15b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    .line 276
    :try_start_167
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_16a
    .catch Ljava/lang/Exception; {:try_start_167 .. :try_end_16a} :catch_16b

    goto :goto_16c

    :catch_16b
    move-exception v0

    .line 277
    :goto_16c
    goto :goto_15b

    .line 278
    :cond_16d
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 279
    const/4 v0, 0x0

    :goto_171
    if-ge v0, v14, :cond_193

    .line 280
    aget-object v3, v9, v0

    if-eqz v3, :cond_17d

    aget-object v3, v9, v0

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_190

    .line 282
    :cond_17d
    new-instance v3, Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct {v3, v5, v7}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 283
    const-string v5, "\u7edf\u8ba1\u4efb\u52a1\u5f02\u5e38"

    iput-object v5, v3, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 284
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    :goto_190
    add-int/lit8 v0, v0, 0x1

    goto :goto_171

    .line 287
    :cond_193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "load totalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v12

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " http="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 288
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->httpCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " parseMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->parseMs()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 289
    new-instance v0, Lcom/codearts/xhx/StatsRepository$Outcome;

    const/4 v7, 0x0

    invoke-direct {v0, v2, v15, v4, v7}, Lcom/codearts/xhx/StatsRepository$Outcome;-><init>(Ljava/util/List;IILcom/codearts/xhx/StatsRepository$1;)V

    return-object v0
.end method

.method public static pageAllBeforeCutoff(Lorg/json/JSONArray;J)Z
    .registers 9

    .line 154
    const/4 v0, 0x0

    if-eqz p0, :cond_45

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_45

    .line 155
    :cond_a
    move v1, v0

    :goto_b
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_43

    .line 156
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 157
    if-nez v2, :cond_18

    goto :goto_3f

    .line 158
    :cond_18
    const-string v3, "created_at"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 159
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_30

    const-string v3, "grant_at"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 160
    :cond_30
    invoke-static {v3}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    .line 161
    if-eqz v2, :cond_42

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-ltz v2, :cond_3f

    goto :goto_42

    .line 155
    :cond_3f
    :goto_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 161
    :cond_42
    :goto_42
    return v0

    .line 163
    :cond_43
    const/4 p0, 0x1

    return p0

    .line 154
    :cond_45
    :goto_45
    return v0
.end method

.method private static parseAny(Ljava/lang/String;)Ljava/lang/Long;
    .registers 8

    .line 595
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_42

    .line 596
    :cond_e
    const-string v1, "yyyy-MM-dd HH:mm"

    const-string v2, "yyyy-MM-dd"

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 597
    const/4 v2, 0x0

    move v3, v2

    :goto_1a
    const/4 v4, 0x3

    if-ge v3, v4, :cond_41

    aget-object v4, v1, v3

    .line 599
    :try_start_1f
    new-instance v5, Ljava/text/SimpleDateFormat;

    sget-object v6, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v5, v4, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 600
    invoke-virtual {v5, v2}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 601
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    .line 602
    if-eqz v4, :cond_3d

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_3b
    .catch Ljava/text/ParseException; {:try_start_1f .. :try_end_3b} :catch_3c

    return-object p0

    .line 603
    :catch_3c
    move-exception v4

    :cond_3d
    nop

    .line 597
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 605
    :cond_41
    return-object v0

    .line 595
    :cond_42
    :goto_42
    return-object v0
.end method

.method static parseTime(Ljava/lang/String;)Ljava/lang/Long;
    .registers 8

    .line 859
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 860
    return-object v0

    .line 862
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 863
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_94

    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_94

    .line 867
    :cond_18
    :try_start_18
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 868
    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide v5, 0x174876e800L

    cmp-long v3, v3, v5

    if-gez v3, :cond_2c

    .line 869
    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    .line 871
    :cond_2c
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_30
    .catch Ljava/lang/NumberFormatException; {:try_start_18 .. :try_end_30} :catch_31

    return-object p0

    .line 872
    :catch_31
    move-exception v1

    .line 876
    nop

    .line 877
    const-string v1, "Z"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_59

    .line 878
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "+0000"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 880
    :cond_59
    const-string v1, "([+-]\\d{2}):(\\d{2})$"

    const-string v3, "$1$2"

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 881
    const-string v1, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "yyyy-MM-dd"

    const-string v4, "yyyy-MM-dd\'T\'HH:mm:ss.SSSZ"

    const-string v5, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    const-string v6, "yyyy-MM-dd HH:mm"

    filled-new-array {v4, v5, v6, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 888
    move v3, v2

    :goto_70
    const/4 v4, 0x5

    if-ge v3, v4, :cond_93

    aget-object v4, v1, v3

    .line 889
    new-instance v5, Ljava/text/SimpleDateFormat;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v4, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 890
    invoke-virtual {v5, v2}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 892
    :try_start_7f
    invoke-virtual {v5, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    .line 893
    if-eqz v4, :cond_8e

    .line 894
    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_8d
    .catch Ljava/text/ParseException; {:try_start_7f .. :try_end_8d} :catch_8f

    return-object p0

    .line 898
    :cond_8e
    goto :goto_90

    .line 896
    :catch_8f
    move-exception v4

    .line 888
    :goto_90
    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    .line 900
    :cond_93
    return-object v0

    .line 864
    :cond_94
    :goto_94
    return-object v0
.end method

.method public static pointsAt(Ljava/lang/String;Ljava/lang/String;)I
    .registers 13

    .line 809
    const-string v0, "total"

    const-string v1, "balance"

    const/4 v2, -0x1

    if-eqz p0, :cond_73

    if-eqz p1, :cond_73

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10

    goto :goto_73

    .line 811
    :cond_10
    :try_start_10
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 812
    if-nez p0, :cond_1e

    return v2

    .line 813
    :cond_1e
    const-string v3, "points_changes"

    const-string v4, "pointsChanges"

    const-string v5, "points_records"

    const-string v6, "pointsRecords"

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :goto_2c
    const/4 v6, 0x4

    if-ge v5, v6, :cond_71

    aget-object v6, v3, v5

    .line 814
    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 815
    if-nez v6, :cond_38

    goto :goto_6d

    .line 816
    :cond_38
    move v7, v4

    :goto_39
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_6d

    .line 817
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 818
    if-eqz v8, :cond_6a

    const-string v9, "created_at"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_54

    goto :goto_6a

    .line 819
    :cond_54
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5f

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 820
    :cond_5f
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6a

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_69} :catch_70

    return p0

    .line 816
    :cond_6a
    :goto_6a
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    .line 813
    :cond_6d
    :goto_6d
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    .line 823
    :catch_70
    move-exception p0

    :cond_71
    nop

    .line 824
    return v2

    .line 809
    :cond_73
    :goto_73
    return v2
.end method

.method private static put(Lcom/codearts/xhx/StatsRepository$Spec;)V
    .registers 3

    .line 93
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->SPECS:Ljava/util/Map;

    iget-object v1, p0, Lcom/codearts/xhx/StatsRepository$Spec;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static readBody(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 691
    nop

    .line 693
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Lcom/codearts/xhx/StatsRepository;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_2e

    .line 694
    :try_start_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 695
    const/16 v2, 0x1000

    new-array v2, v2, [C

    .line 697
    :goto_17
    invoke-virtual {v1, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_23

    .line 698
    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_17

    .line 700
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_e .. :try_end_27} :catchall_2c

    .line 702
    nop

    .line 703
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 700
    return-object p0

    .line 702
    :catchall_2c
    move-exception v0

    goto :goto_32

    :catchall_2e
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    :goto_32
    if-nez v1, :cond_3a

    .line 704
    if-eqz p0, :cond_3d

    .line 705
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    goto :goto_3d

    .line 703
    :cond_3a
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 707
    :cond_3d
    :goto_3d
    throw v0
.end method

.method public static readCache(Ljava/lang/String;)Ljava/util/List;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 1162
    const-string v0, "key"

    const-string v1, "alias"

    const-string v2, ""

    const/4 v3, 0x0

    if-eqz p0, :cond_156

    :try_start_9
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_17

    move-object/from16 v16, v3

    goto/16 :goto_158

    .line 1163
    :cond_17
    new-instance v4, Lorg/json/JSONArray;

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1164
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1165
    const/4 v6, 0x0

    move v7, v6

    :goto_27
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_151

    .line 1166
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1167
    if-nez v8, :cond_34

    return-object v3

    .line 1168
    :cond_34
    new-instance v9, Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "providerId"

    const-string v13, "xhx"

    .line 1169
    invoke-virtual {v8, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "source"

    invoke-virtual {v8, v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "manualAbnormal"

    .line 1170
    invoke-virtual {v8, v14, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    const/4 v15, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/StatsRepository$1;)V

    .line 1171
    const-string v10, "totalUsage"

    const-wide/16 v11, 0x0

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    .line 1172
    const-string v10, "todayEarn"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayEarn:J

    .line 1173
    const-string v10, "todayUse"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayUse:J

    .line 1174
    const-string v10, "todayIn"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->todayIn:J

    .line 1175
    const-string v10, "usageCount"

    invoke-virtual {v8, v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->usageCount:I

    .line 1176
    const-string v10, "expiry24h"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 1177
    const-string v10, "expiry3d"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 1178
    const-string v10, "expiry7d"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 1179
    const-string v10, "error"

    invoke-virtual {v8, v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1180
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_a5

    move-object v10, v3

    :cond_a5
    iput-object v10, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    .line 1181
    const-string v10, "fetchedAt"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    .line 1182
    const-string v10, "minExpireMs"

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    .line 1183
    const-string v10, "daily"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 1184
    if-eqz v10, :cond_f7

    .line 1185
    move v13, v6

    :goto_c0
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_f7

    .line 1186
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 1187
    if-nez v14, :cond_d1

    move-object/from16 v18, v10

    move/from16 v17, v13

    goto :goto_ee

    .line 1188
    :cond_d1
    iget-object v15, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->dailyUsage:Ljava/util/List;

    new-instance v6, Lcom/codearts/xhx/StatsRepository$DailyUsage;

    const-string v3, "date"

    invoke-virtual {v14, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v11, "usage"

    move-object/from16 v18, v10

    move/from16 v17, v13

    const-wide/16 v12, 0x0

    invoke-virtual {v14, v11, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    const/4 v12, 0x0

    invoke-direct {v6, v3, v10, v11, v12}, Lcom/codearts/xhx/StatsRepository$DailyUsage;-><init>(Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    invoke-interface {v15, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1185
    :goto_ee
    add-int/lit8 v13, v17, 0x1

    move-object/from16 v10, v18

    const/4 v3, 0x0

    const/4 v6, 0x0

    const-wide/16 v11, 0x0

    goto :goto_c0

    .line 1191
    :cond_f7
    const-string v3, "expiryItems"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 1192
    if-eqz v3, :cond_148

    .line 1193
    const/4 v6, 0x0

    :goto_100
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_148

    .line 1194
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1195
    if-nez v8, :cond_10f

    const-wide/16 v12, 0x0

    goto :goto_145

    .line 1196
    :cond_10f
    iget-object v10, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    new-instance v17, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    iget-object v11, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v8, v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    iget-object v11, v9, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    .line 1197
    invoke-virtual {v8, v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v11, "quantity"

    const-wide/16 v12, 0x0

    invoke-virtual {v8, v11, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    const-string v11, "expireAt"

    .line 1198
    invoke-virtual {v8, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v11, "eventName"

    invoke-virtual {v8, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v11, "expireAtMillis"

    .line 1199
    const-wide/16 v12, 0x0

    invoke-virtual {v8, v11, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v24

    const/16 v26, 0x0

    invoke-direct/range {v17 .. v26}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V

    move-object/from16 v8, v17

    .line 1196
    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1193
    :goto_145
    add-int/lit8 v6, v6, 0x1

    goto :goto_100

    .line 1202
    :cond_148
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_14b} :catch_152

    .line 1165
    add-int/lit8 v7, v7, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x0

    goto/16 :goto_27

    .line 1204
    :cond_151
    return-object v5

    .line 1205
    :catch_152
    move-exception v0

    .line 1206
    const/16 v16, 0x0

    return-object v16

    .line 1162
    :cond_156
    move-object/from16 v16, v3

    :goto_158
    return-object v16
.end method

.method public static rebase(Lcom/codearts/xhx/StatsRepository$AccountStats;J)Z
    .registers 23

    .line 298
    move-object/from16 v0, p0

    if-eqz v0, :cond_df

    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_10

    const/16 v17, 0x0

    goto/16 :goto_e1

    .line 299
    :cond_10
    nop

    .line 300
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 301
    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    :goto_24
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_9c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    .line 302
    const-wide/16 v15, 0x0

    iget-wide v4, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    sub-long v4, v4, p1

    .line 303
    move-object/from16 v18, v2

    const/16 v17, 0x0

    iget-wide v1, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    cmp-long v1, v1, v15

    if-lez v1, :cond_94

    iget-wide v1, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    cmp-long v1, v1, v15

    if-lez v1, :cond_94

    cmp-long v1, v4, v15

    if-gtz v1, :cond_4f

    move-object/from16 v19, v3

    move-object/from16 v1, v18

    goto :goto_98

    .line 304
    :cond_4f
    sget-object v1, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v19, v3

    const-wide/16 v2, 0x18

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    cmp-long v1, v4, v1

    if-gtz v1, :cond_60

    iget-wide v1, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    add-long/2addr v6, v1

    .line 305
    :cond_60
    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    cmp-long v1, v4, v1

    if-gtz v1, :cond_6f

    iget-wide v1, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    add-long/2addr v8, v1

    .line 306
    :cond_6f
    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x7

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    cmp-long v1, v4, v1

    if-gtz v1, :cond_7e

    iget-wide v1, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    add-long/2addr v10, v1

    .line 307
    :cond_7e
    move-object/from16 v1, v18

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    cmp-long v2, v12, v15

    if-eqz v2, :cond_8d

    iget-wide v2, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    cmp-long v2, v2, v12

    if-gez v2, :cond_90

    :cond_8d
    iget-wide v2, v14, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    move-wide v12, v2

    .line 309
    :cond_90
    move-object v2, v1

    move-object/from16 v3, v19

    goto :goto_24

    .line 303
    :cond_94
    move-object/from16 v19, v3

    move-object/from16 v1, v18

    .line 301
    :goto_98
    move-object v2, v1

    move-object/from16 v3, v19

    goto :goto_24

    .line 310
    :cond_9c
    move-object v1, v2

    const/16 v17, 0x0

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    cmp-long v2, v6, v2

    if-nez v2, :cond_bd

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    cmp-long v2, v8, v2

    if-nez v2, :cond_bd

    iget-wide v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    cmp-long v2, v10, v2

    if-nez v2, :cond_bd

    .line 311
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_c0

    :cond_bd
    const/4 v2, 0x1

    move/from16 v17, v2

    .line 312
    :cond_c0
    iput-wide v6, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    .line 313
    iput-wide v8, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    .line 314
    iput-wide v10, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    .line 315
    iput-wide v12, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->minExpireMs:J

    .line 316
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_de

    .line 317
    iget-object v2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 318
    iget-object v0, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 320
    :cond_de
    return v17

    .line 298
    :cond_df
    const/16 v17, 0x0

    :goto_e1
    return v17
.end method

.method private static safeMessage(Ljava/lang/Exception;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 711
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 713
    if-eqz p0, :cond_2d

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2d

    .line 714
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2e

    :cond_2d
    :goto_2d
    nop

    .line 713
    :goto_2e
    return-object p1
.end method

.method private static sleep(J)V
    .registers 2

    .line 687
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_5

    :catch_4
    move-exception p0

    .line 688
    :goto_5
    return-void
.end method

.method public static spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;
    .registers 9

    .line 122
    sget-object v0, Lcom/codearts/xhx/StatsRepository;->SPECS:Ljava/util/Map;

    const-string v1, ""

    if-nez p0, :cond_8

    move-object v2, v1

    goto :goto_9

    :cond_8
    move-object v2, p0

    :goto_9
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/codearts/xhx/StatsRepository$Spec;

    .line 123
    if-nez v0, :cond_21

    new-instance v2, Lcom/codearts/xhx/StatsRepository$Spec;

    if-nez p0, :cond_17

    move-object v3, v1

    goto :goto_18

    :cond_17
    move-object v3, p0

    :goto_18
    const-string v6, ""

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/codearts/xhx/StatsRepository$Spec;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    move-object v0, v2

    :cond_21
    return-object v0
.end method

.method public static upsertJson(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;)Ljava/lang/String;
    .registers 11

    .line 1218
    if-eqz p0, :cond_17

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_17

    .line 1219
    :cond_d
    new-instance v0, Lorg/json/JSONArray;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    goto :goto_1c

    :cond_17
    :goto_17
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1220
    :goto_1c
    new-instance v1, Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->entryJson(Lcom/codearts/xhx/StatsRepository$AccountStats;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1221
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 1222
    nop

    .line 1223
    const/4 v3, 0x0

    move v4, v3

    :goto_2d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_56

    .line 1224
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 1225
    if-eqz v5, :cond_4e

    iget-object v6, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    const-string v7, "key"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4e

    .line 1226
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1227
    const/4 v4, 0x1

    goto :goto_53

    .line 1228
    :cond_4e
    if-eqz v5, :cond_53

    .line 1229
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1223
    :cond_53
    :goto_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_2d

    .line 1232
    :cond_56
    if-nez v4, :cond_5b

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1233
    :cond_5b
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5f} :catch_60

    return-object p0

    .line 1234
    :catch_60
    move-exception p1

    .line 1235
    return-object p0
.end method

.method private static utcStamp(J)Ljava/lang/String;
    .registers 5

    .line 828
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 829
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 830
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static value([Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 718
    if-eqz p0, :cond_11

    array-length v0, p0

    if-ge p1, v0, :cond_11

    aget-object v0, p0, p1

    if-nez v0, :cond_a

    goto :goto_11

    .line 721
    :cond_a
    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 719
    :cond_11
    :goto_11
    const-string p0, ""

    return-object p0
.end method

.method private static windowCheck(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 7

    .line 551
    new-instance v0, Lcom/codearts/xhx/StatsRepository$AccountStats;

    # getter for: Lcom/codearts/xhx/StatsRepository$AccountStats;->raw:[Ljava/lang/String;
    invoke-static {p3}, Lcom/codearts/xhx/StatsRepository$AccountStats;->access$600(Lcom/codearts/xhx/StatsRepository$AccountStats;)[Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    invoke-direct {v0, p3, v1}, Lcom/codearts/xhx/StatsRepository$AccountStats;-><init>([Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$1;)V

    .line 552
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, p2, v1, v2}, Lcom/codearts/xhx/StatsRepository;->applyWorkBuddyExpiry(Lcom/codearts/xhx/StatsRepository$AccountStats;Lorg/json/JSONArray;J)V

    .line 553
    iget-wide p2, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    cmp-long p2, p2, v1

    if-nez p2, :cond_39

    iget-wide p2, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    cmp-long p2, p2, v1

    if-nez p2, :cond_39

    iget-wide p2, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    cmp-long p2, p2, v1

    if-nez p2, :cond_39

    iget-object p2, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    .line 556
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget-object p3, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ne p2, p3, :cond_39

    const/4 p2, 0x1

    goto :goto_3a

    :cond_39
    const/4 p2, 0x0

    .line 557
    :goto_3a
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_44

    const-string p2, "WINDOWOK "

    goto :goto_46

    :cond_44
    const-string p2, "WINDOWFAIL "

    :goto_46
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " type=item full="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide p2, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ","

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v1, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, v0, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    .line 558
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " win="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v0, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v0, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v0, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    .line 560
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 557
    invoke-static {p0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 561
    return-void
.end method

.method public static windowCutoff(Ljava/lang/String;J)J
    .registers 5

    .line 133
    invoke-static {p0}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v0

    sub-long/2addr p1, v0

    return-wide p1
.end method

.method private static windowItems(Lorg/json/JSONArray;JJ)Lorg/json/JSONArray;
    .registers 16

    .line 495
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 496
    if-nez p0, :cond_8

    return-object v0

    .line 497
    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5e

    .line 498
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 499
    if-nez v2, :cond_16

    goto :goto_5b

    .line 500
    :cond_16
    const-string v3, "expire"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 501
    const-string v4, "expireDays"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 502
    invoke-static {v3}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    .line 503
    if-nez v3, :cond_3e

    cmp-long v4, v7, v5

    if-lez v4, :cond_3e

    sget-object v3, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x1

    invoke-virtual {v3, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    mul-long/2addr v7, v3

    add-long/2addr v7, p1

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 505
    :cond_3e
    if-nez v3, :cond_41

    goto :goto_5b

    .line 506
    :cond_41
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v4, v7, p1

    if-gtz v4, :cond_4a

    goto :goto_5b

    .line 507
    :cond_4a
    cmp-long v4, p3, v5

    if-lez v4, :cond_58

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v3, p1

    cmp-long v3, v3, p3

    if-lez v3, :cond_58

    goto :goto_5b

    .line 508
    :cond_58
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 497
    :goto_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 510
    :cond_5e
    return-object v0
.end method

.method private static windowMs(I)J
    .registers 4

    .line 127
    if-gtz p0, :cond_5

    const-wide/16 v0, 0x0

    return-wide v0

    .line 128
    :cond_5
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static windowSlice(Lorg/json/JSONArray;J)Lorg/json/JSONArray;
    .registers 9

    .line 138
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 139
    if-nez p0, :cond_8

    return-object v0

    .line 140
    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_43

    .line 141
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 142
    if-nez v2, :cond_16

    goto :goto_40

    .line 143
    :cond_16
    const-string v3, "created_at"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 144
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2e

    const-string v3, "grant_at"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 145
    :cond_2e
    invoke-static {v3}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    .line 146
    if-eqz v3, :cond_3d

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-gez v3, :cond_3d

    goto :goto_40

    .line 147
    :cond_3d
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 140
    :goto_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 149
    :cond_43
    return-object v0
.end method
