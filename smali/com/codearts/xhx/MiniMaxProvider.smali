.class public final Lcom/codearts/xhx/MiniMaxProvider;
.super Ljava/lang/Object;
.source "MiniMaxProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/MiniMaxProvider$Resp;
    }
.end annotation


# static fields
.field public static final ACCOUNT_CN:Ljava/lang/String; = "https://account.minimax.cn"

.field public static final ACCOUNT_EN:Ljava/lang/String; = "https://account.minimax.io"

.field public static final AGENT_CN:Ljava/lang/String; = "https://agent.minimaxi.com"

.field public static final AGENT_EN:Ljava/lang/String; = "https://agent.minimax.io"

.field private static final AUDIENCE:Ljava/lang/String; = "agent-backend"

.field private static final CLIENT_ID:Ljava/lang/String; = "mcode-public"

.field private static final DEVICE_GRANT:Ljava/lang/String; = "urn:ietf:params:oauth:grant-type:device_code"

.field public static final ID:Ljava/lang/String; = "minimax"

.field private static final RENEWED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final SCOPE:Ljava/lang/String; = "agent.default"

.field private static final SIGN_SECRET:Ljava/lang/String; = "I*7Cf%WZ#S&%1RlZJ&C2"

.field public static final SOURCE:Ljava/lang/String; = "\u8bbe\u5907\u7801\u767b\u5f55"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

.field public static lastDiag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 54
    const-string v0, ""

    sput-object v0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 58
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/MiniMaxProvider;->RENEWED:Ljava/util/Map;

    .line 57
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    return-void
.end method

.method public static access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    .line 335
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 336
    const-string v1, ""

    if-nez v0, :cond_9

    return-object v1

    .line 337
    :cond_9
    sget-object v2, Lcom/codearts/xhx/MiniMaxProvider;->RENEWED:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 338
    if-nez p0, :cond_14

    goto :goto_15

    :cond_14
    move-object v0, p0

    .line 339
    :goto_15
    if-eqz p1, :cond_1e

    .line 340
    :try_start_17
    const-string p0, "cred"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1c} :catch_1d

    goto :goto_1e

    :catch_1d
    move-exception p0

    .line 342
    :cond_1e
    :goto_1e
    const-string p0, "access"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static accountOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 66
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, "https://account.minimax.io"

    goto :goto_d

    :cond_b
    const-string p0, "https://account.minimax.cn"

    :goto_d
    return-object p0
.end method

.method private static agentOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 70
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, "https://agent.minimax.io"

    goto :goto_d

    :cond_b
    const-string p0, "https://agent.minimaxi.com"

    :goto_d
    return-object p0
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 14

    .line 510
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 511
    invoke-static {p0, v0}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 512
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_11

    return v2

    .line 513
    :cond_11
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 514
    if-nez v1, :cond_18

    return v2

    .line 515
    :cond_18
    invoke-static {p0, v0}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    .line 516
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 517
    const-string v3, "cn"

    if-nez v0, :cond_25

    goto :goto_2b

    :cond_25
    const-string v4, "site"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_2b
    move-object v4, v3

    .line 518
    const-string v7, "{}"

    const/4 v0, 0x0

    aget-object v8, v1, v0

    const-string v3, "POST"

    const-string v5, "/matrix/api/v1/commerce/get_membership_info"

    invoke-static/range {v3 .. v8}, Lcom/codearts/xhx/MiniMaxProvider;->signed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v3

    .line 519
    const-string v5, ""

    if-eqz v3, :cond_62

    iget v6, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v7, 0x191

    if-eq v6, v7, :cond_49

    iget v6, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v7, 0x193

    if-ne v6, v7, :cond_62

    .line 520
    :cond_49
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->renew(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 521
    if-eqz p0, :cond_62

    const-string v3, "access"

    invoke-virtual {p0, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "{}"

    aget-object v12, v1, v0

    const-string v7, "POST"

    const-string v9, "/matrix/api/v1/commerce/get_membership_info"

    move-object v8, v4

    invoke-static/range {v7 .. v12}, Lcom/codearts/xhx/MiniMaxProvider;->signed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v3

    .line 523
    :cond_62
    if-eqz v3, :cond_e3

    iget p0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_e3

    iget-object p0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez p0, :cond_70

    goto/16 :goto_e3

    .line 528
    :cond_70
    :try_start_70
    new-instance p0, Lorg/json/JSONObject;

    iget-object v0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 529
    const-string v0, "op_credit_summary"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 530
    if-nez v0, :cond_81

    move-object v0, v5

    goto :goto_87

    :cond_81
    const-string v1, "total_remaining_amount"

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 531
    :goto_87
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_95

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9b

    :cond_95
    const-string v0, "opcredit_balance"

    invoke-virtual {p0, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 532
    :cond_9b
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_a6

    .line 533
    const-string p0, "membership no amount"

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 534
    return v2

    .line 536
    :cond_a6
    const-string p0, ","

    invoke-virtual {v0, p0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p0, v0

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "balance "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_ca} :catch_cb

    .line 538
    return p0

    .line 539
    :catch_cb
    move-exception v0

    move-object p0, v0

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "membership parse: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 541
    return v2

    .line 524
    :cond_e3
    :goto_e3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "membership "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez v3, :cond_f3

    const-string v0, "null"

    goto :goto_112

    :cond_f3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v1}, Lcom/codearts/xhx/MiniMaxProvider;->snip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_112
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 525
    return v2
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 16

    .line 580
    const-string v0, "details"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 581
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 582
    invoke-static {p0, v2}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 583
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_17

    return-object v1

    .line 584
    :cond_17
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 585
    invoke-static {p0, v2}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 586
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 587
    const-string v4, "cn"

    if-nez v2, :cond_28

    goto :goto_2e

    :cond_28
    const-string v5, "site"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_2e
    move-object v5, v4

    .line 588
    const/4 v2, 0x0

    if-nez v3, :cond_35

    const-string v3, "0"

    goto :goto_37

    :cond_35
    aget-object v3, v3, v2

    :goto_37
    move-object v9, v3

    .line 589
    const/4 v8, 0x0

    const-string v10, "&timezone_id=Asia%2FShanghai&page_number=1&page_size=50&include_expired=true"

    const-string v4, "GET"

    const-string v6, "/minimax-cloud/api/v1/credit/details"

    invoke-static/range {v4 .. v10}, Lcom/codearts/xhx/MiniMaxProvider;->signedX(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v3

    .line 591
    if-eqz v3, :cond_6c

    iget v4, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v6, 0x191

    if-eq v4, v6, :cond_51

    iget v4, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v6, 0x193

    if-ne v4, v6, :cond_6c

    .line 592
    :cond_51
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->renew(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 593
    if-eqz p0, :cond_6c

    const-string v3, "access"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    const-string v14, "&timezone_id=Asia%2FShanghai&page_number=1&page_size=50&include_expired=true"

    const-string v8, "GET"

    const-string v10, "/minimax-cloud/api/v1/credit/details"

    move-object v13, v9

    move-object v9, v5

    invoke-static/range {v8 .. v14}, Lcom/codearts/xhx/MiniMaxProvider;->signedX(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v3

    .line 596
    :cond_6c
    if-eqz v3, :cond_16e

    iget p0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v4, 0xc8

    if-ne p0, v4, :cond_16e

    iget-object p0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez p0, :cond_7a

    goto/16 :goto_16e

    .line 601
    :cond_7a
    :try_start_7a
    new-instance p0, Lorg/json/JSONObject;

    iget-object v3, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {p0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 602
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 603
    if-nez v3, :cond_97

    .line 604
    const-string v3, "data"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 605
    if-nez p0, :cond_92

    const/4 p0, 0x0

    :goto_90
    move-object v3, p0

    goto :goto_97

    :cond_92
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_90

    .line 607
    :cond_97
    :goto_97
    if-nez v3, :cond_9e

    .line 608
    const-string p0, "credit/details no details"

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 609
    return-object v1

    .line 611
    :cond_9e
    move p0, v2

    :goto_9f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p0, v0, :cond_13c

    .line 612
    invoke-virtual {v3, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 613
    if-nez v0, :cond_ad

    goto/16 :goto_138

    .line 614
    :cond_ad
    const-string v4, "credit_type"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 615
    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eq v4, v5, :cond_bb

    if-eq v4, v6, :cond_bb

    goto/16 :goto_138

    .line 616
    :cond_bb
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 617
    const-string v7, "kind"
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_c2} :catch_156

    const-string v8, "grant"

    if-ne v4, v6, :cond_c9

    :try_start_c6
    const-string v9, "checkin"

    goto :goto_ca

    :cond_c9
    move-object v9, v8

    :goto_ca
    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 618
    const-string v7, "name"

    if-ne v4, v6, :cond_d4

    const-string v9, "\u7b7e\u5230\u8d60\u9001"

    goto :goto_d6

    :cond_d4
    const-string v9, "\u5957\u9910\u989d\u5ea6"

    :goto_d6
    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 619
    const-string v7, "points"

    const-string v9, "granted_amount"

    const-wide/16 v10, 0x0

    invoke-virtual {v0, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    long-to-int v9, v12

    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 620
    const-string v7, "remaining"

    const-string v9, "remaining_amount"

    invoke-virtual {v0, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    long-to-int v9, v12

    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 621
    const-string v7, "used"

    const-string v9, "consumed_amount"

    invoke-virtual {v0, v9, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    long-to-int v9, v9

    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 622
    const-string v7, "granted_at_ms"

    const-wide/16 v9, 0x0

    invoke-virtual {v0, v7, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/codearts/xhx/MiniMaxProvider;->fmtDate(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 623
    const-string v7, "expire"

    const-string v8, "expire_at_ms"

    invoke-virtual {v0, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/codearts/xhx/MiniMaxProvider;->fmtDate(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 624
    const-string v0, "source"

    if-ne v4, v6, :cond_130

    const-string v4, "\u6bcf\u65e5\u7b7e\u5230"

    goto :goto_132

    :cond_130
    const-string v4, "\u5957\u9910"

    :goto_132
    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 625
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 611
    :goto_138
    add-int/lit8 p0, p0, 0x1

    goto/16 :goto_9f

    .line 627
    :cond_13c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "details "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;
    :try_end_155
    .catch Ljava/lang/Exception; {:try_start_c6 .. :try_end_155} :catch_156

    .line 630
    goto :goto_16d

    .line 628
    :catch_156
    move-exception v0

    move-object p0, v0

    .line 629
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "credit/details parse: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 631
    :goto_16d
    return-object v1

    .line 597
    :cond_16e
    :goto_16e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "credit/details "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez v3, :cond_17e

    const-string v0, "null"

    goto :goto_19d

    :cond_17e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v2}, Lcom/codearts/xhx/MiniMaxProvider;->snip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_19d
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 598
    return-object v1
.end method

.method private static challenge(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 217
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 218
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 219
    const/16 v0, 0xb

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    return-object p0

    .line 220
    :catch_17
    move-exception p0

    .line 221
    const-string p0, ""

    return-object p0
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 14

    .line 475
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 476
    const-string v1, "invalid"

    if-nez v0, :cond_f

    const-string p0, "\u767b\u5f55\u6001\u4e0d\u53ef\u7528\uff08\u8bf7\u91cd\u65b0\u767b\u5f55\uff09"

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 477
    :cond_f
    const-string v2, "todayDone"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "already"

    if-eqz v4, :cond_3e

    .line 478
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4eca\u65e5\u5df2\u7b7e\u5230\uff08\u8fde\u7eed "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "streak"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u5929\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v5, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 480
    :cond_3e
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 481
    invoke-static {p0, v0}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 483
    const-string v6, "cn"

    if-nez v4, :cond_50

    goto :goto_56

    :cond_50
    const-string v7, "site"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 484
    :goto_56
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6}, Lcom/codearts/xhx/MiniMaxProvider;->agentOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "/minimax-cloud/api/v1/signin/claim?timezone_id=Asia%2FShanghai"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v8, "POST"

    const-string v9, ""

    invoke-static {v8, v4, v9, v0}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v0

    .line 485
    const-string v4, "fail"

    if-nez v0, :cond_80

    const-string p0, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25"

    filled-new-array {v4, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 486
    :cond_80
    iget v10, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v11, 0x193

    const/16 v12, 0x191

    if-eq v10, v12, :cond_8c

    iget v10, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    if-ne v10, v11, :cond_b1

    .line 487
    :cond_8c
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->renew(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 488
    if-eqz v10, :cond_b1

    const-string v0, "access"

    invoke-virtual {v10, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6}, Lcom/codearts/xhx/MiniMaxProvider;->agentOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6, v9, v0}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v0

    .line 490
    :cond_b1
    iget v6, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    if-eq v6, v12, :cond_12e

    iget v6, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    if-ne v6, v11, :cond_bb

    goto/16 :goto_12e

    .line 492
    :cond_bb
    :try_start_bb
    new-instance v1, Lorg/json/JSONObject;

    iget-object v6, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez v6, :cond_c4

    const-string v0, "{}"

    goto :goto_c6

    :cond_c4
    iget-object v0, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    :goto_c6
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 493
    const-string v0, "data"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 494
    if-nez v0, :cond_d3

    move v1, v3

    goto :goto_d9

    :cond_d3
    const-string v1, "claim_result"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 495
    :goto_d9
    if-nez v0, :cond_dd

    move v0, v3

    goto :goto_e3

    :cond_dd
    const-string v6, "points"

    invoke-virtual {v0, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_bb .. :try_end_e3} :catch_126

    .line 496
    :goto_e3
    const/4 v6, 0x1

    const-string v7, "\u7b7e\u5230\u6210\u529f"

    const-string v8, "success"

    if-ne v1, v6, :cond_104

    if-lez v0, :cond_ff

    :try_start_ec
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u6210\u529f\uff0c+"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_ff
    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 497
    :cond_104
    const/4 v0, 0x2

    if-ne v1, v0, :cond_10e

    const-string p0, "\u4eca\u65e5\u5df2\u7b7e\u5230"

    filled-new-array {v5, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 498
    :cond_10e
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 499
    if-eqz p0, :cond_11f

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_11f

    .line 500
    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 502
    :cond_11f
    const-string p0, "\u672a\u7b7e\u4e0a\uff08\u7ad9\u70b9\u672a\u53d1\u653e\uff09"

    filled-new-array {v4, p0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_125
    .catch Ljava/lang/Exception; {:try_start_ec .. :try_end_125} :catch_126

    return-object p0

    .line 503
    :catch_126
    move-exception p0

    .line 504
    const-string p0, "\u54cd\u5e94\u89e3\u6790\u5931\u8d25"

    filled-new-array {v4, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 490
    :cond_12e
    :goto_12e
    const-string p0, "\u767b\u5f55\u6001\u5df2\u5931\u6548\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 12

    .line 436
    const-string v0, "status"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 437
    invoke-static {p0, v1}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 438
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    return-object v3

    .line 439
    :cond_13
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 440
    const-string v4, "cn"

    if-nez v2, :cond_1c

    goto :goto_22

    :cond_1c
    const-string v5, "site"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 441
    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/codearts/xhx/MiniMaxProvider;->agentOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/minimax-cloud/api/v1/signin/status?timezone_id=Asia%2FShanghai"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "GET"

    invoke-static {v6, v2, v3, v1}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v1

    .line 442
    if-eqz v1, :cond_74

    iget v2, v1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v7, 0x191

    if-eq v2, v7, :cond_4d

    iget v2, v1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v7, 0x193

    if-ne v2, v7, :cond_74

    .line 443
    :cond_4d
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->renew(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 444
    if-eqz p0, :cond_74

    const-string v1, "access"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/codearts/xhx/MiniMaxProvider;->agentOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v3, p0}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v1

    .line 446
    :cond_74
    if-eqz v1, :cond_e8

    iget p0, v1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne p0, v2, :cond_e8

    iget-object p0, v1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez p0, :cond_82

    goto/16 :goto_e8

    .line 448
    :cond_82
    :try_start_82
    new-instance p0, Lorg/json/JSONObject;

    iget-object v1, v1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 449
    const-string v1, "data"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 450
    if-nez p0, :cond_93

    move-object p0, v3

    goto :goto_99

    :cond_93
    const-string v1, "days"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 451
    :goto_99
    if-nez p0, :cond_9c

    return-object v3

    .line 452
    :cond_9c
    nop

    .line 453
    nop

    .line 454
    const/4 v1, 0x0

    move v2, v1

    move v4, v2

    move v5, v4

    move v6, v5

    :goto_a3
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_a7} :catch_e6

    const-string v8, "points"

    if-ge v2, v7, :cond_d3

    .line 455
    :try_start_ab
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 456
    if-nez v7, :cond_b2

    goto :goto_d0

    .line 457
    :cond_b2
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const/4 v10, 0x3

    if-ne v9, v10, :cond_bb

    add-int/lit8 v5, v5, 0x1

    .line 458
    :cond_bb
    const-string v9, "is_today"

    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_d0

    .line 459
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v10, :cond_cb

    const/4 v4, 0x1

    goto :goto_cc

    :cond_cb
    move v4, v1

    .line 460
    :goto_cc
    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 454
    :cond_d0
    :goto_d0
    add-int/lit8 v2, v2, 0x1

    goto :goto_a3

    .line 463
    :cond_d3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 464
    const-string v0, "todayDone"

    invoke-virtual {p0, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 465
    const-string v0, "streak"

    invoke-virtual {p0, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 466
    invoke-virtual {p0, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_ab .. :try_end_e5} :catch_e6

    .line 467
    return-object p0

    .line 468
    :catch_e6
    move-exception p0

    .line 469
    return-object v3

    .line 446
    :cond_e8
    :goto_e8
    return-object v3
.end method

.method public static cred(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    .line 319
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    if-nez p0, :cond_6

    const-string p0, "{}"

    :cond_6
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-object v0

    .line 320
    :catch_a
    move-exception p0

    .line 321
    const/4 p0, 0x0

    return-object p0
.end method

.method public static deviceCode(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 15

    .line 239
    const-string v0, "interval"

    const-string v1, "deviceCode"

    const-string v2, ""

    .line 240
    invoke-static {p1}, Lcom/codearts/xhx/MiniMaxProvider;->challenge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "code_challenge_method"

    const-string v12, "S256"

    const-string v3, "client_id"

    const-string v4, "mcode-public"

    const-string v5, "scope"

    const-string v6, "agent.default"

    const-string v7, "audience"

    const-string v8, "agent-backend"

    const-string v9, "code_challenge"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v3

    .line 239
    invoke-static {v3}, Lcom/codearts/xhx/MiniMaxProvider;->form([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 241
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->accountOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/oauth2/device/code"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "POST"

    const/4 v6, 0x0

    invoke-static {v5, v4, v3, v6}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v3

    .line 242
    if-eqz v3, :cond_b4

    iget v4, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v5, 0xc8

    if-ne v4, v5, :cond_b4

    iget-object v4, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez v4, :cond_4f

    goto :goto_b4

    .line 247
    :cond_4f
    :try_start_4f
    new-instance v4, Lorg/json/JSONObject;

    iget-object v3, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 248
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 249
    const-string v5, "device_code"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 250
    const-string v5, "userCode"

    const-string v7, "user_code"

    invoke-virtual {v4, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 251
    const-string v5, "verification_uri_complete"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 252
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_81

    const-string v5, "verification_uri"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 253
    :cond_81
    const-string v2, "verifyUrl"

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 254
    const/4 v2, 0x5

    invoke-virtual {v4, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 255
    const-string v0, "expiresIn"

    const-string v2, "expires_in"

    const/16 v5, 0x258

    invoke-virtual {v4, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 256
    const-string v0, "verifier"

    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 257
    const-string p1, "site"

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 258
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_ad} :catch_b2

    if-eqz p0, :cond_b0

    goto :goto_b1

    :cond_b0
    move-object v6, v3

    :goto_b1
    return-object v6

    .line 259
    :catch_b2
    move-exception v0

    .line 260
    return-object v6

    .line 243
    :cond_b4
    :goto_b4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "device/code "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez v3, :cond_c4

    const-string p1, "null"

    goto :goto_e3

    :cond_c4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v3, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/MiniMaxProvider;->snip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_e3
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 244
    return-object v6
.end method

.method public static diag(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 640
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 641
    if-nez v0, :cond_9

    const-string p0, "cred \u89e3\u6790\u5931\u8d25"

    return-object p0

    .line 642
    :cond_9
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 643
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 644
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "access="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_26

    const-string v1, "\u7a7a"

    goto :goto_28

    :cond_26
    const-string v1, "\u6709"

    :goto_28
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | site="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "site"

    const-string v3, "cn"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 645
    if-nez p0, :cond_49

    const-string p0, "\u4e0d\u53ef\u7528"

    goto :goto_4d

    :cond_49
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4d
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 644
    return-object p0
.end method

.method private static encAt(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 132
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 133
    const-string v1, "+"

    const-string v2, "%20"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%7E"

    const-string v2, "~"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%21"

    const-string v2, "!"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%27"

    const-string v2, "\'"

    .line 134
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%28"

    const-string v2, "("

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%29"

    const-string v2, ")"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_37

    .line 133
    return-object p0

    .line 135
    :catch_37
    move-exception v0

    .line 136
    return-object p0
.end method

.method public static expiryFromDetails(Lorg/json/JSONArray;J)Lorg/json/JSONArray;
    .registers 17

    .line 554
    const-string v1, "name"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 555
    if-nez p0, :cond_a

    return-object v2

    .line 556
    :cond_a
    const-string v0, "minimax"

    invoke-static {v0}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v3

    .line 557
    const/4 v0, 0x0

    move v5, v0

    :goto_16
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v5, v0, :cond_79

    .line 558
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 559
    if-nez v0, :cond_23

    goto :goto_76

    .line 560
    :cond_23
    const-string v6, "remaining"

    const-wide/16 v7, 0x0

    invoke-virtual {v0, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 561
    const-string v6, "grant"

    const-string v11, ""

    invoke-virtual {v0, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 562
    invoke-static {v6}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    .line 563
    cmp-long v12, v9, v7

    if-gtz v12, :cond_3c

    goto :goto_76

    .line 564
    :cond_3c
    if-eqz v6, :cond_4d

    cmp-long v7, v3, v7

    if-lez v7, :cond_4d

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long v12, p1, v3

    cmp-long v6, v6, v12

    if-gez v6, :cond_4d

    goto :goto_76

    .line 565
    :cond_4d
    const-string v6, "expire"

    invoke-virtual {v0, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 566
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5a

    goto :goto_76

    .line 568
    :cond_5a
    :try_start_5a
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 569
    const-string v11, "\u79ef\u5206\u5238"

    invoke-virtual {v0, v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 570
    const-string v0, "points"

    invoke-virtual {v8, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 571
    invoke-virtual {v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 572
    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_73} :catch_74

    goto :goto_75

    .line 573
    :catch_74
    move-exception v0

    :goto_75
    nop

    .line 557
    :goto_76
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 575
    :cond_79
    return-object v2
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 3

    .line 546
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/codearts/xhx/MiniMaxProvider;->expiryFromDetails(Lorg/json/JSONArray;J)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private static varargs first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 414
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 415
    :cond_5
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_23

    aget-object v3, p1, v2

    .line 416
    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 417
    if-eqz v3, :cond_20

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    return-object v3

    .line 415
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 419
    :cond_23
    return-object v0
.end method

.method private static fmtDate(J)Ljava/lang/String;
    .registers 4

    .line 635
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 636
    :cond_9
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs form([Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 226
    const-string v0, "UTF-8"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    const/4 v2, 0x0

    :goto_8
    add-int/lit8 v3, v2, 0x1

    :try_start_a
    array-length v4, p0

    if-ge v3, v4, :cond_3c

    .line 229
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_18

    const/16 v4, 0x26

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 230
    :cond_18
    aget-object v4, p0, v2

    invoke-static {v4, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 231
    aget-object v5, p0, v3

    if-nez v5, :cond_2f

    const-string v3, ""

    goto :goto_31

    :cond_2f
    aget-object v3, p0, v3

    :goto_31
    invoke-static {v3, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_38} :catch_3b

    .line 228
    add-int/lit8 v2, v2, 0x2

    goto :goto_8

    .line 233
    :catch_3b
    move-exception p0

    :cond_3c
    nop

    .line 234
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hasLogin(Ljava/lang/String;)Z
    .registers 3

    .line 326
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 327
    if-eqz p0, :cond_18

    const-string v0, "access"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0xa

    if-le p0, v0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method private static maskPhone(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 141
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 142
    :cond_5
    const-string v1, "[^0-9]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x7

    if-ge v1, v2, :cond_13

    return-object v0

    .line 144
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "****"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static md5hex(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 119
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 120
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_31

    aget-byte v3, p0, v2

    const-string v4, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 123
    :cond_31
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_35} :catch_36

    return-object p0

    .line 124
    :catch_36
    move-exception p0

    .line 125
    const-string p0, ""

    return-object p0
.end method

.method public static pkceVerifier()Ljava/lang/String;
    .registers 2

    .line 210
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 211
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 212
    const/16 v1, 0xb

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static pollToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 13

    .line 266
    const-string v0, "access_token"

    const-string v1, "error"

    const-string v7, "mcode-public"

    const-string v8, "code_verifier"

    const-string v2, "grant_type"

    const-string v3, "urn:ietf:params:oauth:grant-type:device_code"

    const-string v4, "device_code"

    const-string v6, "client_id"

    move-object v5, p1

    move-object v9, p2

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/MiniMaxProvider;->form([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 268
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->accountOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "/oauth2/token"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "POST"

    const/4 v3, 0x0

    invoke-static {v2, p2, p1, v3}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object p1

    .line 269
    if-nez p1, :cond_3b

    return-object v3

    .line 271
    :cond_3b
    :try_start_3b
    new-instance p2, Lorg/json/JSONObject;

    iget-object v2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_44

    const-string v2, "{}"

    goto :goto_46

    :cond_44
    iget-object v2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    :goto_46
    invoke-direct {p2, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 272
    iget v2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_4b} :catch_117

    const/16 v4, 0xc8

    const-string v5, ""

    if-ne v2, v4, :cond_91

    :try_start_51
    invoke-virtual {p2, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0xa

    if-le v2, v4, :cond_91

    .line 273
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 274
    const-string v1, "access"

    invoke-virtual {p2, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    const-string v0, "refresh"

    const-string v1, "refresh_token"

    invoke-virtual {p2, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    const-string v0, "exp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v4, 0x3e8

    div-long/2addr v1, v4

    const-string v4, "expires_in"

    const-wide/16 v5, 0xe10

    invoke-virtual {p2, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    add-long/2addr v1, v4

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 277
    const-string p2, "site"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 278
    return-object p1

    .line 280
    :cond_91
    invoke-virtual {p2, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 281
    const-string p2, "authorization_pending"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_9b} :catch_117

    const-string v0, " "

    if-nez p2, :cond_f1

    :try_start_9f
    const-string p2, "slow_down"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a8

    goto :goto_f1

    .line 285
    :cond_a8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "token "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/MiniMaxProvider;->snip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 286
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 287
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ed

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HTTP "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_ed
    invoke-virtual {p2, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 288
    return-object p2

    .line 282
    :cond_f1
    :goto_f1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "token pending "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-static {p1}, Lcom/codearts/xhx/MiniMaxProvider;->snip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_116} :catch_117

    .line 283
    return-object v3

    .line 289
    :catch_117
    move-exception v0

    .line 290
    return-object v3
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 15

    .line 373
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 374
    invoke-static {p0, v0}, Lcom/codearts/xhx/MiniMaxProvider;->access(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 375
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v7, 0x0

    if-eqz v0, :cond_11

    return-object v7

    .line 376
    :cond_11
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 377
    const-string v1, "cn"

    if-nez v0, :cond_1a

    goto :goto_20

    :cond_1a
    const-string v2, "site"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_20
    move-object v2, v1

    .line 378
    const/4 v5, 0x0

    const-string v6, "0"

    const-string v1, "GET"

    const-string v3, "/v1/api/user/info"

    invoke-static/range {v1 .. v6}, Lcom/codearts/xhx/MiniMaxProvider;->signed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v0

    .line 379
    if-eqz v0, :cond_54

    iget v1, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v3, 0x191

    if-eq v1, v3, :cond_3a

    iget v1, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v3, 0x193

    if-ne v1, v3, :cond_54

    .line 380
    :cond_3a
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->renew(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 381
    if-eqz p0, :cond_54

    const-string v0, "access"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    const-string v13, "0"

    const-string v8, "GET"

    const-string v10, "/v1/api/user/info"

    move-object v9, v2

    invoke-static/range {v8 .. v13}, Lcom/codearts/xhx/MiniMaxProvider;->signed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object v0

    .line 383
    :cond_54
    if-eqz v0, :cond_10b

    iget p0, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne p0, v1, :cond_10b

    iget-object p0, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez p0, :cond_62

    goto/16 :goto_10b

    .line 388
    :cond_62
    :try_start_62
    new-instance p0, Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 389
    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_6f} :catch_f3

    .line 390
    const-string v1, "userInfo"

    if-nez v0, :cond_75

    move-object v2, v7

    goto :goto_79

    :cond_75
    :try_start_75
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 391
    :goto_79
    if-nez v2, :cond_86

    if-nez v0, :cond_7f

    move-object v2, v7

    goto :goto_86

    :cond_7f
    const-string v2, "user_info"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    move-object v2, v0

    .line 392
    :cond_86
    :goto_86
    if-nez v2, :cond_8c

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 393
    :cond_8c
    if-nez v2, :cond_8f

    return-object v7

    .line 394
    :cond_8f
    const-string p0, "realUserID"

    const-string v0, "real_user_id"

    const-string v1, "userID"

    const-string v3, "userId"

    const-string v4, "id"

    filled-new-array {p0, v0, v1, v3, v4}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/codearts/xhx/MiniMaxProvider;->first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 395
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a8

    return-object v7

    .line 396
    :cond_a8
    const-string v0, "name"

    const-string v1, "userName"

    const-string v3, "nickname"

    filled-new-array {v0, v1, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/codearts/xhx/MiniMaxProvider;->first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 397
    const-string v1, "phone"

    const-string v3, "mobile"

    const-string v4, "phoneNumber"

    filled-new-array {v1, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/codearts/xhx/MiniMaxProvider;->first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/codearts/xhx/MiniMaxProvider;->maskPhone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 398
    nop

    .line 399
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_ee

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d7

    move-object v0, v1

    goto :goto_ee

    :cond_d7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 400
    :cond_ee
    :goto_ee
    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_f2} :catch_f3

    return-object p0

    .line 401
    :catch_f3
    move-exception v0

    move-object p0, v0

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "user/info parse: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 403
    return-object v7

    .line 384
    :cond_10b
    :goto_10b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "user/info "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez v0, :cond_11b

    const-string v0, "null"

    goto :goto_13a

    :cond_11b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/MiniMaxProvider;->snip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_13a
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    .line 385
    return-object v7
.end method

.method public static refresh(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 14

    .line 296
    const-string v0, ""

    const-string v1, "access_token"

    const-string v10, "audience"

    const-string v11, "agent-backend"

    const-string v2, "grant_type"

    const-string v3, "refresh_token"

    const-string v4, "refresh_token"

    const-string v6, "client_id"

    const-string v7, "mcode-public"

    const-string v8, "scope"

    const-string v9, "agent.default"

    move-object v5, p1

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/MiniMaxProvider;->form([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 298
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->accountOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/oauth2/token"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "POST"

    const/4 v4, 0x0

    invoke-static {v3, v2, p1, v4}, Lcom/codearts/xhx/MiniMaxProvider;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object p1

    .line 299
    if-eqz p1, :cond_92

    iget v2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_92

    iget-object v2, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_4a

    goto :goto_92

    .line 301
    :cond_4a
    :try_start_4a
    new-instance v2, Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 302
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5c

    return-object v4

    .line 303
    :cond_5c
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 304
    const-string v3, "access"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string v0, "refresh"

    const-string v1, "refresh_token"

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    const-string v0, "exp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    const-string v1, "expires_in"

    const-wide/16 v7, 0xe10

    invoke-virtual {v2, v1, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    add-long/2addr v5, v1

    invoke-virtual {p1, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 307
    const-string v0, "site"

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_8f} :catch_90

    .line 308
    return-object p1

    .line 309
    :catch_90
    move-exception v0

    .line 310
    return-object v4

    .line 299
    :cond_92
    :goto_92
    return-object v4
.end method

.method public static renew(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    .line 351
    sget-object v0, Lcom/codearts/xhx/MiniMaxProvider;->RENEWED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 352
    if-eqz v0, :cond_b

    return-object v0

    .line 353
    :cond_b
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->cred(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 354
    const/4 v1, 0x0

    if-nez v0, :cond_13

    return-object v1

    .line 355
    :cond_13
    const-string v2, "refresh"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 356
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_22

    return-object v1

    .line 357
    :cond_22
    const-string v3, "site"

    const-string v4, "cn"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 358
    const-class v3, Lcom/codearts/xhx/MiniMaxProvider;

    monitor-enter v3

    .line 359
    :try_start_2d
    sget-object v4, Lcom/codearts/xhx/MiniMaxProvider;->RENEWED:Ljava/util/Map;

    invoke-interface {v4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 360
    if-eqz v4, :cond_39

    monitor-exit v3

    return-object v4

    .line 361
    :cond_39
    invoke-static {v0, v2}, Lcom/codearts/xhx/MiniMaxProvider;->refresh(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 362
    if-eqz v0, :cond_4f

    .line 363
    sget-object v1, Lcom/codearts/xhx/MiniMaxProvider;->RENEWED:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    const-string v1, "minimax"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p0, v2}, Lcom/codearts/xhx/RenewContract;->notifyRenewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    monitor-exit v3

    return-object v0

    .line 367
    :cond_4f
    monitor-exit v3

    .line 368
    return-object v1

    .line 367
    :catchall_51
    move-exception p0

    monitor-exit v3
    :try_end_53
    .catchall {:try_start_2d .. :try_end_53} :catchall_51

    throw p0
.end method

.method private static req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;
    .registers 9

    .line 74
    nop

    .line 75
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 77
    const/4 v0, 0x0

    :try_start_5
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_ca
    .catchall {:try_start_5 .. :try_end_10} :catchall_c3

    .line 78
    :try_start_10
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 79
    const/16 v1, 0x3a98

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 80
    const/16 v1, 0x4e20

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 81
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 82
    const-string v2, "Accept"

    const-string v3, "application/json"

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    if-eqz p3, :cond_4f

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4f

    const-string v2, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, v2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    :cond_4f
    const-string p3, "POST"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_55} :catch_c1
    .catchall {:try_start_10 .. :try_end_55} :catchall_be

    const-string p3, "UTF-8"

    if-eqz p0, :cond_7a

    .line 86
    const/4 p0, 0x1

    :try_start_5a
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 87
    const-string p0, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    invoke-virtual {p1, p0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    if-nez p2, :cond_68

    const-string p2, ""

    :cond_68
    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 89
    array-length p2, p0

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 90
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 91
    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 92
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 94
    :cond_7a
    new-instance p0, Lcom/codearts/xhx/MiniMaxProvider$Resp;

    invoke-direct {p0}, Lcom/codearts/xhx/MiniMaxProvider$Resp;-><init>()V

    .line 95
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    iput p2, p0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    .line 96
    iget p2, p0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 v2, 0x190

    if-lt p2, v2, :cond_90

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_94

    :cond_90
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 97
    :goto_94
    if-eqz p2, :cond_b7

    .line 98
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 99
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 101
    :goto_9f
    invoke-virtual {p2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_a9

    invoke-virtual {v2, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9f

    .line 102
    :cond_a9
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 103
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {p2, v1, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p2, p0, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_b7} :catch_c1
    .catchall {:try_start_5a .. :try_end_b7} :catchall_be

    .line 105
    :cond_b7
    nop

    .line 109
    if-eqz p1, :cond_bd

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 105
    :cond_bd
    return-object p0

    .line 109
    :catchall_be
    move-exception p0

    move-object v0, p1

    goto :goto_c4

    .line 106
    :catch_c1
    move-exception p0

    goto :goto_cc

    .line 109
    :catchall_c3
    move-exception p0

    :goto_c4
    if-eqz v0, :cond_c9

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 110
    :cond_c9
    throw p0

    .line 106
    :catch_ca
    move-exception p0

    move-object p1, v0

    .line 107
    :goto_cc
    nop

    .line 109
    if-eqz p1, :cond_d2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 107
    :cond_d2
    return-object v0
.end method

.method private static signed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;
    .registers 13

    .line 149
    const-string v6, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v6}, Lcom/codearts/xhx/MiniMaxProvider;->signedX(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static signedX(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/MiniMaxProvider$Resp;
    .registers 14

    .line 154
    const-string v0, "application/json"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 155
    nop

    .line 156
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "device_platform=mcode&biz_id=3&app_id=3001&version_code=22201&unix="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "&timezone_offset=28800&sys_language="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "zh"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "&lang="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "&device_id=0&os_name=android&browser_name=mcode&user_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 159
    if-eqz p5, :cond_3a

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3c

    :cond_3a
    const-string p5, "0"

    :cond_3c
    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v3, "&client=mcode"

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 160
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "?"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v3, ""

    if-nez p6, :cond_62

    move-object p6, v3

    :cond_62
    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 161
    if-nez p4, :cond_6f

    const-string p6, "{}"

    goto :goto_70

    :cond_6f
    move-object p6, p4

    .line 162
    :goto_70
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p5}, Lcom/codearts/xhx/MiniMaxProvider;->encAt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/codearts/xhx/MiniMaxProvider;->md5hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string v4, "ooui"

    invoke-virtual {p6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-static {p6}, Lcom/codearts/xhx/MiniMaxProvider;->md5hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    .line 163
    const-wide/16 v4, 0x3e8

    div-long/2addr v1, v4

    .line 164
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "I*7Cf%WZ#S&%1RlZJ&C2"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez p4, :cond_b6

    goto :goto_b7

    :cond_b6
    move-object v3, p4

    :goto_b7
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/codearts/xhx/MiniMaxProvider;->md5hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 165
    nop

    .line 166
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 168
    const/4 v4, 0x0

    :try_start_c8
    new-instance v5, Ljava/net/URL;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/codearts/xhx/MiniMaxProvider;->agentOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_e8} :catch_194
    .catchall {:try_start_c8 .. :try_end_e8} :catchall_192

    .line 169
    :try_start_e8
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 170
    const/16 p5, 0x3a98

    invoke-virtual {p1, p5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 171
    const/16 p5, 0x4e20

    invoke-virtual {p1, p5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 172
    const-string p5, "Accept"

    invoke-virtual {p1, p5, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    const-string p5, "Content-Type"

    invoke-virtual {p1, p5, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const-string p5, "User-Agent"

    const-string v0, "MiniMaxCode"

    invoke-virtual {p1, p5, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string p5, "Authorization"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bearer "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p5, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string p3, "yy"

    invoke-virtual {p1, p3, p6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string p3, "x-timestamp"

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p3, p5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    const-string p3, "x-signature"

    invoke-virtual {p1, p3, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_131
    .catch Ljava/lang/Exception; {:try_start_e8 .. :try_end_131} :catch_190
    .catchall {:try_start_e8 .. :try_end_131} :catchall_1c6

    .line 179
    const-string p3, "UTF-8"

    if-eqz p4, :cond_14b

    .line 180
    const/4 p5, 0x1

    :try_start_136
    invoke-virtual {p1, p5}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 181
    invoke-virtual {p4, p3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p4

    .line 182
    array-length p5, p4

    invoke-virtual {p1, p5}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 183
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p5

    .line 184
    invoke-virtual {p5, p4}, Ljava/io/OutputStream;->write([B)V

    .line 185
    invoke-virtual {p5}, Ljava/io/OutputStream;->flush()V

    .line 187
    :cond_14b
    new-instance p4, Lcom/codearts/xhx/MiniMaxProvider$Resp;

    invoke-direct {p4}, Lcom/codearts/xhx/MiniMaxProvider$Resp;-><init>()V

    .line 188
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p5

    iput p5, p4, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    .line 189
    iget p5, p4, Lcom/codearts/xhx/MiniMaxProvider$Resp;->status:I

    const/16 p6, 0x190

    if-lt p5, p6, :cond_161

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p5

    goto :goto_165

    :cond_161
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p5

    .line 190
    :goto_165
    if-eqz p5, :cond_189

    .line 191
    new-instance p6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 192
    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 194
    :goto_170
    invoke-virtual {p5, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_17b

    const/4 v2, 0x0

    invoke-virtual {p6, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_170

    .line 195
    :cond_17b
    invoke-virtual {p5}, Ljava/io/InputStream;->close()V

    .line 196
    new-instance p5, Ljava/lang/String;

    invoke-virtual {p6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p6

    invoke-direct {p5, p6, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p5, p4, Lcom/codearts/xhx/MiniMaxProvider$Resp;->body:Ljava/lang/String;
    :try_end_189
    .catch Ljava/lang/Exception; {:try_start_136 .. :try_end_189} :catch_190
    .catchall {:try_start_136 .. :try_end_189} :catchall_1c6

    .line 198
    :cond_189
    nop

    .line 203
    if-eqz p1, :cond_18f

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 198
    :cond_18f
    return-object p4

    .line 199
    :catch_190
    move-exception p3

    goto :goto_196

    .line 203
    :catchall_192
    move-exception p0

    goto :goto_1c8

    .line 199
    :catch_194
    move-exception p3

    move-object p1, v4

    .line 200
    :goto_196
    :try_start_196
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "signed "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, " "

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ": "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;
    :try_end_1bf
    .catchall {:try_start_196 .. :try_end_1bf} :catchall_1c6

    .line 201
    nop

    .line 203
    if-eqz p1, :cond_1c5

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 201
    :cond_1c5
    return-object v4

    .line 203
    :catchall_1c6
    move-exception p0

    move-object v4, p1

    :goto_1c8
    if-eqz v4, :cond_1cd

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 204
    :cond_1cd
    throw p0
.end method

.method private static snip(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 408
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 409
    :cond_5
    const-string v0, "[\r\n]"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 410
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa0

    if-le v0, v1, :cond_1a

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1a
    return-object p0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 423
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 424
    const-string v1, "ok"

    if-eqz v0, :cond_11

    .line 425
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 426
    if-nez p0, :cond_10

    const-string v1, "pending"

    :cond_10
    return-object v1

    .line 429
    :cond_11
    invoke-static {p0}, Lcom/codearts/xhx/MiniMaxProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 430
    if-eqz p0, :cond_18

    return-object v1

    .line 431
    :cond_18
    const-string p0, "invalid"

    return-object p0
.end method
