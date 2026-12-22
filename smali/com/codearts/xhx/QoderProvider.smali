.class public final Lcom/codearts/xhx/QoderProvider;
.super Ljava/lang/Object;
.source "QoderProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/QoderProvider$Resp;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "https://openapi.qoder.com.cn"

.field public static final ID:Ljava/lang/String; = "qoder"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://qoder.com.cn"

.field public static final NAME:Ljava/lang/String; = "Qoder"

.field private static final P_CAMPAIGNS:Ljava/lang/String; = "/sash/api/v1/me/campaigns?clientType=10"

.field private static final P_CLAIM:Ljava/lang/String; = "/sash/api/v1/me/campaigns/%s/claim"

.field private static final P_REFRESH:Ljava/lang/String; = "/api/v1/deviceToken/refresh"

.field private static final P_USAGE:Ljava/lang/String; = "/api/v1/me/usage"

.field private static final RENEWED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SOURCE:Ljava/lang/String; = "\u7c98\u8d34\u51ed\u636e"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

.field public static volatile lastDiag:Ljava/lang/String;

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    const-string v0, ""

    sput-object v0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 62
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/QoderProvider;->RENEWED:Ljava/util/Map;

    .line 61
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static authed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;
    .registers 11

    .line 185
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->RENEWED:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 186
    nop

    .line 187
    nop

    .line 188
    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_1d

    .line 189
    aget-object v3, v0, v1

    .line 190
    const/4 v4, 0x1

    aget-object v5, v0, v4

    if-nez v5, :cond_17

    goto :goto_1a

    :cond_17
    aget-object v0, v0, v4

    move-object v2, v0

    :goto_1a
    move-object v0, v2

    move-object v2, v3

    goto :goto_33

    .line 191
    :cond_1d
    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->isRefresh(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 192
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 194
    :cond_28
    if-nez p1, :cond_2c

    move-object v0, v2

    goto :goto_30

    :cond_2c
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_30
    move-object v6, v2

    move-object v2, v0

    move-object v0, v6

    .line 196
    :goto_33
    invoke-static {p0, v2, p2, p3}, Lcom/codearts/xhx/QoderProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;

    move-result-object v2

    .line 197
    iget v3, v2, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v4, 0x191

    if-eq v3, v4, :cond_43

    iget v3, v2, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v4, 0x193

    if-ne v3, v4, :cond_55

    :cond_43
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_55

    .line 198
    invoke-static {v0, p1}, Lcom/codearts/xhx/QoderProvider;->doRefresh(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 199
    if-eqz p1, :cond_55

    aget-object p1, p1, v1

    invoke-static {p0, p1, p2, p3}, Lcom/codearts/xhx/QoderProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;

    move-result-object v2

    .line 201
    :cond_55
    return-object v2
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 3

    .line 320
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->usageDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 321
    const/4 v0, -0x1

    if-nez p0, :cond_8

    return v0

    .line 322
    :cond_8
    const-string v1, "total"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 17

    .line 327
    const-string v0, "source"

    const-string v1, "expire"

    const-string v2, "grant"

    const-string v3, "total"

    const-string v4, "used"

    const-string v5, "points"

    const-string v6, "plan"

    const-string v7, "name"

    const-string v8, "package"

    const-string v9, "kind"

    const-string v10, ""

    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    .line 328
    invoke-static/range {p0 .. p0}, Lcom/codearts/xhx/QoderProvider;->usageDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 329
    if-nez v12, :cond_22

    return-object v11

    .line 331
    :cond_22
    :try_start_22
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 332
    invoke-virtual {v13, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 333
    invoke-virtual {v12, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_37

    const-string v6, "\u8ba1\u5212\u5185\u989d\u5ea6"

    goto :goto_4e

    :cond_37
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v14, " \u00b7 \u8ba1\u5212\u5185\u989d\u5ea6"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_4e
    invoke-virtual {v13, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 334
    const-string v6, "user"

    const/4 v14, 0x0

    invoke-virtual {v12, v6, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v13, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 335
    invoke-virtual {v13, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 336
    const-string v6, "user_total"

    invoke-virtual {v12, v6, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v13, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 337
    invoke-virtual {v13, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 338
    const-string v6, "expireMs"

    const-wide/16 v14, 0x0

    invoke-virtual {v12, v6, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    invoke-static {v14, v15}, Lcom/codearts/xhx/QoderProvider;->fmtMs(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 339
    const-string v6, "Qoder \u8ba2\u9605\u989d\u5ea6"

    invoke-virtual {v13, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 340
    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 341
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 342
    invoke-virtual {v6, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 343
    const-string v8, "\u7b7e\u5230/\u52a0\u6cb9\u5305\u989d\u5ea6"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    const-string v7, "addon"

    const/4 v8, 0x0

    invoke-virtual {v12, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 345
    invoke-virtual {v6, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 346
    const-string v4, "addon_total"

    invoke-virtual {v12, v4, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 347
    invoke-virtual {v6, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 348
    invoke-virtual {v6, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 349
    const-string v1, "Qoder \u52a0\u6cb9\u5305"

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 350
    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_b2} :catch_b3

    .line 352
    goto :goto_b4

    .line 351
    :catch_b3
    move-exception v0

    .line 353
    :goto_b4
    return-object v11
.end method

.method private static bodyHasError(Lorg/json/JSONObject;)Z
    .registers 4

    .line 475
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 476
    :cond_4
    const-string v1, "error"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 477
    if-eqz p0, :cond_25

    const-string v1, "null"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    const-string v1, ""

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    const/4 v0, 0x1

    :cond_25
    return v0
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;
    .registers 10

    .line 101
    const-string v0, "application/json"

    .line 102
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 104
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
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_14} :catch_d4
    .catchall {:try_start_7 .. :try_end_14} :catchall_d2

    .line 105
    const/16 v3, 0x3a98

    :try_start_16
    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 106
    const/16 v3, 0x4e20

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 107
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 108
    if-eqz p1, :cond_41

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_41

    const-string v3, "Authorization"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bearer "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    :cond_41
    const-string p1, "Cosy-ClientType"

    const-string v3, "10"

    invoke-virtual {p0, p1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string p1, "Cosy-Version"

    const-string v3, "0.3.3"

    invoke-virtual {p0, p1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string p1, "Cosy-MachineOS"

    const-string v3, "windows"

    invoke-virtual {p0, p1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    const-string p1, "User-Agent"

    const-string v3, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    invoke-virtual {p0, p1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string p1, "Accept"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    const-string p1, "POST"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_89

    .line 115
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 116
    const-string p1, "Content-Type"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    if-nez p3, :cond_76

    const-string p3, "{}"

    :cond_76
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 118
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 119
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 120
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 121
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 123
    :cond_89
    new-instance p1, Lcom/codearts/xhx/QoderProvider$Resp;

    invoke-direct {p1, v2}, Lcom/codearts/xhx/QoderProvider$Resp;-><init>(Lcom/codearts/xhx/QoderProvider$1;)V

    .line 124
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    iput p2, p1, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    .line 125
    iget p2, p1, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 p3, 0x190

    if-lt p2, p3, :cond_9f

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_a3

    :cond_9f
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 126
    :goto_a3
    if-eqz p2, :cond_c9

    .line 127
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 128
    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 130
    :goto_ae
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_b9

    const/4 v4, 0x0

    invoke-virtual {p3, v0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_ae

    .line 131
    :cond_b9
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 132
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p3, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object p2, p1, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_c9} :catch_d0
    .catchall {:try_start_16 .. :try_end_c9} :catchall_f1

    .line 134
    :cond_c9
    nop

    .line 142
    if-eqz p0, :cond_cf

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 134
    :cond_cf
    return-object p1

    .line 135
    :catch_d0
    move-exception p1

    goto :goto_d6

    .line 142
    :catchall_d2
    move-exception p1

    goto :goto_f3

    .line 135
    :catch_d4
    move-exception p1

    move-object p0, v2

    .line 136
    :goto_d6
    :try_start_d6
    new-instance p2, Lcom/codearts/xhx/QoderProvider$Resp;

    invoke-direct {p2, v2}, Lcom/codearts/xhx/QoderProvider$Resp;-><init>(Lcom/codearts/xhx/QoderProvider$1;)V

    .line 137
    iput-boolean v1, p2, Lcom/codearts/xhx/QoderProvider$Resp;->network:Z

    .line 138
    const/4 p3, -0x1

    iput p3, p2, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    .line 139
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;
    :try_end_ea
    .catchall {:try_start_d6 .. :try_end_ea} :catchall_f1

    .line 140
    nop

    .line 142
    if-eqz p0, :cond_f0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 140
    :cond_f0
    return-object p2

    .line 142
    :catchall_f1
    move-exception p1

    move-object v2, p0

    :goto_f3
    if-eqz v2, :cond_f8

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 143
    :cond_f8
    throw p1
.end method

.method private static campaignsDoc(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 205
    const-string v0, "https://openapi.qoder.com.cn/sash/api/v1/me/campaigns?clientType=10"

    const-string v1, "GET"

    const/4 v2, 0x0

    invoke-static {v0, p0, v1, v2}, Lcom/codearts/xhx/QoderProvider;->authed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;

    move-result-object p0

    .line 206
    iget-boolean v0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->network:Z

    if-nez v0, :cond_37

    iget v0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_37

    iget-object v0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_18

    goto :goto_37

    .line 211
    :cond_18
    :try_start_18
    iget-object p0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 212
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 213
    const-string p0, "campaigns \u975e JSON"

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 214
    return-object v2

    .line 216
    :cond_2b
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_30} :catch_31

    return-object v0

    .line 217
    :catch_31
    move-exception p0

    .line 218
    const-string p0, "campaigns \u89e3\u6790\u5931\u8d25"

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 219
    return-object v2

    .line 207
    :cond_37
    :goto_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "campaigns HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 208
    return-object v2
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 17

    .line 389
    move-object/from16 v1, p0

    invoke-static {v1}, Lcom/codearts/xhx/QoderProvider;->hasLogin(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "invalid"

    if-nez v0, :cond_11

    .line 390
    const-string v0, "\u7f3a\u5c11 Qoder \u51ed\u636e\uff1a\u8bf7\u7c98\u8d34 drt- \u5f00\u5934\u7684 refreshToken\uff08\u53ef\u81ea\u52a8\u7eed\u671f\uff09"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 392
    :cond_11
    invoke-static {v1}, Lcom/codearts/xhx/QoderProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, "already"

    if-nez v3, :cond_22

    .line 394
    filled-new-array {v4, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 396
    :cond_22
    invoke-static {v1}, Lcom/codearts/xhx/QoderProvider;->campaignsDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 397
    const-string v3, "fail"

    const-string v5, ""

    const/4 v7, 0x0

    if-nez v0, :cond_5d

    .line 398
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    if-nez v0, :cond_32

    goto :goto_34

    :cond_32
    sget-object v5, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 399
    :goto_34
    const-string v0, "campaigns HTTP 401"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4f

    const-string v0, "campaigns HTTP 403"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 400
    const-string v0, "refresh"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    goto :goto_4f

    :cond_4d
    move v6, v7

    goto :goto_50

    :cond_4f
    :goto_4f
    const/4 v6, 0x1

    .line 401
    :goto_50
    if-eqz v6, :cond_53

    goto :goto_54

    :cond_53
    move-object v2, v3

    :goto_54
    if-eqz v6, :cond_58

    const-string v5, "\u51ed\u636e\u5df2\u5931\u6548\u4e14\u7eed\u671f\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u7c98\u8d34 drt-"

    :cond_58
    filled-new-array {v2, v5}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 403
    :cond_5d
    const-string v2, "campaigns"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 404
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 405
    if-eqz v0, :cond_8c

    .line 406
    move v8, v7

    :goto_6b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_8c

    .line 407
    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 408
    if-nez v9, :cond_78

    goto :goto_89

    .line 409
    :cond_78
    const-string v10, "actionType"

    invoke-virtual {v9, v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "CLAIM_BENEFIT"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_89

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 406
    :cond_89
    :goto_89
    add-int/lit8 v8, v8, 0x1

    goto :goto_6b

    .line 412
    :cond_8c
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 413
    move v0, v7

    :goto_92
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v0, v9, :cond_b2

    .line 414
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 415
    if-eqz v9, :cond_af

    const-string v10, "claimStatus"

    invoke-virtual {v9, v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "CLAIMABLE"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_af

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 413
    :cond_af
    add-int/lit8 v0, v0, 0x1

    goto :goto_92

    .line 417
    :cond_b2
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_cf

    .line 418
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_c1

    .line 419
    const-string v0, "\u5f53\u524d\u6ca1\u6709\u53ef\u9886\u53d6\u7684\u79ef\u5206\u6d3b\u52a8\uff08\u6d3b\u52a8\u672a\u5f00\u7a97\u6216\u5df2\u7ed3\u675f\uff09"

    goto :goto_c3

    .line 420
    :cond_c1
    const-string v0, "\u4eca\u65e5\u5df2\u9886\u53d6\uff08\u6bcf\u65e5 10:00 \u5237\u65b0\uff09"

    .line 421
    :goto_c3
    invoke-static {v1}, Lcom/codearts/xhx/QoderProvider;->balance(Ljava/lang/String;)I

    move-result v2

    .line 422
    invoke-static {v1, v0, v2}, Lcom/codearts/xhx/QoderProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 423
    filled-new-array {v4, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 425
    :cond_cf
    nop

    .line 426
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 427
    move v4, v7

    move v9, v4

    :goto_d7
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v4, v0, :cond_1ba

    .line 428
    invoke-virtual {v8, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 429
    if-nez v10, :cond_e5

    goto/16 :goto_1b6

    .line 430
    :cond_e5
    const-string v0, "campaignId"

    invoke-virtual {v10, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 431
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_f3

    goto/16 :goto_1b6

    .line 432
    :cond_f3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://openapi.qoder.com.cn"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/sash/api/v1/me/campaigns/%s/claim"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v12, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "POST"

    const-string v12, "{}"

    invoke-static {v0, v1, v11, v12}, Lcom/codearts/xhx/QoderProvider;->authed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;

    move-result-object v11

    .line 433
    iget-boolean v0, v11, Lcom/codearts/xhx/QoderProvider$Resp;->network:Z

    const-string v13, "\uff1b"

    if-eqz v0, :cond_12e

    .line 434
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_127

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    :cond_127
    const-string v0, "\u7f51\u7edc\u9519\u8bef"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 436
    goto/16 :goto_1b6

    .line 438
    :cond_12e
    nop

    .line 439
    nop

    .line 441
    const/4 v15, -0x1

    :try_start_131
    new-instance v6, Lorg/json/JSONObject;

    iget-object v0, v11, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_138

    goto :goto_13e

    :cond_138
    iget-object v0, v11, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    :goto_13e
    invoke-direct {v6, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_141
    .catch Ljava/lang/Exception; {:try_start_131 .. :try_end_141} :catch_14a

    .line 442
    :try_start_141
    const-string v0, "code"

    invoke-virtual {v6, v0, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_147
    .catch Ljava/lang/Exception; {:try_start_141 .. :try_end_147} :catch_148

    .line 444
    goto :goto_14d

    .line 443
    :catch_148
    move-exception v0

    goto :goto_14c

    :catch_14a
    move-exception v0

    const/4 v6, 0x0

    :goto_14c
    move v0, v15

    .line 445
    :goto_14d
    iget v12, v11, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v14, 0xc8

    if-lt v12, v14, :cond_165

    iget v12, v11, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v14, 0x12c

    if-ge v12, v14, :cond_165

    if-eqz v0, :cond_15d

    if-ne v0, v15, :cond_165

    :cond_15d
    invoke-static {v6}, Lcom/codearts/xhx/QoderProvider;->bodyHasError(Lorg/json/JSONObject;)Z

    move-result v12

    if-nez v12, :cond_165

    const/4 v12, 0x1

    goto :goto_166

    :cond_165
    move v12, v7

    .line 446
    :goto_166
    if-eqz v12, :cond_18b

    .line 447
    const-string v0, "benefit"

    if-nez v6, :cond_16e

    const/4 v14, 0x0

    goto :goto_172

    :cond_16e
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 448
    :goto_172
    nop

    .line 449
    const-string v6, "amount"

    if-eqz v14, :cond_17c

    invoke-virtual {v14, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    goto :goto_17d

    :cond_17c
    move v11, v7

    .line 450
    :goto_17d
    if-nez v11, :cond_189

    .line 451
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 452
    if-eqz v0, :cond_189

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 454
    :cond_189
    add-int/2addr v9, v11

    .line 455
    goto :goto_1b6

    .line 456
    :cond_18b
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_194

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    :cond_194
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "HTTP "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v10, v11, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, " code="

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    :goto_1b6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_d7

    .line 460
    :cond_1ba
    invoke-static {v1}, Lcom/codearts/xhx/QoderProvider;->balance(Ljava/lang/String;)I

    move-result v0

    .line 461
    const-string v4, "success"

    if-lez v9, :cond_1e3

    .line 462
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u9886\u53d6 +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Credits\uff08\u6bcf\u65e5 10:00 \u5237\u65b0\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 463
    invoke-static {v1, v2, v0}, Lcom/codearts/xhx/QoderProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 464
    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 466
    :cond_1e3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_1f4

    .line 467
    nop

    .line 468
    const-string v2, "\u9886\u53d6\u5b8c\u6210\uff0c\u4f46\u7ad9\u70b9\u672a\u56de\u62a5\u9762\u989d\uff08\u989d\u5ea6\u53ef\u80fd\u5df2\u5230\u8d26\uff09"

    invoke-static {v1, v2, v0}, Lcom/codearts/xhx/QoderProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 469
    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 471
    :cond_1f4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9886\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 306
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 307
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return-object v1

    .line 309
    :cond_c
    :try_start_c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 310
    const-string v2, "todayDone"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 311
    const-string v2, "streak"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 312
    const-string v2, "points"

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->balance(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_26} :catch_27

    .line 313
    return-object v0

    .line 314
    :catch_27
    move-exception p0

    .line 315
    return-object v1
.end method

.method private static doRefresh(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 148
    const-string v0, ""

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"refresh_token\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://openapi.qoder.com.cn/api/v1/deviceToken/refresh"

    const/4 v3, 0x0

    const-string v4, "POST"

    invoke-static {v2, v3, v4, v1}, Lcom/codearts/xhx/QoderProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;

    move-result-object v1

    .line 150
    iget-boolean v2, v1, Lcom/codearts/xhx/QoderProvider$Resp;->network:Z

    if-nez v2, :cond_86

    iget v2, v1, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v4, 0xc8

    if-lt v2, v4, :cond_86

    iget v2, v1, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v4, 0x12c

    if-ge v2, v4, :cond_86

    iget-object v2, v1, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_39

    goto :goto_86

    .line 155
    :cond_39
    :try_start_39
    new-instance v2, Lorg/json/JSONObject;

    iget-object v1, v1, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 156
    const-string v1, "device_token"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 157
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_56

    const-string v1, "token"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 158
    :cond_56
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 159
    const-string p0, "refresh \u54cd\u5e94\u7f3a\u5c11 device_token"

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 160
    return-object v3

    .line 162
    :cond_61
    const-string v0, "refresh_token"

    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6e

    goto :goto_6f

    :cond_6e
    move-object p0, v0

    .line 164
    :goto_6f
    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object v0

    .line 165
    if-eqz p1, :cond_7f

    .line 166
    sget-object v1, Lcom/codearts/xhx/QoderProvider;->RENEWED:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    const-string v1, "qoder"

    invoke-static {v1, p1, p0}, Lcom/codearts/xhx/RenewContract;->notifyRenewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_7f} :catch_80

    .line 170
    :cond_7f
    return-object v0

    .line 171
    :catch_80
    move-exception p0

    .line 172
    const-string p0, "refresh \u54cd\u5e94\u975e JSON"

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 173
    return-object v3

    .line 151
    :cond_86
    :goto_86
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "refresh HTTP "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v1, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, v1, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 152
    return-object v3
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 9

    .line 365
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 366
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->usageDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 367
    if-nez p0, :cond_c

    return-object v0

    .line 368
    :cond_c
    const-string v1, "expireMs"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 369
    cmp-long v1, v4, v2

    if-gtz v1, :cond_19

    return-object v0

    .line 370
    :cond_19
    const-wide v1, 0x174876e800L

    cmp-long v1, v4, v1

    if-gez v1, :cond_25

    const-wide/16 v1, 0x3e8

    mul-long/2addr v4, v1

    .line 371
    :cond_25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long v1, v4, v1

    const-wide/32 v6, 0x5265c00

    div-long/2addr v1, v6

    .line 372
    const-wide/16 v6, 0x7

    cmp-long v1, v1, v6

    if-lez v1, :cond_36

    return-object v0

    .line 374
    :cond_36
    :try_start_36
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 375
    const-string v2, "name"

    const-string v3, "Qoder \u8ba2\u9605\u989d\u5ea6"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 376
    const-string v2, "points"

    const-string v3, "user"

    const/4 v6, 0x0

    invoke-virtual {p0, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 377
    const-string p0, "expire"

    invoke-static {v4, v5}, Lcom/codearts/xhx/QoderProvider;->fmtMs(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 378
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_5a} :catch_5b

    .line 380
    goto :goto_5c

    .line 379
    :catch_5b
    move-exception p0

    .line 381
    :goto_5c
    return-object v0
.end method

.method private static fmtMs(J)Ljava/lang/String;
    .registers 5

    .line 357
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 358
    :cond_9
    const-wide v0, 0x174876e800L

    cmp-long v0, p0, v0

    if-gez v0, :cond_15

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    .line 359
    :cond_15
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 360
    const-string v1, "Asia/Shanghai"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 361
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hasLogin(Ljava/lang/String;)Z
    .registers 3

    .line 76
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 77
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 78
    const-string v1, "dt-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "drt-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x14

    if-le p0, v1, :cond_21

    :cond_20
    const/4 v0, 0x1

    :cond_21
    return v0
.end method

.method public static hasSession(Ljava/lang/String;)Z
    .registers 1

    .line 72
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->hasLogin(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static init(Landroid/content/SharedPreferences;)V
    .registers 1

    .line 65
    sput-object p0, Lcom/codearts/xhx/QoderProvider;->sp:Landroid/content/SharedPreferences;

    .line 66
    return-void
.end method

.method private static isRefresh(Ljava/lang/String;)Z
    .registers 2

    .line 82
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "drt-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static markDone(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 277
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5

    return-void

    .line 278
    :cond_5
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/codearts/xhx/QoderProvider;->todayBj()Ljava/lang/String;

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

    .line 279
    return-void
.end method

.method private static markKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "qd_done_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 284
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->hasLogin(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 285
    :cond_8
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->campaignsDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 286
    if-nez v0, :cond_f

    return-object v1

    .line 287
    :cond_f
    const-string v1, "uid"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 288
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 289
    :cond_21
    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 178
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 179
    :cond_5
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_20

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_20
    return-object p0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 293
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->hasLogin(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_9

    return-object v1

    .line 294
    :cond_9
    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->campaignsDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 295
    if-nez p0, :cond_35

    .line 296
    sget-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    if-nez p0, :cond_16

    const-string p0, ""

    goto :goto_18

    :cond_16
    sget-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 297
    :goto_18
    const-string v0, "campaigns HTTP 401"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_34

    const-string v0, "campaigns HTTP 403"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 298
    const-string v0, "refresh"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_34

    .line 299
    :cond_31
    const-string p0, "error"

    return-object p0

    .line 298
    :cond_34
    :goto_34
    return-object v1

    .line 301
    :cond_35
    const-string p0, "ok"

    return-object p0
.end method

.method private static todayBj()Ljava/lang/String;
    .registers 3

    .line 258
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 259
    const-string v1, "Asia/Shanghai"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 260
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static todayDone(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 268
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->sp:Landroid/content/SharedPreferences;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 269
    :cond_7
    sget-object v0, Lcom/codearts/xhx/QoderProvider;->sp:Landroid/content/SharedPreferences;

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 270
    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_37

    .line 271
    :cond_1a
    const-string v0, "\\|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 272
    array-length v0, p0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_36

    invoke-static {}, Lcom/codearts/xhx/QoderProvider;->todayBj()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_36

    .line 273
    :cond_32
    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 272
    :cond_36
    :goto_36
    return-object v1

    .line 270
    :cond_37
    :goto_37
    return-object v1
.end method

.method public static uidOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 87
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 88
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-gt v0, v1, :cond_13

    const-string p0, "qoder"

    return-object p0

    .line 89
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "q"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static usageDoc(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 13

    .line 225
    const-string v0, "total"

    const-string v1, "https://openapi.qoder.com.cn/api/v1/me/usage"

    const-string v2, "GET"

    const/4 v3, 0x0

    invoke-static {v1, p0, v2, v3}, Lcom/codearts/xhx/QoderProvider;->authed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/QoderProvider$Resp;

    move-result-object p0

    .line 226
    iget-boolean v1, p0, Lcom/codearts/xhx/QoderProvider$Resp;->network:Z

    if-nez v1, :cond_b9

    iget v1, p0, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_b9

    iget-object v1, p0, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_1b

    goto/16 :goto_b9

    .line 231
    :cond_1b
    :try_start_1b
    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 232
    const-string p0, "user_quota"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 233
    const-string v2, "add_on_quota"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_32} :catch_b3

    .line 234
    const-string v4, "remaining"

    const/4 v5, 0x0

    if-nez p0, :cond_39

    move v6, v5

    goto :goto_3d

    :cond_39
    :try_start_39
    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 235
    :goto_3d
    if-nez v2, :cond_41

    move v4, v5

    goto :goto_45

    :cond_41
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_45} :catch_b3

    .line 236
    :goto_45
    const-string v7, "used"

    if-nez p0, :cond_4b

    move v8, v5

    goto :goto_4f

    :cond_4b
    :try_start_4b
    invoke-virtual {p0, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 237
    :goto_4f
    if-nez v2, :cond_53

    move v9, v5

    goto :goto_57

    :cond_53
    invoke-virtual {v2, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 238
    :goto_57
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 239
    add-int v11, v6, v4

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 240
    add-int/2addr v8, v9

    invoke-virtual {v10, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 241
    const-string v7, "user"

    invoke-virtual {v10, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 242
    const-string v6, "addon"

    invoke-virtual {v10, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 243
    const-string v4, "user_total"

    if-nez p0, :cond_75

    move v6, v5

    goto :goto_79

    :cond_75
    invoke-virtual {p0, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    :goto_79
    invoke-virtual {v10, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 244
    const-string v4, "addon_total"

    if-nez v2, :cond_81

    :goto_80
    goto :goto_86

    :cond_81
    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    goto :goto_80

    :goto_86
    invoke-virtual {v10, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 245
    const-string v0, "plan"

    const-string v2, "plan_tier_name"

    const-string v4, ""

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 246
    const-string v0, "expireMs"

    const-string v2, "expires_at"

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {v10, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_a3} :catch_b3

    .line 247
    const-string v0, "credits"

    const-string v1, "unit"

    if-nez p0, :cond_aa

    :goto_a9
    goto :goto_af

    :cond_aa
    :try_start_aa
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a9

    :goto_af
    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_b2} :catch_b3

    .line 248
    return-object v10

    .line 249
    :catch_b3
    move-exception p0

    .line 250
    const-string p0, "usage \u89e3\u6790\u5931\u8d25"

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 251
    return-object v3

    .line 227
    :cond_b9
    :goto_b9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "usage HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/codearts/xhx/QoderProvider$Resp;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/codearts/xhx/QoderProvider$Resp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/codearts/xhx/QoderProvider;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/codearts/xhx/QoderProvider;->lastDiag:Ljava/lang/String;

    .line 228
    return-object v3
.end method
