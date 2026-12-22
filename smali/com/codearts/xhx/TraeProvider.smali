.class public final Lcom/codearts/xhx/TraeProvider;
.super Ljava/lang/Object;
.source "TraeProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/TraeProvider$Resp;
    }
.end annotation


# static fields
.field public static final API:Ljava/lang/String; = "https://api.trae.cn"

.field private static final APP_VERSION:Ljava/lang/String; = "0.1.69"

.field public static final COOKIE_HOST:Ljava/lang/String; = "https://www.trae.cn"

.field public static final ID:Ljava/lang/String; = "trae-cn"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://www.trae.cn/login"

.field public static final SOURCE:Ljava/lang/String; = "\u7f51\u9875\u767b\u5f55"

.field private static final UA_DESKTOP:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) TRAE-SOLO-CN/0.1.69 Chrome/120.0.6099.291 Electron/28.2.10 Safari/537.36"

.field private static final UA_MOBILE:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 10

    .line 321
    const-string v0, "total_balance"

    const-string v1, "https://api.trae.cn/trae/api/v2/pay/ide_user_ent_usage"

    const/4 v2, 0x0

    const-string v3, "GET"

    invoke-static {v3, v1, p0, v2}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    .line 322
    const/4 v1, -0x1

    if-eqz p0, :cond_52

    iget v2, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_52

    iget-object v2, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_19

    goto :goto_52

    .line 324
    :cond_19
    :try_start_19
    new-instance v2, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 325
    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    .line 326
    const-wide/16 v7, 0x0

    cmpg-double p0, v5, v7

    if-gez p0, :cond_45

    .line 327
    const-string p0, "balance_summary"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 328
    if-eqz p0, :cond_45

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_45

    .line 329
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 330
    if-eqz p0, :cond_45

    invoke-virtual {p0, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    .line 333
    :cond_45
    cmpg-double p0, v5, v7

    if-gez p0, :cond_4a

    goto :goto_4f

    :cond_4a
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v0
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_4e} :catch_50

    long-to-int v1, v0

    :goto_4f
    return v1

    .line 334
    :catch_50
    move-exception p0

    .line 335
    return v1

    .line 322
    :cond_52
    :goto_52
    return v1
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 17

    .line 367
    const-string v1, "expire"

    const-string v2, ""

    const-string v3, "grant"

    const-string v4, "\u79ef\u5206\u5305"

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 368
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->packs(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 369
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->balance(Ljava/lang/String;)I

    move-result v0

    .line 370
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    const-string v8, "source"

    const-string v9, "remaining"

    const-string v10, "package"

    const-string v11, "kind"

    const-string v12, "points"

    const-string v13, "name"

    if-nez v7, :cond_48

    .line 371
    if-ltz v0, :cond_47

    .line 373
    :try_start_29
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 374
    invoke-virtual {v1, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 375
    const-string v2, "Trae CN \u79ef\u5206\u6c60"

    invoke-virtual {v1, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 376
    invoke-virtual {v1, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 377
    invoke-virtual {v1, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 378
    const-string v0, "\u7ad9\u70b9\u989d\u5ea6"

    invoke-virtual {v1, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 379
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_44} :catch_45

    goto :goto_46

    .line 380
    :catch_45
    move-exception v0

    :goto_46
    nop

    .line 382
    :cond_47
    return-object v5

    .line 384
    :cond_48
    const/4 v0, 0x0

    move v7, v0

    :goto_4a
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v7, v0, :cond_9e

    .line 385
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 386
    if-nez v0, :cond_5a

    move-object v15, v6

    move/from16 p0, v7

    goto :goto_9a

    .line 388
    :cond_5a
    :try_start_5a
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 389
    invoke-virtual {v14, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 390
    invoke-virtual {v0, v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v13, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_69} :catch_95

    .line 391
    move-object v15, v6

    move/from16 p0, v7

    const-wide/16 v6, 0x0

    :try_start_6e
    invoke-virtual {v0, v12, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    invoke-virtual {v14, v12, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 392
    const/4 v6, -0x1

    invoke-virtual {v14, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 393
    const-string v7, "used"

    invoke-virtual {v14, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 394
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 395
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 396
    invoke-virtual {v14, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 397
    invoke-virtual {v5, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_92} :catch_93

    goto :goto_99

    .line 398
    :catch_93
    move-exception v0

    goto :goto_99

    :catch_95
    move-exception v0

    move-object v15, v6

    move/from16 p0, v7

    :goto_99
    nop

    .line 384
    :goto_9a
    add-int/lit8 v7, p0, 0x1

    move-object v6, v15

    goto :goto_4a

    .line 400
    :cond_9e
    return-object v5
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;
    .registers 11

    .line 52
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v6}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/TraeProvider$Resp;
    .registers 10

    .line 57
    nop

    .line 58
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 60
    const/4 v0, 0x0

    :try_start_5
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_fc
    .catchall {:try_start_5 .. :try_end_10} :catchall_f5

    .line 61
    :try_start_10
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 62
    const/16 v1, 0x3a98

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 63
    const/16 v1, 0x4e20

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 64
    const-string v1, "Accept"

    const-string v2, "application/json, text/plain, */*"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v1, "User-Agent"

    if-nez p4, :cond_2a

    const-string p4, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    :cond_2a
    invoke-virtual {p1, v1, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string p4, "Origin"

    const-string v1, "https://www.trae.cn"

    invoke-virtual {p1, p4, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string p4, "Referer"

    const-string v1, "https://www.trae.cn/"

    invoke-virtual {p1, p4, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    if-eqz p2, :cond_48

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_48

    const-string p4, "Cookie"

    invoke-virtual {p1, p4, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    :cond_48
    if-eqz p5, :cond_55

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_55

    const-string p4, "Authorization"

    invoke-virtual {p1, p4, p5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    :cond_55
    if-eqz p6, :cond_7c

    .line 71
    const-string p4, "x-device-id"

    invoke-static {p2}, Lcom/codearts/xhx/TraeProvider;->deviceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p4, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string p2, "x-device-brand"

    const-string p4, "trae"

    invoke-virtual {p1, p2, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string p2, "x-device-type"

    const-string p4, "Windows"

    invoke-virtual {p1, p2, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string p2, "x-os-version"

    const-string p4, "10.0.22631"

    invoke-virtual {p1, p2, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string p2, "x-app-version"

    const-string p4, "0.1.69"

    invoke-virtual {p1, p2, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    :cond_7c
    const-string p2, "POST"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_82} :catch_f3
    .catchall {:try_start_10 .. :try_end_82} :catchall_f0

    const-string p2, "UTF-8"

    if-eqz p0, :cond_ab

    .line 78
    const/4 p0, 0x1

    :try_start_87
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 79
    const-string p0, "Content-Type"

    const-string p4, "application/json"

    invoke-virtual {p1, p0, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    if-nez p3, :cond_95

    const-string p3, "{}"

    :cond_95
    invoke-virtual {p3, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 81
    array-length p3, p0

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 82
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/io/OutputStream;->write([B)V

    .line 83
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 85
    :cond_ab
    new-instance p0, Lcom/codearts/xhx/TraeProvider$Resp;

    invoke-direct {p0}, Lcom/codearts/xhx/TraeProvider$Resp;-><init>()V

    .line 86
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    iput p3, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    .line 87
    iget p3, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 p4, 0x190

    if-lt p3, p4, :cond_c1

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_c5

    :cond_c1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    .line 88
    :goto_c5
    if-eqz p3, :cond_e9

    .line 89
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 90
    const/16 p5, 0x1000

    new-array p5, p5, [B

    .line 92
    :goto_d0
    invoke-virtual {p3, p5}, Ljava/io/InputStream;->read([B)I

    move-result p6

    if-lez p6, :cond_db

    const/4 v1, 0x0

    invoke-virtual {p4, p5, v1, p6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d0

    .line 93
    :cond_db
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 94
    new-instance p3, Ljava/lang/String;

    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p4

    invoke-direct {p3, p4, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p3, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;
    :try_end_e9
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_e9} :catch_f3
    .catchall {:try_start_87 .. :try_end_e9} :catchall_f0

    .line 96
    :cond_e9
    nop

    .line 100
    if-eqz p1, :cond_ef

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 96
    :cond_ef
    return-object p0

    .line 100
    :catchall_f0
    move-exception p0

    move-object v0, p1

    goto :goto_f6

    .line 97
    :catch_f3
    move-exception p0

    goto :goto_fe

    .line 100
    :catchall_f5
    move-exception p0

    :goto_f6
    if-eqz v0, :cond_fb

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 101
    :cond_fb
    throw p0

    .line 97
    :catch_fc
    move-exception p0

    move-object p1, v0

    .line 98
    :goto_fe
    nop

    .line 100
    if-eqz p1, :cond_104

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 98
    :cond_104
    return-object v0
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 18

    .line 234
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 235
    const-string v1, "\u767b\u5f55\u6001\u5df2\u5931\u6548\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    const-string v2, "invalid"

    const-string v3, "fail"

    if-nez v0, :cond_20

    .line 236
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->hasLogin(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    move-object v2, v3

    .line 237
    :cond_13
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->hasLogin(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v1, "\u7b7e\u5230\u72b6\u6001\u63a5\u53e3\u4e0d\u53ef\u7528"

    :cond_1b
    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 236
    return-object v0

    .line 239
    :cond_20
    const-string v4, "checkedIn"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v7, "\u4eca\u65e5\u5df2\u7b7e\u5230"

    const-string v8, "already"

    if-eqz v6, :cond_32

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 240
    :cond_32
    const-string v6, "enable"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_41

    const-string v0, "\u7b7e\u5230\u672a\u5f00\u653e\uff08\u7ad9\u70b9\u4fa7\uff09"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 242
    :cond_41
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->getToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 243
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_59

    .line 244
    const-string v0, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/claim"

    const-string v6, "{\"req_source\":1}"

    const-string v9, "POST"

    move-object/from16 v12, p0

    invoke-static {v9, v0, v12, v6}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v0

    move-object v6, v0

    goto :goto_7d

    .line 245
    :cond_59
    move-object/from16 v12, p0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cloud-IDE-JWT "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    const-string v10, "POST"

    const-string v11, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/claim"

    const-string v13, "{\"req_source\":1}"

    const-string v14, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) TRAE-SOLO-CN/0.1.69 Chrome/120.0.6099.291 Electron/28.2.10 Safari/537.36"

    invoke-static/range {v10 .. v16}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v0

    move-object v6, v0

    .line 247
    :goto_7d
    if-nez v6, :cond_86

    const-string v0, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 248
    :cond_86
    iget v0, v6, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v9, 0x191

    if-eq v0, v9, :cond_17c

    iget v0, v6, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v9, 0x193

    if-ne v0, v9, :cond_94

    goto/16 :goto_17c

    .line 251
    :cond_94
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 252
    move v1, v5

    :goto_99
    const/4 v2, 0x2

    if-ge v1, v2, :cond_b2

    if-eqz v0, :cond_a4

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_b2

    .line 253
    :cond_a4
    const-wide/16 v9, 0x4b0

    :try_start_a6
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_a9} :catch_aa

    goto :goto_ab

    :catch_aa
    move-exception v0

    .line 254
    :goto_ab
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/TraeProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 252
    add-int/lit8 v1, v1, 0x1

    goto :goto_99

    .line 256
    :cond_b2
    if-eqz v0, :cond_e6

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_e6

    .line 257
    const-string v1, "credits"

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "extraCredits"

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v1, v0

    .line 258
    if-lez v1, :cond_dd

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b7e\u5230\u6210\u529f\uff0c+"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_df

    :cond_dd
    const-string v0, "\u7b7e\u5230\u6210\u529f"

    :goto_df
    const-string v1, "success"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 260
    :cond_e6
    iget-object v0, v6, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_ee

    move-object v0, v1

    goto :goto_f0

    :cond_ee
    iget-object v0, v6, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    .line 261
    :goto_f0
    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_177

    const-string v2, "9095"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_177

    const-string v2, "\u5df2\u7b7e\u5230"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_107

    goto :goto_177

    .line 264
    :cond_107
    const-string v2, "9004"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_116

    .line 265
    const-string v0, "\u7ad9\u70b9\u62d2\u7edd\u7b7e\u5230\uff089004\uff09\uff0c\u8bf7\u5230\u5b98\u7f51\u624b\u52a8\u7b7e\u5230"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 267
    :cond_116
    const-string v2, "9074"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_125

    .line 268
    const-string v0, "\u7ad9\u70b9\u62d2\u7edd\u8be5\u8bbe\u5907\uff089074\uff09\uff0c\u4eca\u65e5\u4e0d\u518d\u91cd\u8bd5"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 270
    :cond_125
    const/16 v2, 0xa

    const/16 v4, 0x20

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 271
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x8c

    if-le v2, v4, :cond_139

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 272
    :cond_139
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u672a\u7b7e\u4e0a\uff08HTTP "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v6, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\uff09"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_157

    goto :goto_16a

    :cond_157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_16a
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 262
    :cond_177
    :goto_177
    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 248
    :cond_17c
    :goto_17c
    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 13

    .line 196
    const-string v0, "credits"

    const-string v1, "enable"

    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->getToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 197
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    .line 198
    const-string v3, "GET"

    const-string v5, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/status"

    invoke-static {v3, v5, p0, v4}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    goto :goto_39

    .line 199
    :cond_18
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cloud-IDE-JWT "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    const-string v5, "POST"

    const-string v6, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/status"

    const-string v8, "{\"req_source\":1}"

    const-string v9, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) TRAE-SOLO-CN/0.1.69 Chrome/120.0.6099.291 Electron/28.2.10 Safari/537.36"

    move-object v7, p0

    invoke-static/range {v5 .. v11}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    .line 201
    :goto_39
    if-eqz p0, :cond_90

    iget v3, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v5, 0xc8

    if-ne v3, v5, :cond_90

    iget-object v3, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v3, :cond_46

    goto :goto_90

    .line 203
    :cond_46
    :try_start_46
    new-instance v3, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 204
    const-string p0, "code"

    const/4 v5, -0x1

    invoke-virtual {v3, p0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_57

    return-object v4

    .line 205
    :cond_57
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 206
    const-string v5, "checkedIn"

    const-string v6, "checked_in"

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 207
    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {p0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 208
    invoke-virtual {v3, v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 209
    const-string v0, "extraCredits"

    const-string v1, "extra_credits"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 210
    const-string v0, "hasToken"

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8a

    const/4 v7, 0x1

    :cond_8a
    invoke-virtual {p0, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_8d} :catch_8e

    .line 211
    return-object p0

    .line 212
    :catch_8e
    move-exception v0

    .line 213
    return-object v4

    .line 201
    :cond_90
    :goto_90
    return-object v4
.end method

.method static deviceId(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 107
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "trae-cn-device\u0000"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p0, :cond_f

    const-string p0, ""

    :cond_f
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u0000trae"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 108
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 109
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    const/4 v1, 0x0

    :goto_33
    const/16 v2, 0x10

    if-ge v1, v2, :cond_4d

    const-string v2, "%02x"

    aget-byte v3, p0, v1

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 112
    :cond_4d
    new-instance p0, Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 113
    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "100000000000000"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    .line 114
    new-instance v1, Ljava/math/BigInteger;

    const-string v2, "900000000000000"

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_70} :catch_71

    return-object p0

    .line 116
    :catch_71
    move-exception p0

    .line 117
    const-string p0, "100000000000001"

    return-object p0
.end method

.method public static diag(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .line 405
    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->getToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 406
    const-string v1, "https://api.trae.cn/cloudide/api/v3/trae/CheckLogin"

    const-string v2, "{}"

    const-string v3, "POST"

    invoke-static {v3, v1, p0, v2}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v1

    .line 407
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "GET"

    if-eqz v2, :cond_1f

    .line 408
    const-string v2, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/status"

    invoke-static {v4, v2, p0, v3}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v2

    move-object v7, p0

    goto :goto_40

    .line 409
    :cond_1f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cloud-IDE-JWT "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    const-string v5, "POST"

    const-string v6, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/status"

    const-string v8, "{\"req_source\":1}"

    const-string v9, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) TRAE-SOLO-CN/0.1.69 Chrome/120.0.6099.291 Electron/28.2.10 Safari/537.36"

    move-object v7, p0

    invoke-static/range {v5 .. v11}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v2

    .line 411
    :goto_40
    const-string p0, "https://api.trae.cn/trae/api/v2/pay/user_current_entitlement_list"

    invoke-static {v4, p0, v7, v3}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    .line 412
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "token="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5a

    const-string v0, "\u7a7a"

    goto :goto_5c

    :cond_5a
    const-string v0, "\u6709"

    :goto_5c
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " | login="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/codearts/xhx/TraeProvider;->fmt(Lcom/codearts/xhx/TraeProvider$Resp;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 413
    invoke-static {v2}, Lcom/codearts/xhx/TraeProvider;->fmt(Lcom/codearts/xhx/TraeProvider$Resp;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | packs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->fmt(Lcom/codearts/xhx/TraeProvider$Resp;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 412
    return-object p0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 341
    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->packs(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->expiryItems(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static expiryItems(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 15

    .line 346
    const-string v0, "expire"

    const-string v1, "name"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 347
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    .line 348
    const/4 v5, 0x0

    :goto_11
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_58

    .line 349
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 350
    if-nez v6, :cond_1e

    goto :goto_55

    .line 351
    :cond_1e
    const-string v7, "expireSec"

    const-wide/16 v8, 0x0

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 352
    const-string v7, "points"

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 353
    cmp-long v10, v10, v3

    if-lez v10, :cond_55

    cmp-long v8, v12, v8

    if-gtz v8, :cond_35

    goto :goto_55

    .line 355
    :cond_35
    :try_start_35
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 356
    const-string v9, "\u79ef\u5206\u5305"

    invoke-virtual {v6, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 357
    invoke-virtual {v8, v7, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 358
    const-string v7, ""

    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 359
    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_52} :catch_53

    goto :goto_54

    .line 360
    :catch_53
    move-exception v6

    :goto_54
    nop

    .line 348
    :cond_55
    :goto_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 362
    :cond_58
    return-object v2
.end method

.method private static varargs firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 187
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    const-string v2, ""

    if-ge v1, v0, :cond_20

    aget-object v3, p1, v1

    .line 188
    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 189
    if-eqz v2, :cond_1d

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1d

    const-string v3, "null"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    return-object v2

    .line 187
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 191
    :cond_20
    return-object v2
.end method

.method private static fmt(Lcom/codearts/xhx/TraeProvider$Resp;)Ljava/lang/String;
    .registers 4

    .line 417
    if-nez p0, :cond_5

    const-string p0, "null"

    return-object p0

    .line 418
    :cond_5
    iget-object v0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, ""

    goto :goto_1c

    :cond_c
    iget-object v0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 419
    :goto_1c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x96

    if-le v1, v2, :cond_29

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 420
    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 123
    const-string v0, "https://api.trae.cn/cloudide/api/v3/common/GetUserToken"

    const-string v1, "{}"

    const-string v2, "POST"

    invoke-static {v2, v0, p0, v1}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    .line 124
    const-string v0, ""

    if-eqz p0, :cond_33

    iget v1, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_33

    iget-object v1, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_19

    goto :goto_33

    .line 126
    :cond_19
    :try_start_19
    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "Result"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 127
    if-nez p0, :cond_29

    :goto_28
    goto :goto_30

    :cond_29
    const-string v1, "Token"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_2f} :catch_31

    goto :goto_28

    :goto_30
    return-object v0

    .line 128
    :catch_31
    move-exception p0

    .line 129
    return-object v0

    .line 124
    :cond_33
    :goto_33
    return-object v0
.end method

.method public static hasLogin(Ljava/lang/String;)Z
    .registers 3

    .line 135
    const/4 v0, 0x0

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_24

    .line 136
    :cond_a
    const-string v1, "sessionid="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string v1, "sid_tt="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string v1, "sid_guard="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_23

    :cond_22
    const/4 v0, 0x1

    :cond_23
    return v0

    .line 135
    :cond_24
    :goto_24
    return v0
.end method

.method static packs(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 21

    .line 277
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 278
    const-string v0, "GET"

    const-string v2, "https://api.trae.cn/trae/api/v2/pay/user_current_entitlement_list"

    const/4 v3, 0x0

    move-object/from16 v4, p0

    invoke-static {v0, v2, v4, v3}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v0

    .line 279
    if-eqz v0, :cond_f7

    iget v2, v0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v4, 0xc8

    if-ne v2, v4, :cond_f7

    iget-object v2, v0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_1e

    goto/16 :goto_f7

    .line 281
    :cond_1e
    :try_start_1e
    new-instance v2, Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 282
    const-string v0, "user_entitlement_pack_list"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 283
    if-nez v0, :cond_2e

    return-object v1

    .line 284
    :cond_2e
    const/4 v2, 0x0

    move v4, v2

    :goto_30
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_f5

    .line 285
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 286
    if-nez v5, :cond_3e

    goto/16 :goto_ef

    .line 287
    :cond_3e
    const-string v6, "entitlement_base_info"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 288
    if-nez v6, :cond_48

    move-object v7, v3

    goto :goto_4e

    :cond_48
    const-string v7, "quota"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 289
    :goto_4e
    if-nez v6, :cond_52

    move-object v8, v3

    goto :goto_58

    :cond_52
    const-string v8, "product_extra"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 290
    :goto_58
    if-nez v8, :cond_5c

    move-object v8, v3

    goto :goto_62

    :cond_5c
    const-string v9, "package_extra"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_62} :catch_f4

    .line 291
    :goto_62
    const-string v9, ""

    if-nez v8, :cond_68

    move-object v8, v9

    goto :goto_6e

    :cond_68
    :try_start_68
    const-string v10, "package_name"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 292
    :goto_6e
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_7c

    const-string v8, "display_desc"

    const-string v10, "\u79ef\u5206\u5305"

    invoke-virtual {v5, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 293
    :cond_7c
    const-wide/16 v10, 0x0

    if-nez v7, :cond_82

    move-wide v12, v10

    goto :goto_88

    :cond_82
    const-string v12, "credits_limit"

    invoke-virtual {v7, v12, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 294
    :goto_88
    if-nez v6, :cond_8c

    move-wide v14, v10

    goto :goto_92

    :cond_8c
    const-string v7, "start_time"

    invoke-virtual {v6, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 295
    :goto_92
    const-string v7, "expire_time"

    if-nez v6, :cond_99

    move-wide/from16 v18, v10

    goto :goto_a3

    :cond_99
    const-string v3, "end_time"

    invoke-virtual {v6, v3, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    move-wide/from16 v18, v10

    move-wide/from16 v10, v16

    :goto_a3
    invoke-virtual {v5, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 296
    if-nez v6, :cond_ab

    move v3, v2

    goto :goto_b1

    :cond_ab
    const-string v3, "ent_status"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 297
    :goto_b1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 298
    const-string v6, "name"

    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 299
    const-string v6, "points"

    invoke-virtual {v5, v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 300
    const-string v6, "remaining"

    const/4 v7, -0x1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 301
    const-string v6, "grant"

    cmp-long v7, v14, v18

    if-lez v7, :cond_d1

    invoke-static {v14, v15}, Lcom/codearts/xhx/TraeProvider;->ts(J)Ljava/lang/String;

    move-result-object v7

    goto :goto_d2

    :cond_d1
    move-object v7, v9

    :goto_d2
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 302
    const-string v6, "expire"

    cmp-long v7, v10, v18

    if-lez v7, :cond_df

    invoke-static {v10, v11}, Lcom/codearts/xhx/TraeProvider;->ts(J)Ljava/lang/String;

    move-result-object v9

    :cond_df
    invoke-virtual {v5, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 303
    const-string v6, "expireSec"

    invoke-virtual {v5, v6, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 304
    const-string v6, "status"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 305
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_ef
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_ef} :catch_f4

    .line 284
    :goto_ef
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x0

    goto/16 :goto_30

    .line 307
    :catch_f4
    move-exception v0

    :cond_f5
    nop

    .line 308
    return-object v1

    .line 279
    :cond_f7
    :goto_f7
    return-object v1
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 140
    const-string v0, "https://api.trae.cn/cloudide/api/v3/trae/CheckLogin"

    const-string v1, "{}"

    const-string v2, "POST"

    invoke-static {v2, v0, p0, v1}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object v0

    .line 141
    const/4 v1, 0x0

    if-eqz v0, :cond_ae

    iget v2, v0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_ae

    iget-object v2, v0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_19

    goto/16 :goto_ae

    .line 143
    :cond_19
    :try_start_19
    new-instance v2, Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 144
    const-string v0, "Result"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 145
    if-nez v0, :cond_29

    return-object v1

    .line 146
    :cond_29
    const-string v2, "IsLogin"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_33

    return-object v1

    .line 147
    :cond_33
    const-string v2, "UserID"

    const-string v4, ""

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 148
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_ab

    const-string v4, "0"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4a

    goto :goto_ab

    .line 149
    :cond_4a
    const-string v4, "ScreenName"

    const-string v5, "NickName"

    const-string v6, "UserName"

    const-string v7, "Email"

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/codearts/xhx/TraeProvider;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 150
    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->userInfo(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 151
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_72

    aget-object v0, p0, v3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_70

    aget-object v0, p0, v5

    goto :goto_72

    :cond_70
    aget-object v0, p0, v3

    .line 153
    :cond_72
    :goto_72
    aget-object v3, p0, v5

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a6

    aget-object v3, p0, v5

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a6

    .line 154
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8c

    aget-object p0, p0, v5

    :goto_8a
    move-object v0, p0

    goto :goto_a6

    :cond_8c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object p0, p0, v5

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_8a

    .line 156
    :cond_a6
    :goto_a6
    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_aa} :catch_ac

    return-object p0

    .line 148
    :cond_ab
    :goto_ab
    return-object v1

    .line 157
    :catch_ac
    move-exception p0

    .line 158
    return-object v1

    .line 141
    :cond_ae
    :goto_ae
    return-object v1
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 219
    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 220
    if-eqz v0, :cond_9

    const-string p0, "ok"

    return-object p0

    .line 221
    :cond_9
    invoke-static {p0}, Lcom/codearts/xhx/TraeProvider;->hasLogin(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_12

    return-object v1

    .line 222
    :cond_12
    const-string v0, "https://api.trae.cn/trae/api/v2/ug/checkin_credits/status"

    const/4 v2, 0x0

    const-string v3, "GET"

    invoke-static {v3, v0, p0, v2}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    .line 223
    const-string v0, "error"

    if-nez p0, :cond_20

    return-object v0

    .line 224
    :cond_20
    iget v2, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v3, 0x191

    if-eq v2, v3, :cond_4a

    iget v2, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v3, 0x193

    if-ne v2, v3, :cond_2d

    goto :goto_4a

    .line 226
    :cond_2d
    :try_start_2d
    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v3, :cond_36

    const-string p0, "{}"

    goto :goto_38

    :cond_36
    iget-object p0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    :goto_38
    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "code"

    const/4 v3, -0x1

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_42} :catch_47

    .line 227
    const/16 v2, 0x3e9

    if-ne p0, v2, :cond_48

    return-object v1

    .line 228
    :catch_47
    move-exception p0

    :cond_48
    nop

    .line 229
    return-object v0

    .line 224
    :cond_4a
    :goto_4a
    return-object v1
.end method

.method private static ts(J)Ljava/lang/String;
    .registers 6

    .line 313
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    const-wide/16 v2, 0x3e8

    mul-long/2addr p0, v2

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    .line 314
    :catch_16
    move-exception p0

    .line 315
    const-string p0, ""

    return-object p0
.end method

.method public static userInfo(Ljava/lang/String;)[Ljava/lang/String;
    .registers 11

    .line 164
    const-string v0, "Mobile"

    const-string v1, "Phone"

    const-string v2, "Email"

    const-string v3, "Name"

    const-string v4, "UserName"

    const-string v5, "NickName"

    const-string v6, "https://api.trae.cn/cloudide/api/v3/trae/GetUserInfo"

    const-string v7, "{}"

    const-string v8, "POST"

    invoke-static {v8, v6, p0, v7}, Lcom/codearts/xhx/TraeProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TraeProvider$Resp;

    move-result-object p0

    .line 165
    const-string v6, ""

    if-eqz p0, :cond_83

    iget v7, p0, Lcom/codearts/xhx/TraeProvider$Resp;->status:I

    const/16 v8, 0xc8

    if-ne v7, v8, :cond_83

    iget-object v7, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    if-nez v7, :cond_25

    goto :goto_83

    .line 167
    :cond_25
    :try_start_25
    new-instance v7, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TraeProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v7, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 168
    const-string p0, "Data"

    invoke-virtual {v7, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 169
    if-nez p0, :cond_3a

    const-string p0, "Result"

    invoke-virtual {v7, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 170
    :cond_3a
    if-nez p0, :cond_3d

    goto :goto_3e

    :cond_3d
    move-object v7, p0

    .line 171
    :goto_3e
    const-string p0, "ScreenName"

    filled-new-array {p0, v5, v4, v3, v2}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lcom/codearts/xhx/TraeProvider;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 172
    const-string v8, "NonPlainTextMobile"

    const-string v9, "PhoneNumber"

    filled-new-array {v8, v1, v0, v9}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/codearts/xhx/TraeProvider;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 173
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_78

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_78

    .line 174
    const-string v9, "UserInfo"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 175
    if-eqz v7, :cond_78

    .line 176
    filled-new-array {v5, v4, v3, v2}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lcom/codearts/xhx/TraeProvider;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 177
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/codearts/xhx/TraeProvider;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 180
    :cond_78
    filled-new-array {p0, v8}, [Ljava/lang/String;

    move-result-object p0
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_7c} :catch_7d

    return-object p0

    .line 181
    :catch_7d
    move-exception p0

    .line 182
    filled-new-array {v6, v6}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 165
    :cond_83
    :goto_83
    filled-new-array {v6, v6}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
