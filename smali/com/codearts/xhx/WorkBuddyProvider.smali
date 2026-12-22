.class public final Lcom/codearts/xhx/WorkBuddyProvider;
.super Ljava/lang/Object;
.source "WorkBuddyProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/WorkBuddyProvider$Resp;
    }
.end annotation


# static fields
.field private static final CHAT:Ljava/lang/String; = "https://copilot.tencent.com"

.field private static final CODE_LOGIN_PENDING:I = 0x2bd1

.field public static final DESKTOP_UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36"

.field private static final GROWTH:Ljava/lang/String; = "/v2/activity/growth"

.field private static final HOSTS:[Ljava/lang/String;

.field public static final ID:Ljava/lang/String; = "workbuddy"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://www.workbuddy.cn/login"

.field private static final PAGE_BODY:Ljava/lang/String;

.field private static final PKG_CODES:[Ljava/lang/String;

.field public static final P_AUTH_STATE:Ljava/lang/String; = "/v2/plugin/auth/state"

.field public static final P_AUTH_TOKEN:Ljava/lang/String; = "/v2/plugin/auth/token"

.field private static final P_CHECKIN:Ljava/lang/String; = "/v2/billing/meter/daily-checkin"

.field private static final P_CHECKIN_ALT:Ljava/lang/String; = "/billing/meter/daily-checkin"

.field private static final P_CHECKIN_STATUS:Ljava/lang/String; = "/billing/meter/checkin-activity-status"

.field private static final P_CHECKIN_STATUS_V2:Ljava/lang/String; = "/v2/billing/meter/checkin-activity-status"

.field private static final P_FREE:Ljava/lang/String; = "/billing/meter/get-user-resource-free-packages"

.field public static final P_LOGIN_ACCOUNT:Ljava/lang/String; = "/v2/plugin/login/account"

.field private static final P_PAID:Ljava/lang/String; = "/billing/meter/get-user-resource-paid-packages"

.field private static final P_SUMMARY:Ljava/lang/String; = "/billing/meter/get-user-resource-summary"

.field public static final SOURCE:Ljava/lang/String; = "\u626b\u7801\u767b\u5f55"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

.field private static final WEB:Ljava/lang/String; = "https://www.workbuddy.cn"

.field private static final WEB_UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36"


# direct methods
.method static constructor <clinit>()V
    .registers 22

    .line 34
    const-string v0, "https://www.codebuddy.cn"

    const-string v1, "https://www.workbuddy.ai"

    const-string v2, "https://www.workbuddy.cn"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    .line 44
    const-string v20, "TCACA_code_040_mi9rCYg46x"

    const-string v21, "TCACA_code_043_6oIkxT7Z0S"

    const-string v1, "TCACA_code_001_PqouKr6QWV"

    const-string v2, "TCACA_code_002_AkiJS3ZHF5"

    const-string v3, "TCACA_code_003_FAnt7lcmRT"

    const-string v4, "TCACA_code_005_maRGyrHhw1"

    const-string v5, "TCACA_code_006_DbXS0lrypC"

    const-string v6, "TCACA_code_007_nzdH5h4Nl0"

    const-string v7, "TCACA_code_008_cfWoLwvjU4"

    const-string v8, "TCACA_code_009_0XmEQc2xOf"

    const-string v9, "TCACA_code_023_4xbGhMrE6q"

    const-string v10, "TCACA_code_026_BaESVICNoi"

    const-string v11, "TCACA_code_027_0FCGVA6vSa"

    const-string v12, "TCACA_code_028_NtpWi0jzXs"

    const-string v13, "TCACA_code_029_6wCGEWquYy"

    const-string v14, "TCACA_code_030_BjSt89qTvr"

    const-string v15, "TCACA_code_035_ArVxJcGDsm"

    const-string v16, "TCACA_code_036_lupO5WgNdG"

    const-string v17, "TCACA_code_037_WxOD3MpI2o"

    const-string v18, "TCACA_code_038_OhvqZtiPKr"

    const-string v19, "TCACA_code_039_KRcQj7wUat"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/WorkBuddyProvider;->PKG_CODES:[Ljava/lang/String;

    .line 52
    invoke-static {}, Lcom/codearts/xhx/WorkBuddyProvider;->buildPageBody()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/WorkBuddyProvider;->PAGE_BODY:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    return-void
.end method

.method public static accountInfo(Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    .line 230
    const-string v0, ""

    sget-object v1, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v2, "/v2/plugin/account"

    const-string v3, "GET"

    const/4 v4, 0x0

    invoke-static {v1, v2, p0, v3, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 231
    if-eqz p0, :cond_4d

    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_4d

    iget-object v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_1d

    goto :goto_4d

    .line 233
    :cond_1d
    :try_start_1d
    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 234
    if-nez p0, :cond_2d

    return-object v4

    .line 235
    :cond_2d
    const-string v1, "nickname"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 236
    const-string v2, "phoneNumber"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 237
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    return-object v4

    .line 238
    :cond_46
    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_4a} :catch_4b

    return-object p0

    .line 239
    :catch_4b
    move-exception p0

    .line 240
    return-object v4

    .line 231
    :cond_4d
    :goto_4d
    return-object v4
.end method

.method private static any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;
    .registers 10

    .line 130
    nop

    .line 131
    sget-object v0, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_1c

    aget-object v4, v0, v3

    .line 132
    invoke-static {v4, p0, p1, p2, p3}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v4

    .line 133
    if-nez v4, :cond_11

    goto :goto_19

    .line 134
    :cond_11
    iget v2, v4, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v5, 0xc8

    if-ne v2, v5, :cond_18

    return-object v4

    .line 135
    :cond_18
    move-object v2, v4

    .line 131
    :goto_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 137
    :cond_1c
    return-object v2
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 16

    .line 350
    const-string v0, "CycleRemainCapacity"

    const-string v1, "{}"

    const-string v2, "/billing/meter/get-user-resource-summary"

    const-string v3, "POST"

    invoke-static {v2, p0, v3, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v1

    .line 351
    const/16 v2, 0xc8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_76

    iget v6, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-ne v6, v2, :cond_76

    .line 354
    :try_start_16
    new-instance v6, Lorg/json/JSONObject;

    iget-object v7, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 355
    const-string v7, "data"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 356
    if-nez v6, :cond_27

    const/4 v6, 0x0

    goto :goto_2d

    :cond_27
    const-string v7, "Packages"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 357
    :goto_2d
    if-eqz v6, :cond_57

    .line 358
    nop

    .line 359
    nop

    .line 360
    const-wide/16 v7, 0x0

    move v9, v5

    move v10, v9

    move-wide v11, v7

    :goto_36
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v9, v13, :cond_53

    .line 361
    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 362
    if-nez v13, :cond_43

    goto :goto_50

    .line 363
    :cond_43
    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_4a

    goto :goto_50

    .line 364
    :cond_4a
    invoke-virtual {v13, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_4e} :catch_58

    .line 365
    add-long/2addr v11, v13

    .line 366
    move v10, v4

    .line 360
    :goto_50
    add-int/lit8 v9, v9, 0x1

    goto :goto_36

    .line 368
    :cond_53
    if-eqz v10, :cond_57

    long-to-int p0, v11

    return p0

    .line 371
    :cond_57
    goto :goto_59

    .line 370
    :catch_58
    move-exception v0

    .line 372
    :goto_59
    iget-object v0, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    const-string v10, "credit"

    const-string v11, "total"

    const-string v6, "remaining"

    const-string v7, "totalRemaining"

    const-string v8, "available"

    const-string v9, "balance"

    filled-new-array/range {v6 .. v11}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->pickNumber(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 373
    if-eqz v0, :cond_76

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 375
    :cond_76
    nop

    .line 376
    nop

    .line 377
    const-string v0, "/billing/meter/get-user-resource-free-packages"

    const-string v1, "/billing/meter/get-user-resource-paid-packages"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 378
    move v1, v5

    move v6, v1

    :goto_82
    const/4 v7, 0x2

    if-ge v5, v7, :cond_b4

    aget-object v7, v0, v5

    .line 379
    sget-object v8, Lcom/codearts/xhx/WorkBuddyProvider;->PAGE_BODY:Ljava/lang/String;

    invoke-static {v7, p0, v3, v8}, Lcom/codearts/xhx/WorkBuddyProvider;->any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v7

    .line 380
    if-eqz v7, :cond_b1

    iget v8, v7, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-ne v8, v2, :cond_b1

    .line 381
    iget-object v7, v7, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    const-string v12, "quantity"

    const-string v13, "total"

    const-string v8, "remaining"

    const-string v9, "totalRemaining"

    const-string v10, "amount"

    const-string v11, "credit"

    filled-new-array/range {v8 .. v13}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/codearts/xhx/WorkBuddyProvider;->pickNumber(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    .line 382
    if-eqz v7, :cond_b1

    .line 383
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v6, v1

    .line 384
    move v1, v4

    .line 378
    :cond_b1
    add-int/lit8 v5, v5, 0x1

    goto :goto_82

    .line 388
    :cond_b4
    if-eqz v1, :cond_b7

    goto :goto_b8

    :cond_b7
    const/4 v6, -0x1

    :goto_b8
    return v6
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 17

    .line 475
    const-string v1, "source"

    const-string v2, "expire"

    const-string v3, "grant"

    const-string v4, "total"

    const-string v5, "used"

    const-string v6, "points"

    const-string v7, "name"

    const-string v8, ""

    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/WorkBuddyProvider;->packages(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 476
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 477
    const/4 v0, 0x0

    move v11, v0

    :goto_1b
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v11, v0, :cond_7f

    .line 478
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 479
    if-nez v0, :cond_2b

    move-object/from16 p0, v9

    move-object v15, v10

    goto :goto_79

    .line 481
    :cond_2b
    :try_start_2b
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 482
    const-string v13, "kind"

    const-string v14, "package"

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 483
    const-string v13, "\u79ef\u5206\u5305"

    invoke-virtual {v0, v7, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v7, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_40} :catch_75

    .line 484
    const-wide/16 v13, 0x0

    move-object/from16 p0, v9

    move-object v15, v10

    :try_start_45
    invoke-virtual {v0, v6, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-virtual {v12, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 485
    invoke-virtual {v0, v5, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-virtual {v12, v5, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 486
    invoke-virtual {v0, v4, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-virtual {v12, v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 487
    invoke-virtual {v0, v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 488
    invoke-virtual {v0, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 489
    invoke-virtual {v0, v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 490
    invoke-virtual {v15, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_72} :catch_73

    .line 492
    goto :goto_79

    .line 491
    :catch_73
    move-exception v0

    goto :goto_79

    :catch_75
    move-exception v0

    move-object/from16 p0, v9

    move-object v15, v10

    .line 477
    :goto_79
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v9, p0

    move-object v10, v15

    goto :goto_1b

    .line 494
    :cond_7f
    move-object v15, v10

    return-object v15
.end method

.method private static brief(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 766
    const/16 v0, 0x5a

    invoke-static {p0, v0}, Lcom/codearts/xhx/WorkBuddyProvider;->brief(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static brief(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 770
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 771
    :cond_5
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 772
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_1c

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1c
    return-object p0
.end method

.method private static buildPageBody()Ljava/lang/String;
    .registers 5

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"PageNumber\":1,\"PageSize\":200,\"Status\":[0,3],\"PackageCodes\":["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    const/4 v1, 0x0

    :goto_8
    sget-object v2, Lcom/codearts/xhx/WorkBuddyProvider;->PKG_CODES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_28

    .line 58
    if-lez v1, :cond_14

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 59
    :cond_14
    const/16 v2, 0x22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/codearts/xhx/WorkBuddyProvider;->PKG_CODES:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 61
    :cond_28
    const-string v1, "],\"NeedRenewInfo\":true}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;
    .registers 11

    .line 76
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/WorkBuddyProvider$Resp;
    .registers 10

    .line 80
    const-string v0, "true"

    .line 81
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 83
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_22} :catch_12a
    .catchall {:try_start_6 .. :try_end_22} :catchall_123

    .line 84
    :try_start_22
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 85
    const/16 v2, 0x3a98

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 86
    const/16 v2, 0x4e20

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 87
    const-string v2, "Accept"

    const-string v3, "application/json, text/plain, */*"

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v2, "Origin"

    invoke-virtual {p1, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v2, "Referer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "/"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    if-eqz p5, :cond_71

    .line 92
    const-string p0, "X-No-Authorization"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string p0, "X-No-User-Id"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string p0, "X-No-Enterprise-Id"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string p0, "X-No-Department-Info"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a6

    .line 96
    :cond_71
    if-eqz p2, :cond_86

    const-string p0, "ck:"

    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_86

    .line 97
    const-string p0, "Cookie"

    const/4 p5, 0x3

    invoke-virtual {p2, p5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a6

    .line 98
    :cond_86
    if-eqz p2, :cond_a6

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_a6

    .line 99
    const-string p0, "Authorization"

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Bearer "

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    :cond_a6
    :goto_a6
    const-string p0, "POST"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_ac} :catch_121
    .catchall {:try_start_22 .. :try_end_ac} :catchall_11e

    const-string p2, "UTF-8"

    if-eqz p0, :cond_d5

    .line 102
    const/4 p0, 0x1

    :try_start_b1
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 103
    const-string p0, "Content-Type"

    const-string p3, "application/json"

    invoke-virtual {p1, p0, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    if-nez p4, :cond_bf

    const-string p4, "{}"

    :cond_bf
    invoke-virtual {p4, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 105
    array-length p3, p0

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 106
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/io/OutputStream;->write([B)V

    .line 107
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 109
    :cond_d5
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 110
    new-instance p3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    invoke-direct {p3}, Lcom/codearts/xhx/WorkBuddyProvider$Resp;-><init>()V

    .line 111
    iput p0, p3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    .line 112
    const/16 p4, 0x190

    if-lt p0, p4, :cond_e9

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    goto :goto_ed

    :cond_e9
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_ed
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_ed} :catch_121
    .catchall {:try_start_b1 .. :try_end_ed} :catchall_11e

    .line 113
    :goto_ed
    if-nez p0, :cond_f5

    .line 124
    if-eqz p1, :cond_f4

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 113
    :cond_f4
    return-object p3

    .line 114
    :cond_f5
    :try_start_f5
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 115
    const/16 p5, 0x1000

    new-array p5, p5, [B

    .line 117
    :goto_fe
    invoke-virtual {p0, p5}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_109

    const/4 v2, 0x0

    invoke-virtual {p4, p5, v2, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_fe

    .line 118
    :cond_109
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 119
    new-instance p0, Ljava/lang/String;

    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p4

    invoke-direct {p0, p4, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p0, p3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;
    :try_end_117
    .catch Ljava/lang/Exception; {:try_start_f5 .. :try_end_117} :catch_121
    .catchall {:try_start_f5 .. :try_end_117} :catchall_11e

    .line 120
    nop

    .line 124
    if-eqz p1, :cond_11d

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 120
    :cond_11d
    return-object p3

    .line 124
    :catchall_11e
    move-exception p0

    move-object v1, p1

    goto :goto_124

    .line 121
    :catch_121
    move-exception p0

    goto :goto_12c

    .line 124
    :catchall_123
    move-exception p0

    :goto_124
    if-eqz v1, :cond_129

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 125
    :cond_129
    throw p0

    .line 121
    :catch_12a
    move-exception p0

    move-object p1, v1

    .line 122
    :goto_12c
    nop

    .line 124
    if-eqz p1, :cond_132

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 122
    :cond_132
    return-object v1
.end method

.method private static callDomain(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;
    .registers 9

    .line 246
    nop

    .line 247
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 249
    const/4 v0, 0x0

    :try_start_5
    new-instance v1, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_21} :catch_fe
    .catchall {:try_start_5 .. :try_end_21} :catchall_f7

    .line 250
    :try_start_21
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 251
    const/16 v1, 0x3a98

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 252
    const/16 v1, 0x4e20

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 253
    const-string v1, "Accept"

    const-string v2, "application/json, text/plain, */*"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string v1, "Origin"

    invoke-virtual {p1, v1, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-string v1, "Referer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    const-string p0, "X-Domain"

    const-string v1, "workbuddy.cn"

    invoke-virtual {p1, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    if-eqz p2, :cond_80

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_80

    .line 259
    const-string p0, "Authorization"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bearer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    :cond_80
    const-string p0, "POST"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_86} :catch_f5
    .catchall {:try_start_21 .. :try_end_86} :catchall_f2

    const-string p2, "UTF-8"

    if-eqz p0, :cond_af

    .line 262
    const/4 p0, 0x1

    :try_start_8b
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 263
    const-string p0, "Content-Type"

    const-string p3, "application/json"

    invoke-virtual {p1, p0, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    if-nez p4, :cond_99

    const-string p4, "{}"

    :cond_99
    invoke-virtual {p4, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 265
    array-length p3, p0

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 266
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/io/OutputStream;->write([B)V

    .line 267
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 269
    :cond_af
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 270
    new-instance p3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    invoke-direct {p3}, Lcom/codearts/xhx/WorkBuddyProvider$Resp;-><init>()V

    .line 271
    iput p0, p3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    .line 272
    const/16 p4, 0x190

    if-lt p0, p4, :cond_c3

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    goto :goto_c7

    :cond_c3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 273
    :goto_c7
    if-eqz p0, :cond_eb

    .line 274
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 275
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 277
    :goto_d2
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_dd

    const/4 v3, 0x0

    invoke-virtual {p4, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d2

    .line 278
    :cond_dd
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 279
    new-instance p0, Ljava/lang/String;

    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p4

    invoke-direct {p0, p4, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p0, p3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;
    :try_end_eb
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_eb} :catch_f5
    .catchall {:try_start_8b .. :try_end_eb} :catchall_f2

    .line 281
    :cond_eb
    nop

    .line 285
    if-eqz p1, :cond_f1

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 281
    :cond_f1
    return-object p3

    .line 285
    :catchall_f2
    move-exception p0

    move-object v0, p1

    goto :goto_f8

    .line 282
    :catch_f5
    move-exception p0

    goto :goto_100

    .line 285
    :catchall_f7
    move-exception p0

    :goto_f8
    if-eqz v0, :cond_fd

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 286
    :cond_fd
    throw p0

    .line 282
    :catch_fe
    move-exception p0

    move-object p1, v0

    .line 283
    :goto_100
    nop

    .line 285
    if-eqz p1, :cond_106

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 283
    :cond_106
    return-object v0
.end method

.method private static callGrowthWeb(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;
    .registers 9

    .line 607
    const-string v0, "UTF-8"

    const-string v1, "https://www.workbuddy.cn"

    .line 608
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 610
    const/4 v2, 0x0

    :try_start_8
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_24} :catch_fd
    .catchall {:try_start_8 .. :try_end_24} :catchall_f6

    .line 611
    :try_start_24
    const-string v3, "POST"

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 612
    const/16 v3, 0x3a98

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 613
    const/16 v3, 0x4e20

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 614
    const-string v3, "Accept"

    const-string v4, "application/json, text/plain, */*"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 615
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    const-string v3, "x-client-platform"

    const-string v4, "web"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    const-string v3, "Origin"

    invoke-virtual {p0, v3, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    const-string v1, "Referer"

    const-string v3, "https://www.workbuddy.cn/profile/growth-center"

    invoke-virtual {p0, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    if-eqz p1, :cond_69

    const-string v1, "ck:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 620
    const-string v1, "Cookie"

    const/4 v3, 0x3

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_89

    .line 621
    :cond_69
    if-eqz p1, :cond_89

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_89

    .line 622
    const-string v1, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 624
    :cond_89
    :goto_89
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 625
    const-string p1, "Content-Type"

    const-string v1, "application/json"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    const-string p1, "{}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 627
    array-length v1, p1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 628
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 629
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 630
    new-instance p1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    invoke-direct {p1}, Lcom/codearts/xhx/WorkBuddyProvider$Resp;-><init>()V

    .line 631
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    iput v1, p1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    .line 632
    iget v1, p1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v3, 0x190

    if-lt v1, v3, :cond_c2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_c6

    :cond_c2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 633
    :goto_c6
    if-eqz v1, :cond_ea

    .line 634
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 635
    const/16 v4, 0x1000

    new-array v4, v4, [B

    .line 637
    :goto_d1
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_dc

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d1

    .line 638
    :cond_dc
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 639
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-direct {v1, v3, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v1, p1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_ea} :catch_f4
    .catchall {:try_start_24 .. :try_end_ea} :catchall_f1

    .line 641
    :cond_ea
    nop

    .line 645
    if-eqz p0, :cond_f0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 641
    :cond_f0
    return-object p1

    .line 645
    :catchall_f1
    move-exception p1

    move-object v2, p0

    goto :goto_f7

    .line 642
    :catch_f4
    move-exception p1

    goto :goto_ff

    .line 645
    :catchall_f6
    move-exception p1

    :goto_f7
    if-eqz v2, :cond_fc

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 646
    :cond_fc
    throw p1

    .line 642
    :catch_fd
    move-exception p0

    move-object p0, v2

    .line 643
    :goto_ff
    nop

    .line 645
    if-eqz p0, :cond_105

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 643
    :cond_105
    return-object v2
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 568
    sget-object v0, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v2, "/v2/billing/meter/daily-checkin"

    const-string v3, "POST"

    const-string v4, "{}"

    invoke-static {v0, v2, p0, v3, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v0

    .line 569
    const/16 v2, 0x194

    if-eqz v0, :cond_17

    iget v5, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-ne v5, v2, :cond_2b

    .line 570
    :cond_17
    sget-object v5, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    aget-object v1, v5, v1

    const-string v5, "/billing/meter/daily-checkin"

    invoke-static {v1, v5, p0, v3, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 571
    if-eqz p0, :cond_28

    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-eq v1, v2, :cond_28

    goto :goto_2a

    .line 572
    :cond_28
    if-nez v0, :cond_2b

    .line 574
    :goto_2a
    move-object v0, p0

    :cond_2b
    const-string p0, "fail"

    if-nez v0, :cond_36

    const-string v0, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 575
    :cond_36
    iget-object v1, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_3e

    move-object v1, v2

    goto :goto_40

    :cond_3e
    iget-object v1, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    .line 576
    :goto_40
    iget v3, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v4, 0x191

    if-eq v3, v4, :cond_130

    iget v3, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v4, 0x193

    if-ne v3, v4, :cond_4e

    goto/16 :goto_130

    .line 577
    :cond_4e
    nop

    .line 579
    const/4 v3, -0x1

    :try_start_50
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "code"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_5b} :catch_5c

    .line 581
    goto :goto_5d

    .line 580
    :catch_5c
    move-exception v4

    .line 582
    :goto_5d
    if-nez v3, :cond_93

    .line 583
    const-string p0, "rewardCredit"

    const-string v0, "reward_credit"

    const-string v2, "credit"

    filled-new-array {v2, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickNumber(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    .line 584
    if-eqz p0, :cond_8a

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_76

    goto :goto_8a

    :cond_76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u6210\u529f\uff0c+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_8c

    :cond_8a
    :goto_8a
    const-string p0, "\u7b7e\u5230\u6210\u529f"

    :goto_8c
    const-string v0, "success"

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 586
    :cond_93
    const/16 v4, 0x3e9

    const-string v5, "already"

    if-eq v3, v4, :cond_129

    const/16 v4, 0x2711

    if-eq v3, v4, :cond_129

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_129

    const-string v4, "repeat"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_129

    const-string v4, "\u5df2\u7b7e\u5230"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b4

    goto :goto_129

    .line 589
    :cond_b4
    const/16 v4, 0x3ea

    if-ne v3, v4, :cond_bf

    const-string v0, "\u8d26\u53f7\u6682\u4e0d\u6ee1\u8db3\u7b7e\u5230\u6761\u4ef6"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 590
    :cond_bf
    const/16 v4, 0x3eb

    if-ne v3, v4, :cond_ca

    const-string v0, "\u7b7e\u5230\u6d3b\u52a8\u5df2\u7ed3\u675f"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 591
    :cond_ca
    const-string v4, "outside_checkin_window"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_d9

    const-string v0, "\u4e0d\u5728\u7b7e\u5230\u65f6\u6bb5\u5185"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 592
    :cond_d9
    const-string v4, "before_checkin_time"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e8

    const-string v0, "\u7b7e\u5230\u5c1a\u672a\u5f00\u59cb"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 593
    :cond_e8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u7b7e\u5230\u63a5\u53e3\u8fd4\u56de "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v0, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 594
    if-ltz v3, :cond_10e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " code="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_10e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/codearts/xhx/WorkBuddyProvider;->brief(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    .line 593
    return-object p0

    .line 587
    :cond_129
    :goto_129
    const-string p0, "\u4eca\u65e5\u5df2\u7b7e\u5230"

    filled-new-array {v5, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 576
    :cond_130
    :goto_130
    const-string p0, "invalid"

    const-string v0, "\u767b\u5f55\u6001\u5df2\u5931\u6548\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 9

    .line 541
    const-string v0, "active"

    sget-object v1, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v3, "/billing/meter/checkin-activity-status"

    const-string v4, "POST"

    const-string v5, "{}"

    invoke-static {v1, v3, p0, v4, v5}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v1

    .line 542
    const/16 v3, 0xc8

    if-eqz v1, :cond_19

    iget v6, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-eq v6, v3, :cond_2a

    .line 543
    :cond_19
    sget-object v6, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    aget-object v6, v6, v2

    const-string v7, "/v2/billing/meter/checkin-activity-status"

    invoke-static {v6, v7, p0, v4, v5}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 544
    if-eqz p0, :cond_2a

    iget v4, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-ne v4, v3, :cond_2a

    move-object v1, p0

    .line 546
    :cond_2a
    const/4 p0, 0x0

    if-eqz v1, :cond_8b

    iget v4, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    if-ne v4, v3, :cond_8b

    iget-object v3, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez v3, :cond_36

    goto :goto_8b

    .line 548
    :cond_36
    :try_start_36
    new-instance v3, Lorg/json/JSONObject;

    iget-object v1, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 549
    const-string v1, "code"

    const/4 v4, -0x1

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_47

    return-object p0

    .line 550
    :cond_47
    const-string v1, "data"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 551
    if-nez v1, :cond_50

    return-object p0

    .line 552
    :cond_50
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 553
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 554
    const-string v0, "todayCheckedIn"

    const-string v4, "today_checked_in"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 555
    const-string v0, "streakDays"

    const-string v4, "streak_days"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 556
    const-string v0, "todayCredit"

    const-string v4, "today_credit"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 557
    const-string v0, "dailyCredit"

    const-string v4, "daily_credit"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_88} :catch_89

    .line 558
    return-object v3

    .line 559
    :catch_89
    move-exception v0

    .line 560
    return-object p0

    .line 546
    :cond_8b
    :goto_8b
    return-object p0
.end method

.method public static diagnose(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 292
    sget-object v1, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v3, "POST"

    const-string v4, "{}"

    const-string v5, "/billing/meter/get-user-resource-summary"

    invoke-static {v1, v5, p0, v3, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v1

    .line 293
    const-string v3, "summary="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v1, :cond_1f

    const-string v4, "ERR"

    goto :goto_25

    :cond_1f
    iget v4, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_25
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 294
    if-eqz v1, :cond_41

    iget v3, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_41

    const-string v3, " body="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v1, v1, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    const/16 v4, 0x2bc

    invoke-static {v1, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->brief(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    :cond_41
    sget-object v1, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    aget-object v1, v1, v2

    const-string v2, "GET"

    const/4 v3, 0x0

    const-string v4, "/billing/meter/checkin-activity-status"

    invoke-static {v1, v4, p0, v2, v3}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 296
    const-string v1, " | checkinStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->stOf(Lcom/codearts/xhx/WorkBuddyProvider$Resp;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 469
    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->packages(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private static fmtMs(J)Ljava/lang/String;
    .registers 5

    .line 463
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    .line 464
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    .line 463
    return-object p0
.end method

.method public static growthClaimAll(Ljava/lang/String;)[Ljava/lang/String;
    .registers 16

    .line 677
    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->growthTasks(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 678
    if-nez v0, :cond_f

    const-string p0, "fail"

    const-string v0, "\u8bfb\u53d6\u6210\u957f\u503c\u4efb\u52a1\u5931\u8d25\uff08\u53ef\u80fd\u662f\u767b\u5f55\u6001\u5931\u6548\uff09"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 679
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 680
    nop

    .line 681
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_18
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    const-string v6, "task_code"

    const-string v7, ""

    if-ge v3, v5, :cond_51

    .line 682
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 683
    if-nez v5, :cond_29

    goto :goto_2d

    :cond_29
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 684
    :goto_2d
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_34

    goto :goto_4e

    .line 685
    :cond_34
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3f

    const/16 v5, 0x2c

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 686
    :cond_3f
    const/16 v5, 0x22

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 687
    add-int/lit8 v4, v4, 0x1

    .line 681
    :goto_4e
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 689
    :cond_51
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_79

    .line 690
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"task_codes\":["

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "https://copilot.tencent.com"

    const-string v5, "/v2/activity/growth/tasks/accept"

    const-string v8, "POST"

    invoke-static {v3, v5, p0, v8, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    .line 693
    :cond_79
    nop

    .line 694
    move v1, v2

    move v3, v1

    move v5, v3

    move v8, v5

    move v9, v8

    :goto_7f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v1, v10, :cond_12c

    .line 695
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 696
    if-nez v10, :cond_8d

    goto/16 :goto_128

    .line 697
    :cond_8d
    invoke-virtual {v10, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 698
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_99

    goto/16 :goto_128

    .line 699
    :cond_99
    const-string v12, "progress"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 700
    if-nez v12, :cond_a3

    move v13, v2

    goto :goto_a9

    :cond_a3
    const-string v13, "current"

    invoke-virtual {v12, v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 701
    :goto_a9
    if-nez v12, :cond_ad

    move v12, v2

    goto :goto_b3

    :cond_ad
    const-string v14, "target"

    invoke-virtual {v12, v14, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 702
    :goto_b3
    const-string v14, "accept_status"

    invoke-virtual {v10, v14, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 703
    if-lez v12, :cond_bf

    if-lt v13, v12, :cond_bf

    const/4 v12, 0x1

    goto :goto_c0

    :cond_bf
    move v12, v2

    .line 704
    :goto_c0
    const-string v13, "claimed"

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c9

    goto :goto_128

    .line 705
    :cond_c9
    if-nez v12, :cond_d6

    const-string v12, "completed"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d6

    .line 706
    add-int/lit8 v8, v8, 0x1

    .line 707
    goto :goto_128

    .line 709
    :cond_d6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "/activity/growth/tasks/"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/claim"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->callGrowthWeb(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v10

    .line 710
    if-eqz v10, :cond_128

    iget v11, v10, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v12, 0xc8

    if-ne v11, v12, :cond_128

    iget-object v11, v10, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez v11, :cond_100

    goto :goto_128

    .line 712
    :cond_100
    :try_start_100
    new-instance v11, Lorg/json/JSONObject;

    iget-object v10, v10, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v11, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v10, "data"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 713
    if-eqz v10, :cond_11f

    .line 714
    add-int/lit8 v3, v3, 0x1

    .line 715
    const-string v11, "credit"

    invoke-virtual {v10, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    add-int/2addr v5, v11

    .line 716
    const-string v11, "energy"

    invoke-virtual {v10, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_100 .. :try_end_11e} :catch_120

    add-int/2addr v9, v10

    .line 719
    :cond_11f
    goto :goto_121

    .line 718
    :catch_120
    move-exception v10

    .line 721
    :goto_121
    const-wide/16 v10, 0xfa

    :try_start_123
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_126
    .catch Ljava/lang/InterruptedException; {:try_start_123 .. :try_end_126} :catch_127

    .line 723
    goto :goto_128

    .line 722
    :catch_127
    move-exception v10

    .line 694
    :cond_128
    :goto_128
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_7f

    .line 725
    :cond_12c
    if-nez v3, :cond_161

    .line 726
    const-string p0, "already"

    if-lez v8, :cond_15a

    .line 727
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4eca\u65e5\u65e0\u5f85\u9886\u6210\u957f\u503c\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u4efb\u52a1\u9700\u5728\u5ba2\u6237\u7aef\u5b8c\u6210\u5bf9\u5e94\u52a8\u4f5c\u540e\u624d\u4f1a\u8bb0\u529f\uff08\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 730
    :cond_15a
    const-string v0, "\u6210\u957f\u503c\u4efb\u52a1\u90fd\u5df2\u9886\u53d6"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 732
    :cond_161
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u9886\u53d6 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u4e2a\u4efb\u52a1"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 733
    if-lez v5, :cond_192

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " +"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6210\u957f\u503c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_193

    :cond_192
    move-object v0, v7

    :goto_193
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 734
    if-lez v9, :cond_1b2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u00b7 +"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u80fd\u91cf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_1b2
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 735
    const-string v0, "success"

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static growthProfile(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 651
    const-string v0, "https://copilot.tencent.com"

    const-string v1, "/v2/activity/growth/profile"

    const-string v2, "GET"

    const/4 v3, 0x0

    invoke-static {v0, v1, p0, v2, v3}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 652
    if-eqz p0, :cond_2c

    iget v0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2c

    iget-object v0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_18

    goto :goto_2c

    .line 654
    :cond_18
    :try_start_18
    new-instance v0, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 655
    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_25} :catch_2a

    .line 656
    if-nez p0, :cond_28

    goto :goto_29

    :cond_28
    move-object v0, p0

    :goto_29
    return-object v0

    .line 657
    :catch_2a
    move-exception p0

    .line 658
    return-object v3

    .line 652
    :cond_2c
    :goto_2c
    return-object v3
.end method

.method public static growthTasks(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 5

    .line 664
    const-string v0, "https://copilot.tencent.com"

    const-string v1, "/v2/activity/growth/tasks"

    const-string v2, "GET"

    const/4 v3, 0x0

    invoke-static {v0, v1, p0, v2, v3}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 665
    if-eqz p0, :cond_32

    iget v0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_32

    iget-object v0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_18

    goto :goto_32

    .line 667
    :cond_18
    :try_start_18
    new-instance v0, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 668
    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 669
    if-nez p0, :cond_28

    :goto_27
    goto :goto_2f

    :cond_28
    const-string v0, "tasks"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_2e} :catch_30

    goto :goto_27

    :goto_2f
    return-object v3

    .line 670
    :catch_30
    move-exception p0

    .line 671
    return-object v3

    .line 665
    :cond_32
    :goto_32
    return-object v3
.end method

.method public static nickname(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 341
    const-string v0, "POST"

    const-string v1, "{}"

    const-string v2, "/billing/meter/get-user-resource-summary"

    invoke-static {v2, p0, v0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 342
    const-string v0, ""

    if-eqz p0, :cond_18

    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_15

    goto :goto_18

    :cond_15
    iget-object p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    goto :goto_19

    :cond_18
    :goto_18
    move-object p0, v0

    .line 343
    :goto_19
    const-string v1, "userName"

    const-string v2, "email"

    const-string v3, "nickname"

    const-string v4, "accountName"

    const-string v5, "name"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->pickString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 344
    if-nez p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, p0

    :goto_2f
    return-object v0
.end method

.method private static nz(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 314
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    return-object p0
.end method

.method public static oauthAccount(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    .line 218
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 219
    sget-object v1, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/v2/plugin/login/account?state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "GET"

    invoke-static {v1, p0, p1, v2, v0}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 220
    if-eqz p0, :cond_40

    iget p1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne p1, v1, :cond_40

    iget-object p1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez p1, :cond_32

    goto :goto_40

    .line 221
    :cond_32
    new-instance p1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 222
    const-string p0, "data"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3f} :catch_41

    return-object p0

    .line 220
    :cond_40
    :goto_40
    return-object v0

    .line 223
    :catch_41
    move-exception p0

    .line 224
    return-object v0
.end method

.method public static oauthPoll(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 14

    .line 172
    const-string v0, "refreshToken"

    const-string v1, "domain"

    const-string v2, "nickname"

    const-string v3, "uid"

    const-string v4, "token"

    const-string v5, "email"

    const-string v6, "status"

    const-string v7, "msg"

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 174
    :try_start_15
    const-string v9, "error"

    invoke-virtual {v8, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    if-eqz p0, :cond_117

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_24

    goto/16 :goto_117

    .line 179
    :cond_24
    const-string v9, "UTF-8"

    invoke-static {p0, v9}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 180
    sget-object v9, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "/v2/plugin/auth/token?state="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v10, "GET"

    const/4 v11, 0x0

    invoke-static {v9, p0, v11, v10, v11}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 181
    if-eqz p0, :cond_111

    iget-object v9, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-eqz v9, :cond_111

    iget-object v9, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_59

    goto/16 :goto_111

    .line 185
    :cond_59
    new-instance v9, Lorg/json/JSONObject;

    iget-object v10, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v9, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 186
    const-string v10, "code"

    const/4 v11, -0x1

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_67} :catch_11d

    .line 187
    const/16 v11, 0x2bd1

    const-string v12, "pending"

    if-ne v10, v11, :cond_71

    .line 188
    :try_start_6d
    invoke-virtual {v8, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    return-object v8

    .line 191
    :cond_71
    const-string v11, "data"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 192
    if-nez v10, :cond_f4

    if-eqz v11, :cond_f4

    .line 193
    const-string p0, "accessToken"

    const-string v9, "access_token"

    filled-new-array {p0, v9, v4}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 194
    if-eqz p0, :cond_f0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_90

    goto :goto_f0

    .line 198
    :cond_90
    const-string v9, "ok"

    invoke-virtual {v8, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 199
    invoke-virtual {v8, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 200
    const-string p0, "userId"

    const-string v4, "uin"

    const-string v6, "accountId"

    filled-new-array {v3, p0, v4, v6}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    const-string p0, "userName"

    const-string v3, "name"

    filled-new-array {v2, p0, v3, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 202
    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 203
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 204
    const-string p0, "refresh_token"

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Lcom/codearts/xhx/WorkBuddyProvider;->pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 205
    return-object v8

    .line 195
    :cond_f0
    :goto_f0
    invoke-virtual {v8, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    return-object v8

    .line 207
    :cond_f4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v9, v7, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v7, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 208
    return-object v8

    .line 182
    :cond_111
    :goto_111
    const-string p0, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25"

    invoke-virtual {v8, v7, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    return-object v8

    .line 176
    :cond_117
    :goto_117
    const-string p0, "state \u4e3a\u7a7a"

    invoke-virtual {v8, v7, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_11c} :catch_11d

    .line 177
    return-object v8

    .line 209
    :catch_11d
    move-exception p0

    .line 210
    :try_start_11e
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v8, v7, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_125
    .catch Ljava/lang/Exception; {:try_start_11e .. :try_end_125} :catch_126

    goto :goto_127

    :catch_126
    move-exception p0

    .line 211
    :goto_127
    return-object v8
.end method

.method public static oauthStart()Lorg/json/JSONObject;
    .registers 11

    .line 153
    const-string v0, "authUrl"

    const-string v1, ""

    const-string v2, "state"

    sget-object v3, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v5, v3, v4

    const-string v9, "{}"

    const/4 v10, 0x1

    const-string v6, "/v2/plugin/auth/state?platform=workbuddy"

    const/4 v7, 0x0

    const-string v8, "POST"

    invoke-static/range {v5 .. v10}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v3

    .line 154
    const/4 v4, 0x0

    if-eqz v3, :cond_61

    iget v5, v3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v6, 0xc8

    if-ne v5, v6, :cond_61

    iget-object v5, v3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-eqz v5, :cond_61

    iget-object v5, v3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2d

    goto :goto_61

    .line 156
    :cond_2d
    :try_start_2d
    new-instance v5, Lorg/json/JSONObject;

    iget-object v3, v3, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v5, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "data"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 157
    if-nez v3, :cond_3d

    return-object v4

    .line 158
    :cond_3d
    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 159
    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 160
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5e

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_52

    goto :goto_5e

    .line 161
    :cond_52
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 162
    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_5d} :catch_5f

    .line 164
    return-object v3

    .line 160
    :cond_5e
    :goto_5e
    return-object v4

    .line 165
    :catch_5f
    move-exception v0

    .line 166
    return-object v4

    .line 154
    :cond_61
    :goto_61
    return-object v4
.end method

.method public static packages(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 23

    .line 395
    const-string v1, ""

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 396
    const-string v0, "/billing/meter/get-user-resource-paid-packages"

    const-string v3, "/billing/meter/get-user-resource-free-packages"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v3

    .line 397
    const-string v0, "\u4ed8\u8d39\u79ef\u5206\u5305"

    const-string v4, "\u514d\u8d39\u989d\u5ea6"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v4

    .line 398
    const/4 v5, 0x0

    move v6, v5

    :goto_19
    const/4 v0, 0x2

    if-ge v6, v0, :cond_1d0

    .line 399
    sget-object v0, Lcom/codearts/xhx/WorkBuddyProvider;->HOSTS:[Ljava/lang/String;

    aget-object v0, v0, v5

    aget-object v7, v3, v6

    const-string v8, "POST"

    sget-object v9, Lcom/codearts/xhx/WorkBuddyProvider;->PAGE_BODY:Ljava/lang/String;

    move-object/from16 v10, p0

    invoke-static {v0, v7, v10, v8, v9}, Lcom/codearts/xhx/WorkBuddyProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v0

    .line 400
    if-eqz v0, :cond_1c2

    iget v7, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v8, 0xc8

    if-ne v7, v8, :cond_1c2

    iget-object v7, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    if-nez v7, :cond_3f

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move v15, v6

    goto/16 :goto_1c7

    .line 402
    :cond_3f
    :try_start_3f
    new-instance v7, Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "data"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 403
    if-nez v0, :cond_50

    const/4 v0, 0x0

    goto :goto_56

    :cond_50
    const-string v7, "Accounts"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 404
    :goto_56
    if-nez v0, :cond_5f

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move v15, v6

    goto/16 :goto_1c7

    .line 405
    :cond_5f
    move v7, v5

    :goto_60
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_1b5

    .line 406
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 407
    if-nez v8, :cond_75

    move-object/from16 v19, v0

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move v15, v6

    goto/16 :goto_1a3

    .line 408
    :cond_75
    const-string v9, "CycleCapacityRemainPrecise"

    const-wide/high16 v11, -0x4010000000000000L    # -1.0

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_7d} :catch_1bb

    .line 409
    move v15, v6

    const-wide/16 v5, 0x0

    cmpg-double v16, v13, v5

    if-gez v16, :cond_8a

    :try_start_84
    const-string v13, "CycleCapacityRemain"

    invoke-virtual {v8, v13, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 410
    :cond_8a
    const-string v9, "CycleCapacityUsedPrecise"

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v17

    .line 411
    cmpg-double v9, v17, v5

    if-gez v9, :cond_9a

    const-string v9, "CycleCapacityUsed"

    invoke-virtual {v8, v9, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v17

    .line 412
    :cond_9a
    const-string v9, "CycleCapacitySizePrecise"

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    .line 413
    cmpg-double v9, v11, v5

    if-gez v9, :cond_aa

    const-string v9, "CycleCapacitySize"

    invoke-virtual {v8, v9, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    .line 415
    :cond_aa
    const-string v9, "ExpiredTime"

    invoke-virtual {v8, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 416
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_bc

    const-string v9, "CycleEndTime"

    invoke-virtual {v8, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 417
    :cond_bc
    cmpg-double v5, v13, v5

    if-lez v5, :cond_19d

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_ce

    move-object/from16 v19, v0

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    goto/16 :goto_1a3

    .line 418
    :cond_ce
    nop

    .line 419
    const-string v5, "AccountAttributes"

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 420
    if-eqz v5, :cond_114

    .line 421
    const/4 v6, 0x0

    :goto_d8
    move-object/from16 v19, v0

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v6, v0, :cond_10f

    .line 422
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_e4} :catch_1af

    .line 423
    if-eqz v0, :cond_102

    move-object/from16 v20, v3

    :try_start_e8
    const-string v3, "grantSource"
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_e8 .. :try_end_ea} :catch_ff

    move-object/from16 v21, v4

    :try_start_ec
    const-string v4, "Key"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_106

    .line 424
    const-string v3, "Value"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 425
    goto :goto_11b

    .line 445
    :catch_ff
    move-exception v0

    goto/16 :goto_1b2

    .line 423
    :cond_102
    move-object/from16 v20, v3

    move-object/from16 v21, v4

    .line 421
    :cond_106
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, v19

    move-object/from16 v3, v20

    move-object/from16 v4, v21

    goto :goto_d8

    :cond_10f
    move-object/from16 v20, v3

    move-object/from16 v21, v4

    goto :goto_11a

    .line 420
    :cond_114
    move-object/from16 v19, v0

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    .line 429
    :goto_11a
    move-object v0, v1

    :goto_11b
    const-string v3, "daily_checkin"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 430
    const-string v3, "PackageName"

    invoke-virtual {v8, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 431
    if-eqz v0, :cond_12c

    const-string v4, "\u5e73\u53f0\u5956\u52b1\u79ef\u5206\uff08\u6bcf\u65e5\u7b7e\u5230\uff09"

    goto :goto_136

    :cond_12c
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_135

    aget-object v4, v21, v15

    goto :goto_136

    :cond_135
    move-object v4, v3

    .line 432
    :goto_136
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 433
    const-string v6, "name"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 434
    const-string v4, "raw"

    invoke-virtual {v5, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 435
    const-string v3, "points"

    invoke-static {v13, v14}, Lcom/codearts/xhx/WorkBuddyProvider;->round2(D)D

    move-result-wide v13

    invoke-virtual {v5, v3, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 436
    const-string v3, "used"

    invoke-static/range {v17 .. v18}, Lcom/codearts/xhx/WorkBuddyProvider;->round2(D)D

    move-result-wide v13

    invoke-virtual {v5, v3, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 437
    const-string v3, "total"

    invoke-static {v11, v12}, Lcom/codearts/xhx/WorkBuddyProvider;->round2(D)D

    move-result-wide v11

    invoke-virtual {v5, v3, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 438
    const-string v3, "expire"

    invoke-virtual {v5, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 439
    const-string v3, "CreateTime"

    const-wide/16 v11, 0x0

    invoke-virtual {v8, v3, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 440
    const-string v6, "grant"

    cmp-long v8, v3, v11

    if-lez v8, :cond_178

    invoke-static {v3, v4}, Lcom/codearts/xhx/WorkBuddyProvider;->fmtMs(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_179

    :cond_178
    move-object v3, v1

    :goto_179
    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 441
    const-string v3, "source"

    if-eqz v0, :cond_183

    const-string v0, "\u7b7e\u5230\u5956\u52b1"

    goto :goto_18a

    :cond_183
    if-nez v15, :cond_188

    const-string v0, "\u4ed8\u8d39"

    goto :goto_18a

    :cond_188
    const-string v0, "\u514d\u8d39"

    :goto_18a
    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 442
    const-string v0, "paid"

    if-nez v15, :cond_193

    const/4 v3, 0x1

    goto :goto_194

    :cond_193
    const/4 v3, 0x0

    :goto_194
    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 443
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_19a
    .catch Ljava/lang/Exception; {:try_start_ec .. :try_end_19a} :catch_19b

    goto :goto_1a3

    .line 445
    :catch_19b
    move-exception v0

    goto :goto_1c7

    .line 417
    :cond_19d
    move-object/from16 v19, v0

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    .line 405
    :goto_1a3
    add-int/lit8 v7, v7, 0x1

    move v6, v15

    move-object/from16 v0, v19

    move-object/from16 v3, v20

    move-object/from16 v4, v21

    const/4 v5, 0x0

    goto/16 :goto_60

    .line 445
    :catch_1af
    move-exception v0

    move-object/from16 v20, v3

    :goto_1b2
    move-object/from16 v21, v4

    goto :goto_1c7

    .line 446
    :cond_1b5
    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move v15, v6

    goto :goto_1c7

    .line 445
    :catch_1bb
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move v15, v6

    goto :goto_1c7

    .line 400
    :cond_1c2
    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move v15, v6

    .line 398
    :goto_1c7
    add-int/lit8 v6, v15, 0x1

    move-object/from16 v3, v20

    move-object/from16 v4, v21

    const/4 v5, 0x0

    goto/16 :goto_19

    .line 448
    :cond_1d0
    new-instance v0, Lcom/codearts/xhx/WorkBuddyProvider$1;

    invoke-direct {v0}, Lcom/codearts/xhx/WorkBuddyProvider$1;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 453
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 454
    const/4 v5, 0x0

    :goto_1de
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v5, v1, :cond_1ee

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1de

    .line 455
    :cond_1ee
    return-object v0
.end method

.method private static varargs pickJson(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 306
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 307
    :cond_4
    array-length v1, p1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_1c

    aget-object v3, p1, v2

    .line 308
    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 309
    if-eqz v3, :cond_19

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19

    return-object v3

    .line 307
    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 311
    :cond_1c
    return-object v0
.end method

.method private static pickNumber(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Integer;
    .registers 8

    .line 741
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 742
    :cond_4
    array-length v1, p1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_48

    aget-object v3, p1, v2

    .line 743
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\"\\s*:\\s*(-?\\d+)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 744
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 745
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_45

    .line 747
    const/4 v4, 0x1

    :try_start_37
    invoke-virtual {v3, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_43} :catch_44

    return-object p0

    .line 748
    :catch_44
    move-exception v3

    .line 742
    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 752
    :cond_48
    return-object v0
.end method

.method private static pickString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 756
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 757
    :cond_4
    array-length v1, p1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_3f

    aget-object v3, p1, v2

    .line 758
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\"\\s*:\\s*\"([^\"]{1,64})\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 759
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 760
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_3c

    const/4 p0, 0x1

    invoke-virtual {v3, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 757
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 762
    :cond_3f
    return-object v0
.end method

.method private static round2(D)D
    .registers 4

    .line 459
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-double p0, p0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method private static stOf(Lcom/codearts/xhx/WorkBuddyProvider$Resp;)Ljava/lang/String;
    .registers 4

    .line 301
    if-nez p0, :cond_5

    const-string p0, "ERR"

    return-object p0

    .line 302
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_19

    const-string p0, ""

    goto :goto_38

    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/codearts/xhx/WorkBuddyProvider;->brief(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "]"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_38
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 325
    const-string v0, "POST"

    const-string v1, "{}"

    const-string v2, "/billing/meter/get-user-resource-summary"

    invoke-static {v2, p0, v0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 326
    const-string v0, "error"

    if-nez p0, :cond_f

    return-object v0

    .line 327
    :cond_f
    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_18

    const-string p0, "ok"

    return-object p0

    .line 328
    :cond_18
    iget v1, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v2, 0x191

    if-eq v1, v2, :cond_26

    iget p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v1, 0x193

    if-ne p0, v1, :cond_25

    goto :goto_26

    .line 329
    :cond_25
    return-object v0

    .line 328
    :cond_26
    :goto_26
    const-string p0, "invalid"

    return-object p0
.end method

.method public static uid(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 333
    const-string v0, "POST"

    const-string v1, "{}"

    const-string v2, "/billing/meter/get-user-resource-summary"

    invoke-static {v2, p0, v0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object v0

    .line 334
    if-eqz v0, :cond_16

    iget v1, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_13

    goto :goto_16

    :cond_13
    iget-object v0, v0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->body:Ljava/lang/String;

    goto :goto_18

    :cond_16
    :goto_16
    const-string v0, ""

    .line 335
    :goto_18
    const-string v1, "accountId"

    const-string v2, "uin"

    const-string v3, "uid"

    const-string v4, "userId"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->pickString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 336
    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4f

    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p0, :cond_3f

    const/4 p0, 0x0

    goto :goto_43

    :cond_3f
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    :goto_43
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 337
    :cond_4f
    return-object v0
.end method

.method public static valid(Ljava/lang/String;)Z
    .registers 4

    .line 319
    const-string v0, "POST"

    const-string v1, "{}"

    const-string v2, "/billing/meter/get-user-resource-summary"

    invoke-static {v2, p0, v0, v1}, Lcom/codearts/xhx/WorkBuddyProvider;->any(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/WorkBuddyProvider$Resp;

    move-result-object p0

    .line 320
    if-eqz p0, :cond_14

    iget p0, p0, Lcom/codearts/xhx/WorkBuddyProvider$Resp;->status:I

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static walk(Ljava/lang/Object;Lorg/json/JSONArray;Ljava/lang/String;)V
    .registers 13

    .line 498
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_be

    .line 499
    check-cast p0, Lorg/json/JSONObject;

    .line 500
    nop

    .line 501
    nop

    .line 502
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    .line 503
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "expire"

    const-wide/16 v6, 0x0

    if-eqz v4, :cond_80

    .line 504
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 505
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 506
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 507
    instance-of v9, v4, Ljava/lang/Number;

    if-eqz v9, :cond_60

    cmp-long v6, v1, v6

    if-gez v6, :cond_60

    const-string v6, "remain"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_59

    const-string v6, "balance"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_59

    .line 508
    const-string v6, "amount"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_59

    const-string v6, "credit"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_59

    const-string v6, "quantity"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_60

    .line 509
    :cond_59
    move-object v1, v4

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 511
    :cond_60
    if-nez v3, :cond_7f

    instance-of v6, v4, Ljava/lang/String;

    if-eqz v6, :cond_7f

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7c

    const-string v5, "endtime"

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7c

    .line 512
    const-string v5, "deductionend"

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7f

    .line 513
    :cond_7c
    check-cast v4, Ljava/lang/String;

    move-object v3, v4

    .line 515
    :cond_7f
    goto :goto_f

    .line 516
    :cond_80
    cmp-long v0, v1, v6

    if-lez v0, :cond_a6

    if-eqz v3, :cond_a6

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v4, 0x8

    if-lt v0, v4, :cond_a6

    .line 518
    :try_start_8e
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 519
    const-string v0, "points"

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 520
    invoke-virtual {p0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 521
    const-string v0, "name"

    invoke-virtual {p0, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_a3} :catch_a4

    .line 524
    goto :goto_a5

    .line 523
    :catch_a4
    move-exception p0

    .line 525
    :goto_a5
    return-void

    .line 527
    :cond_a6
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 528
    :goto_aa
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/codearts/xhx/WorkBuddyProvider;->walk(Ljava/lang/Object;Lorg/json/JSONArray;Ljava/lang/String;)V

    goto :goto_aa

    .line 529
    :cond_be
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_d5

    .line 530
    check-cast p0, Lorg/json/JSONArray;

    .line 531
    const/4 v0, 0x0

    :goto_c5
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_d6

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/codearts/xhx/WorkBuddyProvider;->walk(Ljava/lang/Object;Lorg/json/JSONArray;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_c5

    .line 529
    :cond_d5
    nop

    .line 533
    :cond_d6
    return-void
.end method
