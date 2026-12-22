.class public final Lcom/codearts/xhx/AStudioProvider;
.super Ljava/lang/Object;
.source "AStudioProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/AStudioProvider$Resp;
    }
.end annotation


# static fields
.field private static final BALANCE_PATHS:[Ljava/lang/String;

.field private static final BASES:[Ljava/lang/String;

.field public static final ID:Ljava/lang/String; = "astudio"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://agent.xfyun.cn/overview/"

.field public static final NAME:Ljava/lang/String; = "\u8baf\u98de AStudio"

.field private static final P_BILLS:Ljava/lang/String; = "/points/v1/bills?limit=20&offset=0"

.field private static final P_INIT_APP:Ljava/lang/String; = "/tenant-app/v2/init-app"

.field private static final P_INIT_WEB:Ljava/lang/String; = "/tenant-app/init-web"

.field public static final SOURCE:Ljava/lang/String; = "\u7f51\u9875\u767b\u5f55"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

.field private static volatile knownBase:Ljava/lang/String;

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    const-string v0, "https://agent.xfyun.cn"

    const-string v1, "https://xingchen.xfyun.cn"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/AStudioProvider;->BASES:[Ljava/lang/String;

    .line 46
    const-string v0, "/points/v1/balance"

    const-string v1, "/points/v2/balance"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/AStudioProvider;->BALANCE_PATHS:[Ljava/lang/String;

    .line 55
    const-string v0, ""

    sput-object v0, Lcom/codearts/xhx/AStudioProvider;->knownBase:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 1

    .line 278
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->balanceDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->pickPoints(Lorg/json/JSONObject;)I

    move-result p0

    return p0
.end method

.method private static balanceDoc(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 12

    .line 199
    sget-object v0, Lcom/codearts/xhx/AStudioProvider;->knownBase:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    sget-object v0, Lcom/codearts/xhx/AStudioProvider;->BASES:[Ljava/lang/String;

    goto :goto_13

    :cond_c
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sget-object v2, Lcom/codearts/xhx/AStudioProvider;->knownBase:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 200
    :goto_13
    array-length v2, v0

    move v3, v1

    :goto_15
    const/4 v4, 0x0

    if-ge v3, v2, :cond_56

    aget-object v5, v0, v3

    .line 201
    sget-object v6, Lcom/codearts/xhx/AStudioProvider;->BALANCE_PATHS:[Ljava/lang/String;

    array-length v7, v6

    move v8, v1

    :goto_1e
    if-ge v8, v7, :cond_53

    aget-object v9, v6, v8

    .line 202
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "GET"

    invoke-static {v9, p0, v10, v4}, Lcom/codearts/xhx/AStudioProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object v9

    .line 203
    invoke-static {v9}, Lcom/codearts/xhx/AStudioProvider;->okJson(Lcom/codearts/xhx/AStudioProvider$Resp;)Z

    move-result v10

    if-nez v10, :cond_40

    goto :goto_50

    .line 204
    :cond_40
    invoke-static {v9}, Lcom/codearts/xhx/AStudioProvider;->json(Lcom/codearts/xhx/AStudioProvider$Resp;)Lorg/json/JSONObject;

    move-result-object v9

    .line 205
    if-nez v9, :cond_47

    goto :goto_50

    .line 206
    :cond_47
    invoke-static {v9}, Lcom/codearts/xhx/AStudioProvider;->pickPoints(Lorg/json/JSONObject;)I

    move-result v10

    .line 207
    if-ltz v10, :cond_50

    .line 208
    sput-object v5, Lcom/codearts/xhx/AStudioProvider;->knownBase:Ljava/lang/String;

    .line 209
    return-object v9

    .line 201
    :cond_50
    :goto_50
    add-int/lit8 v8, v8, 0x1

    goto :goto_1e

    .line 200
    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 213
    :cond_56
    return-object v4
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 12

    .line 282
    const-string v0, ""

    const-string v1, "points"

    const-string v2, "list"

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 283
    sget-object v4, Lcom/codearts/xhx/AStudioProvider;->knownBase:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_19

    sget-object v4, Lcom/codearts/xhx/AStudioProvider;->BASES:[Ljava/lang/String;

    aget-object v4, v4, v5

    goto :goto_1b

    :cond_19
    sget-object v4, Lcom/codearts/xhx/AStudioProvider;->knownBase:Ljava/lang/String;

    .line 284
    :goto_1b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/points/v1/bills?limit=20&offset=0"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "GET"

    const/4 v7, 0x0

    invoke-static {v4, p0, v6, v7}, Lcom/codearts/xhx/AStudioProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object p0

    .line 285
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->okJson(Lcom/codearts/xhx/AStudioProvider$Resp;)Z

    move-result v4

    if-nez v4, :cond_3c

    return-object v3

    .line 287
    :cond_3c
    :try_start_3c
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->json(Lcom/codearts/xhx/AStudioProvider$Resp;)Lorg/json/JSONObject;

    move-result-object p0

    .line 288
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 289
    if-nez v4, :cond_4c

    const-string v4, "records"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 290
    :cond_4c
    const-string v6, "data"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 291
    if-nez v4, :cond_5a

    if-eqz p0, :cond_5a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 292
    :cond_5a
    if-nez v4, :cond_5d

    return-object v3

    .line 293
    :cond_5d
    move p0, v5

    :goto_5e
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_c9

    .line 294
    invoke-virtual {v4, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 295
    if-nez v2, :cond_6b

    goto :goto_c6

    .line 296
    :cond_6b
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 297
    const-string v7, "kind"

    const-string v8, "record"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 298
    const-string v7, "name"

    const-string v8, "title"

    const-string v9, "desc"

    const-string v10, "AStudio \u79ef\u5206\u8bb0\u5f55"

    invoke-virtual {v2, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 299
    const-string v7, "amount"

    invoke-virtual {v2, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v2, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 300
    invoke-virtual {v6, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 301
    const-string v8, "used"

    if-gez v7, :cond_9d

    neg-int v7, v7

    goto :goto_9e

    :cond_9d
    move v7, v5

    :goto_9e
    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 302
    const-string v7, "total"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 303
    const-string v7, "grant"

    const-string v8, "createTime"

    const-string v9, "time"

    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 304
    const-string v2, "expire"

    invoke-virtual {v6, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string v2, "source"

    const-string v7, "AStudio \u79ef\u5206"

    invoke-virtual {v6, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_c6} :catch_ca

    .line 293
    :goto_c6
    add-int/lit8 p0, p0, 0x1

    goto :goto_5e

    .line 309
    :cond_c9
    goto :goto_cb

    .line 308
    :catch_ca
    move-exception p0

    .line 310
    :goto_cb
    return-object v3
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;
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
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_14} :catch_d3
    .catchall {:try_start_7 .. :try_end_14} :catchall_d1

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
    const-string v3, "Cookie"

    if-nez p1, :cond_28

    const-string v4, ""

    goto :goto_29

    :cond_28
    move-object v4, p1

    :goto_29
    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string v3, "Accept"

    invoke-virtual {p0, v3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string v3, "Referer"

    const-string v4, "https://agent.xfyun.cn/overview/"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-static {p1}, Lcom/codearts/xhx/AStudioProvider;->tokenOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 113
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_61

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

    .line 114
    :cond_61
    const-string p1, "POST"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_88

    .line 115
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 116
    const-string p1, "Content-Type"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    if-nez p3, :cond_75

    const-string p3, "{}"

    :cond_75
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
    :cond_88
    new-instance p1, Lcom/codearts/xhx/AStudioProvider$Resp;

    invoke-direct {p1, v2}, Lcom/codearts/xhx/AStudioProvider$Resp;-><init>(Lcom/codearts/xhx/AStudioProvider$1;)V

    .line 124
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    iput p2, p1, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    .line 125
    iget p2, p1, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 p3, 0x190

    if-lt p2, p3, :cond_9e

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_a2

    :cond_9e
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 126
    :goto_a2
    if-eqz p2, :cond_c8

    .line 127
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 128
    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 130
    :goto_ad
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_b8

    const/4 v4, 0x0

    invoke-virtual {p3, v0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_ad

    .line 131
    :cond_b8
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 132
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p3, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object p2, p1, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_c8} :catch_cf
    .catchall {:try_start_16 .. :try_end_c8} :catchall_f0

    .line 134
    :cond_c8
    nop

    .line 142
    if-eqz p0, :cond_ce

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 134
    :cond_ce
    return-object p1

    .line 135
    :catch_cf
    move-exception p1

    goto :goto_d5

    .line 142
    :catchall_d1
    move-exception p1

    goto :goto_f2

    .line 135
    :catch_d3
    move-exception p1

    move-object p0, v2

    .line 136
    :goto_d5
    :try_start_d5
    new-instance p2, Lcom/codearts/xhx/AStudioProvider$Resp;

    invoke-direct {p2, v2}, Lcom/codearts/xhx/AStudioProvider$Resp;-><init>(Lcom/codearts/xhx/AStudioProvider$1;)V

    .line 137
    iput-boolean v1, p2, Lcom/codearts/xhx/AStudioProvider$Resp;->network:Z

    .line 138
    const/4 p3, -0x1

    iput p3, p2, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    .line 139
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;
    :try_end_e9
    .catchall {:try_start_d5 .. :try_end_e9} :catchall_f0

    .line 140
    nop

    .line 142
    if-eqz p0, :cond_ef

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 140
    :cond_ef
    return-object p2

    .line 142
    :catchall_f0
    move-exception p1

    move-object v2, p0

    :goto_f2
    if-eqz v2, :cond_f7

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 143
    :cond_f7
    throw p1
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 12

    .line 319
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_f

    .line 320
    const-string p0, "\u7f3a\u5c11 AStudio \u4f1a\u8bdd\uff08\u9700 ssoSessionId + account_id\uff09\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55 AStudio"

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 322
    :cond_f
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 323
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "already"

    if-nez v2, :cond_20

    .line 324
    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 326
    :cond_20
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->initApp(Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object v0

    .line 327
    iget-boolean v2, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->network:Z

    const-string v4, "fail"

    if-eqz v2, :cond_44

    .line 328
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u7edc\u9519\u8bef\uff1a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v4, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 330
    :cond_44
    iget-object v2, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;

    const-string v5, ""

    if-nez v2, :cond_4c

    move-object v2, v5

    goto :goto_5c

    :cond_4c
    iget-object v2, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;

    const/16 v6, 0xa

    const/16 v7, 0x20

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0xd

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 331
    :goto_5c
    iget v6, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v7, 0x191

    if-eq v6, v7, :cond_127

    iget v6, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v7, 0x193

    if-ne v6, v7, :cond_6a

    goto/16 :goto_127

    .line 334
    :cond_6a
    invoke-static {v0}, Lcom/codearts/xhx/AStudioProvider;->okJson(Lcom/codearts/xhx/AStudioProvider$Resp;)Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-static {v0}, Lcom/codearts/xhx/AStudioProvider;->json(Lcom/codearts/xhx/AStudioProvider$Resp;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_76

    :cond_75
    const/4 v1, 0x0

    .line 335
    :goto_76
    invoke-static {v1}, Lcom/codearts/xhx/AStudioProvider;->code(Lorg/json/JSONObject;)I

    move-result v6

    .line 336
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->balance(Ljava/lang/String;)I

    move-result v7

    .line 337
    const/4 v8, -0x1

    if-eqz v1, :cond_b1

    const/16 v9, 0xc8

    if-eqz v6, :cond_89

    if-eq v6, v9, :cond_89

    if-ne v6, v8, :cond_b1

    :cond_89
    iget v10, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    if-lt v10, v9, :cond_b1

    iget v9, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v10, 0x12c

    if-ge v9, v10, :cond_b1

    .line 338
    const-string v0, "msg"

    invoke-virtual {v1, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "message"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 339
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a7

    const-string v0, "\u5df2\u9886\u53d6\u6bcf\u65e5\u8d60\u989d"

    .line 340
    :cond_a7
    invoke-static {p0, v0, v7}, Lcom/codearts/xhx/AStudioProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 341
    const-string p0, "success"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 343
    :cond_b1
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 344
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11c

    const-string v1, "\u5df2\u9886\u53d6"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11c

    const-string v1, "\u5df2\u7b7e\u5230"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_cc

    goto :goto_11c

    .line 349
    :cond_cc
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x64

    if-le p0, v1, :cond_d9

    const/4 p0, 0x0

    invoke-virtual {v2, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 350
    :cond_d9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u5931\u8d25\uff08HTTP "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eq v6, v8, :cond_ff

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_ff
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v4, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 345
    :cond_11c
    :goto_11c
    nop

    .line 346
    const-string v0, "\u4eca\u65e5\u5df2\u9886\u53d6"

    invoke-static {p0, v0, v7}, Lcom/codearts/xhx/AStudioProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 347
    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 332
    :cond_127
    :goto_127
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AStudio \u767b\u5f55\u6001\u5df2\u5931\u6548\uff08HTTP "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 264
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 265
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return-object v1

    .line 267
    :cond_c
    :try_start_c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 268
    const-string v2, "todayDone"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 269
    const-string v2, "streak"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 270
    const-string v2, "points"

    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->balance(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_26} :catch_27

    .line 271
    return-object v0

    .line 272
    :catch_27
    move-exception p0

    .line 273
    return-object v1
.end method

.method private static code(Lorg/json/JSONObject;)I
    .registers 4

    .line 170
    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    .line 171
    :cond_4
    const-string v1, "code"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 172
    :cond_11
    const-string v1, "status"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 173
    :cond_1e
    return v0
.end method

.method private static cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 64
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 65
    :cond_5
    const-string v1, ";\\s*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_37

    aget-object v4, p0, v3

    .line 66
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 67
    if-gtz v5, :cond_1b

    goto :goto_34

    .line 68
    :cond_1b
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_34

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 65
    :cond_34
    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 70
    :cond_37
    return-object v0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 314
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method public static hasSession(Ljava/lang/String;)Z
    .registers 3

    .line 74
    const-string v0, "ssoSessionId"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v0, "sso_sessionid"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v0, "ssoSessionID"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    :cond_1e
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static init(Landroid/content/SharedPreferences;)V
    .registers 1

    .line 58
    sput-object p0, Lcom/codearts/xhx/AStudioProvider;->sp:Landroid/content/SharedPreferences;

    .line 59
    return-void
.end method

.method private static initApp(Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;
    .registers 7

    .line 148
    const-string v0, "account_id"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 149
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v0, "{}"

    goto :goto_28

    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"account_id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 150
    :goto_28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/codearts/xhx/AStudioProvider;->BASES:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/tenant-app/v2/init-app"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "POST"

    invoke-static {v1, p0, v2, v0}, Lcom/codearts/xhx/AStudioProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object v1

    .line 151
    iget v4, v1, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v5, 0x194

    if-ne v4, v5, :cond_67

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/codearts/xhx/AStudioProvider;->BASES:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/tenant-app/init-web"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0, v2, v0}, Lcom/codearts/xhx/AStudioProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object v1

    .line 152
    :cond_67
    return-object v1
.end method

.method private static json(Lcom/codearts/xhx/AStudioProvider$Resp;)Lorg/json/JSONObject;
    .registers 2

    .line 163
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    .line 164
    :catch_c
    move-exception p0

    .line 165
    const/4 p0, 0x0

    return-object p0
.end method

.method private static markDone(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 238
    sget-object v0, Lcom/codearts/xhx/AStudioProvider;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5

    return-void

    .line 239
    :cond_5
    sget-object v0, Lcom/codearts/xhx/AStudioProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/codearts/xhx/AStudioProvider;->todayBj()Ljava/lang/String;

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

    .line 240
    return-void
.end method

.method private static markKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "as_done_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static okJson(Lcom/codearts/xhx/AStudioProvider$Resp;)Z
    .registers 3

    .line 156
    iget-boolean v0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->network:Z

    if-nez v0, :cond_22

    iget v0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_22

    iget v0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_22

    iget-object v0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_15

    goto :goto_22

    .line 157
    :cond_15
    iget-object p0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 158
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 156
    :cond_22
    :goto_22
    const/4 p0, 0x0

    return p0
.end method

.method private static pickPoints(Lorg/json/JSONObject;)I
    .registers 12

    .line 179
    const/4 v1, -0x1

    if-nez p0, :cond_4

    return v1

    .line 180
    :cond_4
    const-string v9, "remain"

    const-string v10, "current_points_balance"

    const-string v2, "available_points"

    const-string v3, "total_points"

    const-string v4, "balance"

    const-string v5, "points"

    const-string v6, "score"

    const-string v7, "availablePoints"

    const-string v8, "totalPoints"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    .line 182
    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    filled-new-array {p0, v0}, [Lorg/json/JSONObject;

    move-result-object p0

    .line 183
    const/4 v3, 0x0

    move v4, v3

    :goto_26
    const/4 v0, 0x2

    if-ge v4, v0, :cond_60

    aget-object v5, p0, v4

    .line 184
    if-nez v5, :cond_2e

    goto :goto_5d

    .line 185
    :cond_2e
    move v6, v3

    :goto_2f
    const/16 v0, 0x9

    if-ge v6, v0, :cond_5d

    aget-object v0, v2, v6

    .line 186
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3c

    goto :goto_5a

    .line 187
    :cond_3c
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 188
    instance-of v7, v0, Ljava/lang/Number;

    if-eqz v7, :cond_4b

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 190
    :cond_4b
    :try_start_4b
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v0
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_57} :catch_59

    long-to-int p0, v0

    return p0

    .line 191
    :catch_59
    move-exception v0

    .line 185
    :goto_5a
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 183
    :cond_5d
    :goto_5d
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 195
    :cond_60
    return v1
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 245
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 246
    :cond_8
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->initApp(Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object v0

    .line 247
    iget v2, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v3, 0x191

    if-eq v2, v3, :cond_31

    iget v2, v0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v3, 0x193

    if-ne v2, v3, :cond_19

    goto :goto_31

    .line 248
    :cond_19
    invoke-static {v0}, Lcom/codearts/xhx/AStudioProvider;->okJson(Lcom/codearts/xhx/AStudioProvider$Resp;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 249
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->balanceDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 250
    if-nez v0, :cond_26

    return-object v1

    .line 252
    :cond_26
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 247
    :cond_31
    :goto_31
    return-object v1
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 256
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_9

    return-object v1

    .line 257
    :cond_9
    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->initApp(Ljava/lang/String;)Lcom/codearts/xhx/AStudioProvider$Resp;

    move-result-object p0

    .line 258
    iget v0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v2, 0x191

    if-eq v0, v2, :cond_24

    iget v0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->status:I

    const/16 v2, 0x193

    if-ne v0, v2, :cond_1a

    goto :goto_24

    .line 259
    :cond_1a
    iget-boolean p0, p0, Lcom/codearts/xhx/AStudioProvider$Resp;->network:Z

    if-eqz p0, :cond_21

    const-string p0, "error"

    return-object p0

    .line 260
    :cond_21
    const-string p0, "ok"

    return-object p0

    .line 258
    :cond_24
    :goto_24
    return-object v1
.end method

.method private static todayBj()Ljava/lang/String;
    .registers 3

    .line 219
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 220
    const-string v1, "Asia/Shanghai"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 221
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static todayDone(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 229
    sget-object v0, Lcom/codearts/xhx/AStudioProvider;->sp:Landroid/content/SharedPreferences;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 230
    :cond_7
    sget-object v0, Lcom/codearts/xhx/AStudioProvider;->sp:Landroid/content/SharedPreferences;

    invoke-static {p0}, Lcom/codearts/xhx/AStudioProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 231
    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_37

    .line 232
    :cond_1a
    const-string v0, "\\|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 233
    array-length v0, p0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_36

    invoke-static {}, Lcom/codearts/xhx/AStudioProvider;->todayBj()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_36

    .line 234
    :cond_32
    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 233
    :cond_36
    :goto_36
    return-object v1

    .line 231
    :cond_37
    :goto_37
    return-object v1
.end method

.method private static tokenOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 89
    const-string v0, "token"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static uidOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 81
    const-string v0, "account_id"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    .line 83
    :cond_d
    const-string v0, "ssoSessionId"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    const-string v0, "sso_sessionid"

    invoke-static {p0, v0}, Lcom/codearts/xhx/AStudioProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_28

    const-string p0, "astudio"

    goto :goto_4a

    :cond_28
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v1, 0x8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4a
    return-object p0
.end method
