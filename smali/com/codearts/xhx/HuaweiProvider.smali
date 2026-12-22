.class public final Lcom/codearts/xhx/HuaweiProvider;
.super Ljava/lang/Object;
.source "HuaweiProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/HuaweiProvider$Resp;,
        Lcom/codearts/xhx/HuaweiProvider$Doc;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "https://devcloud.cn-north-4.huaweicloud.com/chat/PromptCenterService"

.field private static final CFTK_NAMES:[Ljava/lang/String;

.field private static final CHAT:Ljava/lang/String; = "https://devcloud.cn-north-4.huaweicloud.com/chat"

.field private static final CLAIM:Ljava/lang/String; = "/v1/ops/claim"

.field private static final CONFIRM:Ljava/lang/String; = "/v1/ops/confirm"

.field private static final CREDIT_METRIC:Ljava/lang/String; = "usageTotalPackageCredit"

.field private static final DAILY_TYPES:[Ljava/lang/String;

.field private static final DELIVERY:Ljava/lang/String; = "/v1/ops/delivery?channel=WEB"

.field private static final DONE_STATES:[Ljava/lang/String;

.field private static final ENDED_STATES:[Ljava/lang/String;

.field private static final EVENTS:Ljava/lang/String; = "/v1/ops/events/trigger"

.field private static final HOME:Ljava/lang/String; = "https://devcloud.cn-north-4.huaweicloud.com/chat/home"

.field public static final ID:Ljava/lang/String; = "huawei"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://devcloud.cn-north-4.huaweicloud.com/chat/home"

.field private static final MAX_BENEFITS:I = 0x6

.field public static final NAME:Ljava/lang/String; = "\u534e\u4e3a\u7801\u9053"

.field private static final SESSION_NAMES:[Ljava/lang/String;

.field public static final SOURCE:Ljava/lang/String; = "\u7f51\u9875\u767b\u5f55"

.field private static final STATS:Ljava/lang/String; = "/snap-manager/v1/statistics/plugin"

.field private static final TASKS:Ljava/lang/String; = "/v1/ops/tasks/conversation?channel=WEB"

.field private static final TASK_MODES:[Ljava/lang/String;

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36 Edg/153.0.0.0"

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 48
    const-string v0, "devclouddevuibjJ_SESSION_ID"

    const-string v1, "J_SESSION_ID"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/HuaweiProvider;->SESSION_NAMES:[Ljava/lang/String;

    .line 49
    const-string v0, "devclouddevuibtcftk"

    const-string v1, "cftk"

    const-string v2, "devclouddevuibjtcftk"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/HuaweiProvider;->CFTK_NAMES:[Ljava/lang/String;

    .line 50
    const-string v5, "USER_LOGIN"

    const-string v6, "USER_LOGIN_DAILY"

    const-string v1, "DAILY_CLAIM"

    const-string v2, "DAILY_CHECKIN"

    const-string v3, "DAILY_CHECK_IN"

    const-string v4, "DAILY_SIGN_IN"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/HuaweiProvider;->DAILY_TYPES:[Ljava/lang/String;

    .line 52
    const-string v0, "CONFIRM"

    const-string v1, "CONSUME"

    const-string v2, "CLAIMED"

    const-string v3, "CONFIRMED"

    const-string v4, "CONSUMED"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/HuaweiProvider;->DONE_STATES:[Ljava/lang/String;

    .line 53
    const-string v0, "SOLD_OUT"

    const-string v1, "WINDOW_ENDED"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/HuaweiProvider;->ENDED_STATES:[Ljava/lang/String;

    .line 54
    const-string v0, "CONTINUOUS"

    const-string v1, "NON_CONTINUOUS"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/HuaweiProvider;->TASK_MODES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    return-void
.end method

.method private static api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;
    .registers 6

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://devcloud.cn-north-4.huaweicloud.com/chat/PromptCenterService"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 203
    const-string v0, "GET"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2e

    const-string v1, "&"

    :cond_2e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 206
    :cond_44
    invoke-static {p0, p1, p2, p3}, Lcom/codearts/xhx/HuaweiProvider;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Resp;

    move-result-object p0

    .line 207
    invoke-static {p0, p1}, Lcom/codearts/xhx/HuaweiProvider;->parse(Lcom/codearts/xhx/HuaweiProvider$Resp;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object p0

    return-object p0
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 6

    .line 454
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->fetchMetrics(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 455
    const/4 v0, -0x1

    if-nez p0, :cond_8

    return v0

    .line 456
    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 457
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 458
    if-nez v2, :cond_16

    goto :goto_2a

    .line 459
    :cond_16
    const-string v3, "name"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "usageTotalPackageCredit"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2d

    .line 456
    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 460
    :cond_2d
    const-string p0, "package_credit_remain"

    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 461
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-eqz p0, :cond_3c

    return v0

    .line 462
    :cond_3c
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    .line 464
    :cond_42
    return v0
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 485
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->fetchMetrics(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->billsFrom(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static billsFrom(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 12

    .line 490
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 491
    if-nez p0, :cond_8

    return-object v0

    .line 492
    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_83

    .line 493
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 494
    if-eqz v2, :cond_80

    const-string v3, "name"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "usageTotalPackageCredit"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2a

    goto :goto_80

    .line 496
    :cond_2a
    :try_start_2a
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 497
    const-string v6, "kind"

    const-string v7, "package"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 498
    const-string v6, "\u7801\u9053\u79ef\u5206\u6c60"

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 499
    const-string v3, "points"

    const-string v6, "package_credit_remain"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    invoke-virtual {v5, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 500
    const-string v3, "used"

    const-string v6, "package_credit_used"

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    invoke-virtual {v5, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 501
    const-string v3, "total"

    const-string v6, "package_credit_amount"

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    invoke-virtual {v5, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 502
    const-string v2, "grant"

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 503
    const-string v2, "expire"

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 504
    const-string v2, "source"

    const-string v3, "\u534e\u4e3a\u7801\u9053\u989d\u5ea6"

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 505
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_7e} :catch_7f

    .line 507
    goto :goto_80

    .line 506
    :catch_7f
    move-exception v2

    .line 492
    :cond_80
    :goto_80
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 509
    :cond_83
    return-object v0
.end method

.method static cftk(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 101
    sget-object v0, Lcom/codearts/xhx/HuaweiProvider;->CFTK_NAMES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_21

    aget-object v3, v0, v2

    .line 102
    invoke-static {p0, v3}, Lcom/codearts/xhx/HuaweiProvider;->cookieGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 103
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_1e

    .line 104
    :cond_13
    invoke-static {v3}, Lcom/codearts/xhx/HuaweiProvider;->pctDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 105
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1e

    return-object v3

    .line 101
    :cond_1e
    :goto_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 107
    :cond_21
    const-string p0, ""

    return-object p0
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 26

    .line 544
    move-object/from16 v1, p0

    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "invalid"

    if-nez v0, :cond_11

    .line 545
    const-string v0, "\u7f3a\u5c11\u534e\u4e3a\u4f1a\u8bdd Cookie\uff08\u542b devclouddevuibjJ_SESSION_ID\uff09\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u534e\u4e3a\u7801\u9053"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 547
    :cond_11
    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 548
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, "already"

    if-nez v3, :cond_22

    .line 549
    filled-new-array {v4, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 551
    :cond_22
    const-string v3, ""

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v0

    .line 552
    invoke-static {v1, v0}, Lcom/codearts/xhx/HuaweiProvider;->loadCampaigns(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 553
    const/4 v6, 0x0

    const-string v7, "fail"

    if-nez v5, :cond_38

    .line 554
    aget-object v0, v0, v6

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 556
    :cond_38
    invoke-static {v5}, Lcom/codearts/xhx/HuaweiProvider;->findDaily(Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object v5

    .line 557
    if-nez v5, :cond_45

    .line 558
    const-string v0, "\u672a\u627e\u5230\u6bcf\u65e5\u7b7e\u5230\u6d3b\u52a8\uff08\u53ef\u80fd\u5df2\u4e0b\u7ebf\u6216\u6362\u8f6e\u6b21\uff09"

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 560
    :cond_45
    const-string v0, "campaignId"

    const/4 v8, -0x1

    invoke-virtual {v5, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 561
    if-gez v9, :cond_55

    const-string v0, "\u6d3b\u52a8\u7f3a\u5c11 campaignId\uff0c\u65e0\u6cd5\u9886\u53d6"

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 564
    :cond_55
    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->triggerLogin(Ljava/lang/String;)V

    .line 565
    invoke-static {v1, v9}, Lcom/codearts/xhx/HuaweiProvider;->triggerRead(Ljava/lang/String;I)V

    .line 567
    invoke-static {v5}, Lcom/codearts/xhx/HuaweiProvider;->claimed(Lorg/json/JSONObject;)Z

    move-result v0

    const-string v10, "benefitAmount"

    const-string v11, "\uff09"

    const-wide/16 v12, 0x0

    if-eqz v0, :cond_b5

    .line 568
    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->balance(Ljava/lang/String;)I

    move-result v0

    .line 569
    invoke-virtual {v5, v10, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 570
    const-string v2, "benefitUnit"

    const-string v8, "CREDIT"

    invoke-virtual {v5, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_80

    const-string v2, "\u79ef\u5206"

    goto :goto_84

    :cond_80
    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 571
    :goto_84
    cmpl-double v3, v6, v12

    if-lez v3, :cond_ab

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4eca\u65e5\u5df2\u7b7e\u5230\uff08"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    double-to-int v5, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_ad

    :cond_ab
    const-string v2, "\u4eca\u65e5\u5df2\u7b7e\u5230"

    .line 572
    :goto_ad
    invoke-static {v1, v2, v0}, Lcom/codearts/xhx/HuaweiProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 573
    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 575
    :cond_b5
    invoke-static {v5}, Lcom/codearts/xhx/HuaweiProvider;->claimable(Lorg/json/JSONObject;)Z

    move-result v0

    const-string v4, "status"

    const-string v14, "taskStatus"

    const-string v15, "-"

    if-nez v0, :cond_167

    .line 576
    const-string v0, "taskMode"

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 577
    invoke-virtual {v5, v14, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 578
    sget-object v2, Lcom/codearts/xhx/HuaweiProvider;->TASK_MODES:[Ljava/lang/String;

    array-length v3, v2

    :goto_da
    if-ge v6, v3, :cond_135

    aget-object v8, v2, v6

    .line 579
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_132

    const-string v8, "COMPLETED"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_132

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7801\u9053\u4efb\u52a1\u8fd8\u6ca1\u8fbe\u6210\uff08taskStatus="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_fe

    goto :goto_ff

    :cond_fe
    move-object v15, v1

    :goto_ff
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u8fdb\u5ea6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 581
    const-string v1, "taskCurrent"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "taskThreshold"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff1a\u9700\u5148\u5728\u7801\u9053\u5ba2\u6237\u7aef\u5b8c\u6210\u4efb\u52a1\uff0c\u767b\u5f55\u4e8b\u4ef6\u5df2\u8865\u53d1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 580
    return-object v0

    .line 578
    :cond_132
    add-int/lit8 v6, v6, 0x1

    goto :goto_da

    .line 585
    :cond_135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u6d3b\u52a8\u5f53\u524d\u4e0d\u53ef\u9886\u53d6\uff08status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 586
    const-string v1, "?"

    invoke-virtual {v5, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0cclaimable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "claimable"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 585
    return-object v0

    .line 589
    :cond_167
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 590
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 591
    const-string v6, "claimActions"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 592
    if-eqz v6, :cond_1d3

    .line 593
    const/4 v8, 0x0

    :goto_179
    move-object/from16 v17, v2

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v8, v2, :cond_1d5

    .line 594
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 595
    if-eqz v2, :cond_1c8

    move-object/from16 v18, v6

    const-string v6, "benefitId"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_194

    move/from16 v19, v8

    goto :goto_1cc

    .line 596
    :cond_194
    const-string v6, "benefitId"

    move/from16 v19, v8

    const/4 v8, -0x1

    invoke-virtual {v2, v6, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 597
    if-gez v6, :cond_1a0

    goto :goto_1cc

    .line 598
    :cond_1a0
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 599
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1b9

    const-string v8, "ELIGIBLE"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b9

    goto :goto_1cc

    .line 600
    :cond_1b9
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 601
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v6, 0x6

    if-lt v2, v6, :cond_1cc

    goto :goto_1d5

    .line 595
    :cond_1c8
    move-object/from16 v18, v6

    move/from16 v19, v8

    .line 593
    :cond_1cc
    :goto_1cc
    add-int/lit8 v8, v19, 0x1

    move-object/from16 v2, v17

    move-object/from16 v6, v18

    goto :goto_179

    .line 592
    :cond_1d3
    move-object/from16 v17, v2

    .line 605
    :cond_1d5
    :goto_1d5
    nop

    .line 606
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v4, "}"

    const-string v6, "\u9886\u53d6\u5931\u8d25 "

    const-string v8, "/v1/ops/claim"

    move-object/from16 v16, v0

    const-string v0, ",\"idempotentKey\":\"claim_"

    move/from16 v18, v2

    const-string v2, "POST"

    move-object/from16 v19, v3

    const-string v3, "_"

    move-object/from16 v20, v14

    const-string v14, "{\"campaignId\":"

    const/16 v21, 0x1

    if-nez v18, :cond_2c2

    .line 607
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v18, 0x0

    :goto_1fa
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_2b8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    move-object/from16 v22, v15

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 608
    move-object/from16 v23, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v24, v10

    const-string v10, "\",\"channel\":\"WEB\",\"benefitId\":"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 610
    invoke-static {v8, v1, v2, v5}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object v5

    .line 611
    iget-object v10, v5, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    if-nez v10, :cond_27b

    iget-boolean v0, v5, Lcom/codearts/xhx/HuaweiProvider$Doc;->authFailed:Z

    if-eqz v0, :cond_256

    move-object/from16 v2, v17

    goto :goto_257

    :cond_256
    move-object v2, v7

    :goto_257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9886\u53d6\u5931\u8d25\uff08benefitId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v5, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 612
    :cond_27b
    iget-object v10, v5, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v10}, Lcom/codearts/xhx/HuaweiProvider;->ok(Lorg/json/JSONObject;)Z

    move-result v10

    if-nez v10, :cond_2ad

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v5, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->errOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08benefitId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 613
    :cond_2ad
    nop

    .line 614
    move/from16 v18, v21

    move-object/from16 v15, v22

    move-object/from16 v5, v23

    move-object/from16 v10, v24

    goto/16 :goto_1fa

    :cond_2b8
    move-object/from16 v23, v5

    move-object/from16 v24, v10

    move-object/from16 v22, v15

    move/from16 v21, v18

    goto/16 :goto_33e

    .line 616
    :cond_2c2
    move-object/from16 v23, v5

    move-object/from16 v24, v10

    move-object/from16 v22, v15

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\",\"channel\":\"WEB\"}"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 617
    invoke-static {v8, v1, v2, v0}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object v0

    .line 618
    iget-object v3, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    if-nez v3, :cond_319

    iget-boolean v1, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->authFailed:Z

    if-eqz v1, :cond_2fe

    move-object/from16 v2, v17

    goto :goto_2ff

    :cond_2fe
    move-object v2, v7

    :goto_2ff
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9886\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 619
    :cond_319
    iget-object v3, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/codearts/xhx/HuaweiProvider;->ok(Lorg/json/JSONObject;)Z

    move-result v3

    if-nez v3, :cond_33d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/codearts/xhx/HuaweiProvider;->errOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 620
    :cond_33d
    nop

    .line 622
    :goto_33e
    if-nez v21, :cond_347

    const-string v0, "\u6ca1\u6709\u53ef\u9886\u53d6\u7684\u6743\u76ca\uff08claimActions \u4e3a\u7a7a\u4e14\u4e3b\u6d3b\u52a8\u672a\u901a\u8fc7\uff09"

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 624
    :cond_347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "/v1/ops/confirm"

    invoke-static {v3, v1, v2, v0}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object v0

    .line 625
    iget-object v2, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    if-nez v2, :cond_380

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u9886\u53d6\u4f46\u786e\u8ba4\u5931\u8d25\uff08\u4e0b\u6b21\u4f1a\u81ea\u52a8\u8865\u786e\u8ba4\uff09\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 626
    :cond_380
    iget-object v2, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/codearts/xhx/HuaweiProvider;->ok(Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_3a6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b7e\u5230\u786e\u8ba4\u5931\u8d25 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/codearts/xhx/HuaweiProvider;->errOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 629
    :cond_3a6
    nop

    .line 630
    const/4 v0, 0x0

    const/4 v6, 0x0

    :goto_3a9
    const/4 v2, 0x3

    if-ge v6, v2, :cond_3d4

    .line 631
    filled-new-array/range {v19 .. v19}, [Ljava/lang/String;

    move-result-object v2

    .line 632
    invoke-static {v1, v2}, Lcom/codearts/xhx/HuaweiProvider;->loadCampaigns(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 633
    if-eqz v2, :cond_3c5

    .line 634
    invoke-static {v2, v9}, Lcom/codearts/xhx/HuaweiProvider;->findById(Ljava/util/List;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 635
    if-eqz v0, :cond_3c3

    invoke-static {v0}, Lcom/codearts/xhx/HuaweiProvider;->claimed(Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_3c3

    goto :goto_3d4

    .line 637
    :cond_3c3
    move-object v2, v0

    goto :goto_3c6

    .line 633
    :cond_3c5
    move-object v2, v0

    .line 637
    :goto_3c6
    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->triggerLogin(Ljava/lang/String;)V

    .line 639
    const-wide/16 v3, 0x4b0

    :try_start_3cb
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3ce
    .catch Ljava/lang/InterruptedException; {:try_start_3cb .. :try_end_3ce} :catch_3cf

    .line 641
    goto :goto_3d0

    .line 640
    :catch_3cf
    move-exception v0

    .line 630
    :goto_3d0
    add-int/lit8 v6, v6, 0x1

    move-object v0, v2

    goto :goto_3a9

    .line 643
    :cond_3d4
    :goto_3d4
    if-eqz v0, :cond_437

    invoke-static {v0}, Lcom/codearts/xhx/HuaweiProvider;->claimed(Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_3dd

    goto :goto_437

    .line 647
    :cond_3dd
    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->balance(Ljava/lang/String;)I

    move-result v2

    .line 648
    move-object/from16 v3, v23

    move-object/from16 v4, v24

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    .line 649
    invoke-virtual {v0, v4, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 650
    cmpl-double v0, v3, v5

    if-lez v0, :cond_40e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u7b7e\u5230\u6210\u529f +"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    double-to-int v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u79ef\u5206"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_410

    :cond_40e
    const-string v0, "\u7b7e\u5230\u6210\u529f"

    .line 651
    :goto_410
    if-ltz v2, :cond_42d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uff08\u4f59\u989d "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 652
    :cond_42d
    invoke-static {v1, v0, v2}, Lcom/codearts/xhx/HuaweiProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 653
    const-string v1, "success"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 644
    :cond_437
    :goto_437
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9886\u53d6\u63a5\u53e3\u5df2\u8fd4\u56de\uff0c\u4f46\u6d3b\u52a8\u72b6\u6001\u672a\u7ffb\u8f6c\uff08taskStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 645
    if-nez v0, :cond_447

    move-object/from16 v15, v22

    goto :goto_44f

    :cond_447
    move-object/from16 v2, v20

    move-object/from16 v3, v22

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    :goto_44f
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u7a0d\u540e\u518d\u8bd5\u4e00\u6b21"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 644
    return-object v0
.end method

.method private static claimable(Lorg/json/JSONObject;)Z
    .registers 6

    .line 301
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 302
    :cond_4
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->claimed(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_b

    return v0

    .line 303
    :cond_b
    const-string v1, "status"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 304
    sget-object v1, Lcom/codearts/xhx/HuaweiProvider;->ENDED_STATES:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_1d
    if-ge v3, v2, :cond_2b

    aget-object v4, v1, v3

    .line 305
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    return v0

    .line 304
    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 307
    :cond_2b
    const/4 p0, 0x1

    return p0
.end method

.method private static claimed(Lorg/json/JSONObject;)Z
    .registers 11

    .line 279
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 280
    :cond_4
    const-string v1, "claimActions"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 281
    const-string v2, "ELIGIBLE"

    const-string v3, "status"

    const-string v4, ""

    const/4 v5, 0x1

    if-eqz v1, :cond_36

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_36

    .line 282
    move p0, v0

    :goto_1a
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge p0, v6, :cond_35

    .line 283
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 284
    if-nez v6, :cond_27

    goto :goto_32

    .line 285
    :cond_27
    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_32

    return v0

    .line 282
    :cond_32
    :goto_32
    add-int/lit8 p0, p0, 0x1

    goto :goto_1a

    .line 287
    :cond_35
    return v5

    .line 289
    :cond_36
    const-string v1, "taskMode"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 290
    sget-object v6, Lcom/codearts/xhx/HuaweiProvider;->TASK_MODES:[Ljava/lang/String;

    array-length v7, v6

    move v8, v0

    :goto_46
    if-ge v8, v7, :cond_73

    aget-object v9, v6, v8

    .line 291
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_70

    .line 292
    const-string v1, "taskStatus"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "COMPLETED"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 293
    const-string v1, "claimable"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6e

    invoke-virtual {p0, v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_6e

    move v0, v5

    goto :goto_6f

    :cond_6e
    nop

    .line 292
    :goto_6f
    return v0

    .line 290
    :cond_70
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 296
    :cond_73
    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 297
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8a

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8a

    move v0, v5

    :cond_8a
    return v0
.end method

.method private static cookieGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 81
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 82
    :cond_5
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_3b

    aget-object v4, p0, v3

    .line 83
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 84
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 85
    if-gtz v5, :cond_1f

    goto :goto_38

    .line 86
    :cond_1f
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_38

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :cond_38
    :goto_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 88
    :cond_3b
    return-object v0
.end method

.method private static errOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 7

    .line 258
    if-nez p0, :cond_5

    const-string p0, "\u54cd\u5e94\u4e3a\u7a7a"

    return-object p0

    .line 259
    :cond_5
    const-string v0, "code"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    .line 260
    :goto_17
    const-string v2, "message"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 261
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2b

    const-string v4, "msg"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 262
    :cond_2b
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4d

    .line 263
    const-string v5, "error"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 264
    instance-of v5, p0, Lorg/json/JSONObject;

    if-eqz v5, :cond_46

    .line 265
    check-cast p0, Lorg/json/JSONObject;

    .line 266
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 267
    :cond_45
    goto :goto_4d

    :cond_46
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_45

    .line 268
    move-object v4, p0

    check-cast v4, Ljava/lang/String;

    .line 271
    :cond_4d
    :goto_4d
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x8c

    if-le p0, v0, :cond_5a

    const/4 p0, 0x0

    invoke-virtual {v4, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 272
    :cond_5a
    if-nez v1, :cond_65

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_64

    const-string v4, "\u4e1a\u52a1\u5931\u8d25\uff08\u54cd\u5e94\u6ca1\u6709 code \u5b57\u6bb5\uff09"

    :cond_64
    return-object v4

    .line 273
    :cond_65
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const-string v0, "code="

    if-eqz p0, :cond_7b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_92

    :cond_7b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_92
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 514
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->fetchMetrics(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->expiryItemsFrom(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static expiryItemsFrom(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 8

    .line 519
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 520
    if-nez p0, :cond_8

    return-object v0

    .line 521
    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5f

    .line 522
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 523
    if-eqz v2, :cond_5c

    const-string v3, ""

    const-string v4, "name"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v5, "usageTotalPackageCredit"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    goto :goto_5c

    .line 524
    :cond_2a
    const-string v3, "package_credit_expiring_amount"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 525
    cmpg-double v5, v2, v5

    if-gtz v5, :cond_37

    goto :goto_5c

    .line 527
    :cond_37
    :try_start_37
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 528
    const-string v6, "\u7801\u9053 7 \u5929\u5185\u5230\u671f\u989d\u5ea6"

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 529
    const-string v4, "points"

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v5, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 530
    const-string v2, "expire"

    const-string v3, "7 \u5929\u5185"

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 531
    const-string v2, "expireDays"

    const/4 v3, 0x7

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 532
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_5a} :catch_5b

    .line 534
    goto :goto_5c

    .line 533
    :catch_5b
    move-exception v2

    .line 521
    :cond_5c
    :goto_5c
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 536
    :cond_5f
    return-object v0
.end method

.method private static fetchMetrics(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 5

    .line 468
    const-string v0, "metrics"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://devcloud.cn-north-4.huaweicloud.com/chat/snap-manager/v1/statistics/plugin?_="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GET"

    const/4 v3, 0x0

    invoke-static {v1, p0, v2, v3}, Lcom/codearts/xhx/HuaweiProvider;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Resp;

    move-result-object p0

    .line 469
    if-eqz p0, :cond_5d

    iget-boolean v1, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->network:Z

    if-nez v1, :cond_5d

    iget v1, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_2d

    goto :goto_5d

    .line 471
    :cond_2d
    :try_start_2d
    iget-object v1, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_34

    const-string p0, ""

    goto :goto_3a

    :cond_34
    iget-object p0, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 472
    :goto_3a
    const-string v1, "{"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_43

    return-object v3

    .line 473
    :cond_43
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 474
    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 475
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 476
    if-nez v1, :cond_5a

    if-eqz p0, :cond_5a

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_5a} :catch_5b

    .line 477
    :cond_5a
    return-object v1

    .line 478
    :catch_5b
    move-exception p0

    .line 479
    return-object v3

    .line 469
    :cond_5d
    :goto_5d
    return-object v3
.end method

.method private static findById(Ljava/util/List;I)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;I)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 338
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 339
    const-string v1, "campaignId"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, p1, :cond_1a

    return-object v0

    .line 340
    :cond_1a
    goto :goto_4

    .line 341
    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findDaily(Ljava/util/List;)Lorg/json/JSONObject;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 311
    nop

    .line 312
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 313
    const-string v5, "type"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 314
    sget-object v6, Lcom/codearts/xhx/HuaweiProvider;->DAILY_TYPES:[Ljava/lang/String;

    array-length v7, v6

    :goto_25
    if-ge v4, v7, :cond_3c

    aget-object v8, v6, v4

    .line 315
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_39

    .line 316
    invoke-static {v3}, Lcom/codearts/xhx/HuaweiProvider;->claimable(Lorg/json/JSONObject;)Z

    move-result v8

    if-eqz v8, :cond_36

    return-object v3

    .line 317
    :cond_36
    if-nez v2, :cond_39

    move-object v2, v3

    .line 314
    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    .line 320
    :cond_3c
    goto :goto_7

    .line 321
    :cond_3d
    if-eqz v2, :cond_40

    return-object v2

    .line 322
    :cond_40
    nop

    .line 323
    nop

    .line 324
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v2, v1

    :goto_47
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 325
    invoke-static {v3}, Lcom/codearts/xhx/HuaweiProvider;->claimable(Lorg/json/JSONObject;)Z

    move-result v5

    if-eqz v5, :cond_5d

    .line 326
    nop

    .line 327
    add-int/lit8 v4, v4, 0x1

    move-object v2, v3

    .line 329
    :cond_5d
    goto :goto_47

    .line 330
    :cond_5e
    const/4 v0, 0x1

    if-ne v4, v0, :cond_62

    return-object v2

    .line 331
    :cond_62
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_66
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 332
    const-string v3, "campaignId"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v0, :cond_7c

    return-object v2

    .line 333
    :cond_7c
    goto :goto_66

    .line 334
    :cond_7d
    return-object v1
.end method

.method public static hasSession(Ljava/lang/String;)Z
    .registers 6

    .line 92
    const/4 v0, 0x0

    if-eqz p0, :cond_22

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_22

    .line 93
    :cond_a
    sget-object v1, Lcom/codearts/xhx/HuaweiProvider;->SESSION_NAMES:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_e
    if-ge v3, v2, :cond_21

    aget-object v4, v1, v3

    .line 94
    invoke-static {p0, v4}, Lcom/codearts/xhx/HuaweiProvider;->cookieGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1e

    const/4 p0, 0x1

    return p0

    .line 93
    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 96
    :cond_21
    return v0

    .line 92
    :cond_22
    :goto_22
    return v0
.end method

.method private static headers(Ljava/net/HttpURLConnection;Ljava/lang/String;Z)V
    .registers 5

    .line 146
    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36 Edg/153.0.0.0"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v0, "Agent-Type"

    const-string v1, "PromptCenter"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    const-string v0, "x-language"

    const-string v1, "zh-cn"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    const-string v0, "language"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    const-string v0, "X-Language"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    const-string v0, "x-requested-with"

    const-string v1, "XMLHttpRequest"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v0, "x-codearts-doer-scenario-type"

    const-string v1, "web"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    const-string v0, "accept"

    const-string v1, "application/json, text/plain, */*"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string v0, "referer"

    const-string v1, "https://devcloud.cn-north-4.huaweicloud.com/chat/home"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    if-nez p1, :cond_40

    const-string v0, ""

    goto :goto_41

    :cond_40
    move-object v0, p1

    :goto_41
    const-string v1, "Cookie"

    invoke-virtual {p0, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    invoke-static {p1}, Lcom/codearts/xhx/HuaweiProvider;->cftk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 157
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, "cftk"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    :cond_55
    if-eqz p2, :cond_5e

    const-string p1, "Content-Type"

    const-string p2, "application/json"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_5e
    return-void
.end method

.method public static init(Landroid/content/SharedPreferences;)V
    .registers 1

    .line 63
    sput-object p0, Lcom/codearts/xhx/HuaweiProvider;->sp:Landroid/content/SharedPreferences;

    .line 64
    return-void
.end method

.method private static loadCampaigns(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 346
    const-string v0, "/v1/ops/delivery?channel=WEB"

    const-string v1, "GET"

    const/4 v2, 0x0

    invoke-static {v0, p0, v1, v2}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object v0

    .line 347
    iget-object v1, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-nez v1, :cond_13

    .line 348
    iget-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    aput-object p0, p1, v3

    .line 349
    return-object v2

    .line 351
    :cond_13
    iget-object v1, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->ok(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_37

    .line 352
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u534e\u4e3a\u6d3b\u52a8\u67e5\u8be2\u5931\u8d25 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/codearts/xhx/HuaweiProvider;->errOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v3

    .line 353
    return-object v2

    .line 355
    :cond_37
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 356
    iget-object v0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    const-string v4, "data"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 357
    if-nez v0, :cond_47

    goto :goto_4d

    :cond_47
    const-string v2, "items"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 358
    :goto_4d
    if-eqz v2, :cond_62

    .line 359
    move v0, v3

    :goto_50
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_62

    .line 360
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 361
    if-eqz v4, :cond_5f

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    :cond_5f
    add-int/lit8 v0, v0, 0x1

    goto :goto_50

    .line 364
    :cond_62
    invoke-static {v1, p0}, Lcom/codearts/xhx/HuaweiProvider;->mergeTasks(Ljava/util/List;Ljava/lang/String;)V

    .line 365
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_6f

    const-string p0, "\u534e\u4e3a\u6d3b\u52a8\u5217\u8868\u4e3a\u7a7a\uff08\u53ef\u80fd\u672a\u767b\u5f55\u6216\u6d3b\u52a8\u4e0b\u7ebf\uff09"

    aput-object p0, p1, v3

    .line 366
    :cond_6f
    return-object v1
.end method

.method private static markDone(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 425
    sget-object v0, Lcom/codearts/xhx/HuaweiProvider;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5

    return-void

    .line 426
    :cond_5
    sget-object v0, Lcom/codearts/xhx/HuaweiProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/codearts/xhx/HuaweiProvider;->todayBj()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 427
    return-void
.end method

.method private static markKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 410
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    :cond_8
    const-string p0, "no-uid"

    .line 411
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hw_done_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mergeTasks(Ljava/util/List;Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 370
    const-string v0, "/v1/ops/tasks/conversation?channel=WEB"

    const-string v1, "GET"

    const/4 v2, 0x0

    invoke-static {v0, p1, v1, v2}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object p1

    .line 371
    iget-object v0, p1, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    if-nez v0, :cond_e

    return-void

    .line 372
    :cond_e
    iget-object v0, p1, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 373
    if-nez v0, :cond_2b

    .line 374
    iget-object p1, p1, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 375
    if-nez p1, :cond_22

    move-object v0, v2

    goto :goto_29

    :cond_22
    const-string v0, "items"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    move-object v0, p1

    :goto_29
    move-object p1, v0

    goto :goto_2c

    .line 373
    :cond_2b
    move-object p1, v0

    .line 377
    :goto_2c
    if-nez p1, :cond_2f

    return-void

    .line 378
    :cond_2f
    const-string v0, "current"

    const-string v1, "taskCurrent"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "threshold"

    const-string v1, "taskThreshold"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mode"

    const-string v1, "taskMode"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "benefitStatus"

    const-string v1, "taskBenefitStatus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "needRemindToday"

    const-string v1, "taskNeedRemindToday"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "taskStatus"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v3 .. v8}, [[Ljava/lang/String;

    move-result-object v1

    .line 381
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_65
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lorg/json/JSONObject;

    .line 382
    const-string v0, "campaignId"

    const/4 v4, -0x1

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 383
    nop

    .line 384
    const/4 v6, 0x0

    move v7, v6

    :goto_7c
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_93

    .line 385
    invoke-virtual {p1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 386
    if-eqz v8, :cond_90

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v5, :cond_90

    .line 387
    nop

    .line 388
    goto :goto_94

    .line 384
    :cond_90
    add-int/lit8 v7, v7, 0x1

    goto :goto_7c

    :cond_93
    move-object v8, v2

    .line 391
    :goto_94
    if-nez v8, :cond_97

    goto :goto_65

    .line 392
    :cond_97
    move v4, v6

    :goto_98
    const/4 v0, 0x6

    if-ge v4, v0, :cond_b6

    aget-object v0, v1, v4

    .line 393
    aget-object v5, v0, v6

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b3

    .line 395
    const/4 v5, 0x1

    :try_start_a6
    aget-object v5, v0, v5

    aget-object v0, v0, v6

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_b1} :catch_b2

    .line 397
    goto :goto_b3

    .line 396
    :catch_b2
    move-exception v0

    .line 392
    :cond_b3
    :goto_b3
    add-int/lit8 v4, v4, 0x1

    goto :goto_98

    .line 400
    :cond_b6
    goto :goto_65

    .line 401
    :cond_b7
    return-void
.end method

.method private static ok(Lorg/json/JSONObject;)Z
    .registers 5

    .line 250
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 251
    :cond_4
    const-string v1, "success"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_14

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_14

    return v0

    .line 252
    :cond_14
    const-string v1, "code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v1, "data"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2b

    move v0, v3

    :cond_2b
    return v0

    .line 253
    :cond_2c
    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 254
    if-eqz p0, :cond_37

    const/16 v1, 0xc8

    if-ne p0, v1, :cond_38

    :cond_37
    move v0, v3

    :cond_38
    return v0
.end method

.method private static parse(Lcom/codearts/xhx/HuaweiProvider$Resp;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;
    .registers 8

    .line 211
    new-instance v0, Lcom/codearts/xhx/HuaweiProvider$Doc;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/codearts/xhx/HuaweiProvider$Doc;-><init>(Lcom/codearts/xhx/HuaweiProvider$1;)V

    .line 212
    if-eqz p0, :cond_10e

    iget-boolean v2, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->network:Z

    if-eqz v2, :cond_e

    goto/16 :goto_10e

    .line 216
    :cond_e
    iget v2, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    const/16 v3, 0x191

    const/4 v4, 0x1

    if-eq v2, v3, :cond_ee

    iget v2, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    const/16 v3, 0x193

    if-ne v2, v3, :cond_1d

    goto/16 :goto_ee

    .line 221
    :cond_1d
    iget-object v2, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;

    const-string v3, ""

    if-nez v2, :cond_25

    move-object v2, v3

    goto :goto_2b

    :cond_25
    iget-object v2, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 222
    :goto_2b
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_51

    .line 223
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u534e\u4e3a\u63a5\u53e3\u8fd4\u56de\u7a7a\u54cd\u5e94\uff08HTTP "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09\uff1a\u591a\u534a\u662f\u767b\u5f55\u6001\u4e0d\u5b8c\u6574"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    .line 224
    iput-boolean v4, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->authFailed:Z

    .line 225
    return-object v0

    .line 227
    :cond_51
    const-string v5, "{"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_81

    const-string v5, "["

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_81

    .line 228
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u534e\u4e3a\u63a5\u53e3\u8fd4\u56de\u7684\u4e0d\u662f JSON\uff08HTTP "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09\uff1a\u5934\u7ec4\u4e0d\u5b8c\u6574\u6216\u767b\u5f55\u6001\u5931\u6548"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    .line 229
    iput-boolean v4, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->authFailed:Z

    .line 230
    return-object v0

    .line 233
    :cond_81
    :try_start_81
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_88} :catch_d3

    .line 237
    nop

    .line 238
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    const-string v4, "error"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v2, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    const-string v4, "message"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 239
    const-string v2, "csrf"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_d2

    .line 240
    invoke-static {p1}, Lcom/codearts/xhx/HuaweiProvider;->cftk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_cb

    .line 241
    const-string p0, "CSRF \u4ee4\u724c\u6ca1\u53d6\u5230\uff08csrf validate fail\uff09\uff1aCookie \u91cc\u7f3a cftk\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u534e\u4e3a\u7801\u9053\u91c7\u96c6"

    goto :goto_cd

    .line 242
    :cond_cb
    const-string p0, "CSRF \u6821\u9a8c\u5931\u8d25\uff1aCookie \u91cc\u7684 cftk \u4e0e\u4f1a\u8bdd\u4e0d\u5339\u914d\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u91c7\u96c6"

    :goto_cd
    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    .line 243
    iput-object v1, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    .line 244
    return-object v0

    .line 246
    :cond_d2
    return-object v0

    .line 234
    :catch_d3
    move-exception p0

    .line 235
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u534e\u4e3a\u63a5\u53e3 JSON \u89e3\u6790\u5931\u8d25\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    .line 236
    return-object v0

    .line 217
    :cond_ee
    :goto_ee
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u534e\u4e3a\u767b\u5f55\u6001\u5df2\u5931\u6548\uff08HTTP "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09\uff1a\u4f1a\u8bdd\u9759\u7f6e 30~60 \u5206\u949f\u4f1a\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u534e\u4e3a\u7801\u9053"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    .line 218
    iput-boolean v4, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->authFailed:Z

    .line 219
    return-object v0

    .line 213
    :cond_10e
    :goto_10e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u7edc\u9519\u8bef\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_11e

    const-string p0, "\u65e0\u54cd\u5e94"

    goto :goto_120

    :cond_11e
    iget-object p0, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;

    :goto_120
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    .line 214
    return-object v0
.end method

.method private static pctDecode(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 111
    const/16 v0, 0x25

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_9

    return-object p0

    .line 112
    :cond_9
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 113
    const/4 v2, 0x0

    .line 114
    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3f

    .line 115
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 116
    if-ne v3, v0, :cond_38

    add-int/lit8 v4, v2, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_38

    .line 118
    add-int/lit8 v4, v2, 0x1

    add-int/lit8 v5, v2, 0x3

    :try_start_27
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x10

    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_34} :catch_37

    .line 119
    nop

    .line 120
    move v2, v5

    goto :goto_f

    .line 121
    :catch_37
    move-exception v4

    .line 124
    :cond_38
    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 125
    add-int/lit8 v2, v2, 0x1

    .line 126
    goto :goto_f

    .line 128
    :cond_3f
    :try_start_3f
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_4a} :catch_4b

    return-object v0

    .line 129
    :catch_4b
    move-exception v0

    .line 130
    return-object p0
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 433
    const/4 v0, 0x0

    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3a

    .line 434
    :cond_a
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->hasSession(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    return-object v0

    .line 435
    :cond_11
    const-string v1, "/v1/ops/delivery?channel=WEB"

    const-string v2, "GET"

    invoke-static {v1, p0, v2, v0}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object v1

    .line 436
    iget-object v2, v1, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    if-nez v2, :cond_1e

    return-object v0

    .line 437
    :cond_1e
    iget-object v1, v1, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/codearts/xhx/HuaweiProvider;->ok(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_27

    return-object v0

    .line 438
    :cond_27
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 439
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_33

    const-string p0, "huawei"

    .line 440
    :cond_33
    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 433
    :cond_3a
    :goto_3a
    return-object v0
.end method

.method private static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Resp;
    .registers 9

    .line 162
    const-string v0, "POST"

    .line 163
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 165
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_7
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    sget-object p0, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v3, p0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_14} :catch_9d
    .catchall {:try_start_7 .. :try_end_14} :catchall_9b

    .line 166
    :try_start_14
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 167
    const/16 v2, 0x3a98

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 168
    const/16 v2, 0x4e20

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 169
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 170
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {p0, p1, v3}, Lcom/codearts/xhx/HuaweiProvider;->headers(Ljava/net/HttpURLConnection;Ljava/lang/String;Z)V

    .line 171
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_30} :catch_98
    .catchall {:try_start_14 .. :try_end_30} :catchall_95

    const-string p2, "UTF-8"

    if-eqz p1, :cond_51

    .line 172
    :try_start_34
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 173
    if-nez p3, :cond_3b

    const-string p3, "{}"

    :cond_3b
    invoke-virtual {p3, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 174
    array-length p3, p1

    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 175
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 176
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 178
    :cond_51
    new-instance p1, Lcom/codearts/xhx/HuaweiProvider$Resp;

    invoke-direct {p1}, Lcom/codearts/xhx/HuaweiProvider$Resp;-><init>()V

    .line 179
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    iput p3, p1, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    .line 180
    iget p3, p1, Lcom/codearts/xhx/HuaweiProvider$Resp;->status:I

    const/16 v0, 0x190

    if-lt p3, v0, :cond_67

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_6b

    :cond_67
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    .line 181
    :goto_6b
    if-eqz p3, :cond_8e

    .line 182
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 183
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 185
    :goto_76
    invoke-virtual {p3, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_80

    invoke-virtual {v0, v3, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_76

    .line 186
    :cond_80
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 187
    new-instance p3, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {p3, v0, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p3, p1, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_8e} :catch_98
    .catchall {:try_start_34 .. :try_end_8e} :catchall_95

    .line 189
    :cond_8e
    nop

    .line 196
    if-eqz p0, :cond_94

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 189
    :cond_94
    return-object p1

    .line 196
    :catchall_95
    move-exception p1

    move-object v2, p0

    goto :goto_c1

    .line 190
    :catch_98
    move-exception p1

    move-object v2, p0

    goto :goto_9e

    .line 196
    :catchall_9b
    move-exception p1

    goto :goto_c1

    .line 190
    :catch_9d
    move-exception p1

    .line 191
    :goto_9e
    :try_start_9e
    new-instance p0, Lcom/codearts/xhx/HuaweiProvider$Resp;

    invoke-direct {p0}, Lcom/codearts/xhx/HuaweiProvider$Resp;-><init>()V

    .line 192
    iput-boolean v1, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->network:Z

    .line 193
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_b4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    goto :goto_b8

    :cond_b4
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_b8
    iput-object p1, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;
    :try_end_ba
    .catchall {:try_start_9e .. :try_end_ba} :catchall_9b

    .line 194
    nop

    .line 196
    if-eqz v2, :cond_c0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 194
    :cond_c0
    return-object p0

    .line 196
    :goto_c1
    if-eqz v2, :cond_c6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 197
    :cond_c6
    throw p1
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 445
    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_9

    return-object v1

    .line 446
    :cond_9
    const-string v0, "GET"

    const/4 v2, 0x0

    const-string v3, "/v1/ops/delivery?channel=WEB"

    invoke-static {v3, p0, v0, v2}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    move-result-object p0

    .line 447
    iget-boolean v0, p0, Lcom/codearts/xhx/HuaweiProvider$Doc;->authFailed:Z

    if-eqz v0, :cond_17

    return-object v1

    .line 448
    :cond_17
    iget-object v0, p0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    const-string v1, "error"

    if-nez v0, :cond_1e

    return-object v1

    .line 449
    :cond_1e
    iget-object p0, p0, Lcom/codearts/xhx/HuaweiProvider$Doc;->json:Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->ok(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_28

    const-string v1, "ok"

    :cond_28
    return-object v1
.end method

.method private static todayBj()Ljava/lang/String;
    .registers 3

    .line 404
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 405
    const-string v1, "Asia/Shanghai"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 406
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static todayDone(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 416
    sget-object v0, Lcom/codearts/xhx/HuaweiProvider;->sp:Landroid/content/SharedPreferences;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 417
    :cond_7
    sget-object v0, Lcom/codearts/xhx/HuaweiProvider;->sp:Landroid/content/SharedPreferences;

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/HuaweiProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 418
    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_3b

    .line 419
    :cond_1e
    const-string v0, "\\|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 420
    array-length v0, p0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_3a

    invoke-static {}, Lcom/codearts/xhx/HuaweiProvider;->todayBj()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    goto :goto_3a

    .line 421
    :cond_36
    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 420
    :cond_3a
    :goto_3a
    return-object v1

    .line 418
    :cond_3b
    :goto_3b
    return-object v1
.end method

.method private static triggerLogin(Ljava/lang/String;)V
    .registers 5

    .line 657
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 658
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 659
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"triggerEvent\":\"user.login\",\"channel\":\"WEB\",\"idempotentKey\":\"login-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 661
    const-string v1, "/v1/ops/events/trigger"

    const-string v2, "POST"

    invoke-static {v1, p0, v2, v0}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    .line 662
    return-void
.end method

.method private static triggerRead(Ljava/lang/String;I)V
    .registers 4

    .line 665
    if-gez p1, :cond_3

    return-void

    .line 666
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"triggerEvent\":\"campaign.read\",\"readCampaignIds\":["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "],\"idempotentKey\":\"read_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\",\"channel\":\"WEB\"}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 668
    const-string v0, "/v1/ops/events/trigger"

    const-string v1, "POST"

    invoke-static {v0, p0, v1, p1}, Lcom/codearts/xhx/HuaweiProvider;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/HuaweiProvider$Doc;

    .line 669
    return-void
.end method

.method public static uidOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 136
    const-string v0, "agencyID"

    invoke-static {p0, v0}, Lcom/codearts/xhx/HuaweiProvider;->cookieGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    .line 138
    :cond_d
    sget-object v0, Lcom/codearts/xhx/HuaweiProvider;->SESSION_NAMES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_12
    if-ge v3, v1, :cond_30

    aget-object v4, v0, v3

    .line 139
    invoke-static {p0, v4}, Lcom/codearts/xhx/HuaweiProvider;->cookieGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 140
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2d

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x18

    if-le p0, v0, :cond_2c

    invoke-virtual {v4, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :cond_2c
    return-object v4

    .line 138
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 142
    :cond_30
    const-string p0, ""

    return-object p0
.end method
