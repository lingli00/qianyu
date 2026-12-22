.class public final Lcom/codearts/xhx/LoomyProvider;
.super Ljava/lang/Object;
.source "LoomyProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/LoomyProvider$Resp;
    }
.end annotation


# static fields
.field private static final AD:Ljava/lang/String; = "https://loomyad.xunfei.cn"

.field private static final HOME:Ljava/lang/String; = "https://loomy.xunfei.cn"

.field public static final ID:Ljava/lang/String; = "loomy"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://loomy.xunfei.cn/login"

.field public static final NAME:Ljava/lang/String; = "\u8baf\u98de Loomy"

.field private static final P_FIRST:Ljava/lang/String; = "/api/v1/points/first-login"

.field private static final P_RECORDS:Ljava/lang/String; = "/api/v1/points/records?pageNo=1&pageSize=20&recordType=all"

.field private static final P_SUMMARY:Ljava/lang/String; = "/api/workspace/auth/points-summary"

.field public static final SOURCE:Ljava/lang/String; = "\u7f51\u9875\u767b\u5f55"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 1

    .line 244
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->summaryDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->pickPoints(Lorg/json/JSONObject;)I

    move-result p0

    return p0
.end method

.method private static bearer(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 74
    const-string v0, "token"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v0, "loomy_token"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v0, "loomy_session"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    :cond_1e
    return-object v0
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 13

    .line 249
    const-string v0, ""

    const-string v1, "points"

    const-string v2, "list"

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 250
    const-string v4, "GET"

    const/4 v5, 0x0

    const-string v6, "https://loomyad.xunfei.cn/api/v1/points/records?pageNo=1&pageSize=20&recordType=all"

    const/4 v7, 0x1

    invoke-static {v6, p0, v7, v4, v5}, Lcom/codearts/xhx/LoomyProvider;->call(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/LoomyProvider$Resp;

    move-result-object p0

    .line 251
    iget-boolean v4, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->network:Z

    if-nez v4, :cond_c7

    iget v4, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 v5, 0xc8

    if-ne v4, v5, :cond_c7

    iget-object v4, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    if-nez v4, :cond_25

    goto/16 :goto_c7

    .line 253
    :cond_25
    :try_start_25
    new-instance v4, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v4, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 254
    const-string p0, "data"

    invoke-virtual {v4, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 255
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 256
    if-nez v4, :cond_42

    if-eqz p0, :cond_42

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 257
    :cond_42
    if-nez v4, :cond_4c

    if-eqz p0, :cond_4c

    const-string v2, "records"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 258
    :cond_4c
    if-nez v4, :cond_4f

    return-object v3

    .line 259
    :cond_4f
    const/4 p0, 0x0

    move v2, p0

    :goto_51
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_c4

    .line 260
    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 261
    if-nez v5, :cond_5e

    goto :goto_c1

    .line 262
    :cond_5e
    const-string v6, "amount"

    invoke-virtual {v5, v6, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 263
    if-nez v6, :cond_70

    const-string v6, "score"

    invoke-virtual {v5, v6, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 264
    :cond_70
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 265
    const-string v8, "kind"

    const-string v9, "record"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    const-string v8, "name"

    const-string v9, "title"

    const-string v10, "desc"

    const-string v11, "Loomy \u79ef\u5206\u8bb0\u5f55"

    invoke-virtual {v5, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    invoke-virtual {v7, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 268
    const-string v8, "used"

    if-gez v6, :cond_98

    neg-int v6, v6

    goto :goto_99

    :cond_98
    move v6, p0

    :goto_99
    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 269
    const-string v6, "total"

    invoke-virtual {v7, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 270
    const-string v6, "grant"

    const-string v8, "createTime"

    const-string v9, "time"

    invoke-virtual {v5, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 271
    const-string v5, "expire"

    invoke-virtual {v7, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    const-string v5, "source"

    const-string v6, "Loomy \u6bcf\u65e5\u8d60\u9001"

    invoke-virtual {v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 273
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_c1} :catch_c5

    .line 259
    :goto_c1
    add-int/lit8 v2, v2, 0x1

    goto :goto_51

    .line 276
    :cond_c4
    goto :goto_c6

    .line 275
    :catch_c5
    move-exception p0

    .line 277
    :goto_c6
    return-object v3

    .line 251
    :cond_c7
    :goto_c7
    return-object v3
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/LoomyProvider$Resp;
    .registers 10

    .line 98
    const-string v0, "application/json"

    .line 99
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 101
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
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_14} :catch_d5
    .catchall {:try_start_7 .. :try_end_14} :catchall_d3

    .line 102
    const/16 v3, 0x3a98

    :try_start_16
    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 103
    const/16 v3, 0x4e20

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 104
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 105
    const-string v3, "Cookie"

    if-nez p1, :cond_28

    const-string v4, ""

    goto :goto_29

    :cond_28
    move-object v4, p1

    :goto_29
    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string v3, "Accept"

    invoke-virtual {p0, v3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    const-string v3, "Referer"

    const-string v4, "https://loomy.xunfei.cn/chat"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    if-eqz p2, :cond_63

    .line 110
    invoke-static {p1}, Lcom/codearts/xhx/LoomyProvider;->bearer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_63

    const-string p2, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    :cond_63
    const-string p1, "POST"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 114
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 115
    const-string p1, "Content-Type"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    if-nez p4, :cond_77

    const-string p4, "{}"

    :cond_77
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p4, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 117
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 118
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 119
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 120
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 122
    :cond_8a
    new-instance p1, Lcom/codearts/xhx/LoomyProvider$Resp;

    invoke-direct {p1, v2}, Lcom/codearts/xhx/LoomyProvider$Resp;-><init>(Lcom/codearts/xhx/LoomyProvider$1;)V

    .line 123
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    iput p2, p1, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    .line 124
    iget p2, p1, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 p3, 0x190

    if-lt p2, p3, :cond_a0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_a4

    :cond_a0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 125
    :goto_a4
    if-eqz p2, :cond_ca

    .line 126
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 127
    const/16 p4, 0x1000

    new-array p4, p4, [B

    .line 129
    :goto_af
    invoke-virtual {p2, p4}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_ba

    const/4 v3, 0x0

    invoke-virtual {p3, p4, v3, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_af

    .line 130
    :cond_ba
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 131
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p3, p4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object p2, p1, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_ca} :catch_d1
    .catchall {:try_start_16 .. :try_end_ca} :catchall_f2

    .line 133
    :cond_ca
    nop

    .line 141
    if-eqz p0, :cond_d0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 133
    :cond_d0
    return-object p1

    .line 134
    :catch_d1
    move-exception p1

    goto :goto_d7

    .line 141
    :catchall_d3
    move-exception p1

    goto :goto_f4

    .line 134
    :catch_d5
    move-exception p1

    move-object p0, v2

    .line 135
    :goto_d7
    :try_start_d7
    new-instance p2, Lcom/codearts/xhx/LoomyProvider$Resp;

    invoke-direct {p2, v2}, Lcom/codearts/xhx/LoomyProvider$Resp;-><init>(Lcom/codearts/xhx/LoomyProvider$1;)V

    .line 136
    iput-boolean v1, p2, Lcom/codearts/xhx/LoomyProvider$Resp;->network:Z

    .line 137
    const/4 p3, -0x1

    iput p3, p2, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    .line 138
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;
    :try_end_eb
    .catchall {:try_start_d7 .. :try_end_eb} :catchall_f2

    .line 139
    nop

    .line 141
    if-eqz p0, :cond_f1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 139
    :cond_f1
    return-object p2

    .line 141
    :catchall_f2
    move-exception p1

    move-object v2, p0

    :goto_f4
    if-eqz v2, :cond_f9

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 142
    :cond_f9
    throw p1
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 13

    .line 286
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_f

    .line 287
    const-string p0, "\u7f3a\u5c11 Loomy \u4f1a\u8bdd\uff08Cookie \u9700\u542b loomy_session\uff09\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u8baf\u98de Loomy"

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 289
    :cond_f
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 290
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "already"

    if-nez v2, :cond_20

    .line 291
    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 293
    :cond_20
    const-string v0, "POST"

    const-string v2, "{}"

    const-string v4, "https://loomyad.xunfei.cn/api/v1/points/first-login"

    const/4 v5, 0x1

    invoke-static {v4, p0, v5, v0, v2}, Lcom/codearts/xhx/LoomyProvider;->call(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/LoomyProvider$Resp;

    move-result-object v0

    .line 294
    iget-boolean v2, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->network:Z

    const-string v4, "fail"

    if-eqz v2, :cond_4b

    .line 295
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u7edc\u9519\u8bef\uff1a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v4, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 297
    :cond_4b
    iget-object v2, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    const-string v6, ""

    if-nez v2, :cond_53

    move-object v2, v6

    goto :goto_63

    :cond_53
    iget-object v2, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    const/16 v7, 0xa

    const/16 v8, 0x20

    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    const/16 v7, 0xd

    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 298
    :goto_63
    iget v7, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 v8, 0x191

    if-eq v7, v8, :cond_13c

    iget v7, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 v8, 0x193

    if-ne v7, v8, :cond_71

    goto/16 :goto_13c

    .line 301
    :cond_71
    iget v1, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 v7, 0xc8

    const/4 v8, 0x0

    if-lt v1, v7, :cond_7f

    iget v1, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 v7, 0x12c

    if-ge v1, v7, :cond_7f

    goto :goto_80

    :cond_7f
    move v5, v8

    .line 302
    :goto_80
    nop

    .line 303
    nop

    .line 305
    const/4 v1, -0x1

    :try_start_83
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 306
    const-string v9, "code"

    const-string v10, "status"

    invoke-virtual {v7, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_98} :catch_a7

    .line 307
    :try_start_98
    const-string v10, "message"

    const-string v11, "msg"

    invoke-virtual {v7, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_a4} :catch_a5

    .line 309
    goto :goto_aa

    .line 308
    :catch_a5
    move-exception v7

    goto :goto_a9

    :catch_a7
    move-exception v7

    move v9, v1

    :goto_a9
    move-object v7, v6

    .line 310
    :goto_aa
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->balance(Ljava/lang/String;)I

    move-result v10

    .line 311
    if-eqz v5, :cond_c6

    if-eqz v9, :cond_b4

    if-ne v9, v1, :cond_c6

    .line 312
    :cond_b4
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_bc

    const-string v7, "\u4eca\u65e5\u8d60\u9001\u5df2\u5237\u65b0"

    .line 313
    :cond_bc
    invoke-static {p0, v7, v10}, Lcom/codearts/xhx/LoomyProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 314
    const-string p0, "success"

    filled-new-array {p0, v7}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 316
    :cond_c6
    if-nez v2, :cond_c9

    goto :goto_cd

    :cond_c9
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 317
    :goto_cd
    const-string v1, "\"already\""

    invoke-virtual {v6, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12c

    const-string v1, "\u5df2\u9886\u53d6"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12c

    const-string v1, "\u5df2\u7b7e\u5230"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12c

    const-string v1, "\u4eca\u65e5\u5df2"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_ee

    goto :goto_12c

    .line 322
    :cond_ee
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_101

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x64

    if-le p0, v1, :cond_102

    invoke-virtual {v2, v8, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_102

    :cond_101
    move-object v2, v7

    .line 323
    :cond_102
    :goto_102
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u5931\u8d25\uff08HTTP "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 318
    :cond_12c
    :goto_12c
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_134

    const-string v7, "\u4eca\u65e5\u5df2\u9886\u53d6"

    .line 319
    :cond_134
    invoke-static {p0, v7, v10}, Lcom/codearts/xhx/LoomyProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 320
    filled-new-array {v3, v7}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 299
    :cond_13c
    :goto_13c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Loomy \u767b\u5f55\u6001\u5df2\u5931\u6548\uff08HTTP "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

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

    .line 230
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 231
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return-object v1

    .line 233
    :cond_c
    :try_start_c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 234
    const-string v2, "todayDone"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 235
    const-string v2, "streak"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 236
    const-string v2, "points"

    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->balance(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_26} :catch_27

    .line 237
    return-object v0

    .line 238
    :catch_27
    move-exception p0

    .line 239
    return-object v1
.end method

.method private static cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 60
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 61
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

    .line 62
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 63
    if-gtz v5, :cond_1b

    goto :goto_34

    .line 64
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

    .line 61
    :cond_34
    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 66
    :cond_37
    return-object v0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 281
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method public static hasSession(Ljava/lang/String;)Z
    .registers 2

    .line 70
    const-string v0, "loomy_session"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static init(Landroid/content/SharedPreferences;)V
    .registers 1

    .line 54
    sput-object p0, Lcom/codearts/xhx/LoomyProvider;->sp:Landroid/content/SharedPreferences;

    .line 55
    return-void
.end method

.method private static markDone(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 202
    sget-object v0, Lcom/codearts/xhx/LoomyProvider;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5

    return-void

    .line 203
    :cond_5
    sget-object v0, Lcom/codearts/xhx/LoomyProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/codearts/xhx/LoomyProvider;->todayBj()Ljava/lang/String;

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

    .line 204
    return-void
.end method

.method private static markKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lm_done_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pickPoints(Lorg/json/JSONObject;)I
    .registers 11

    .line 159
    const/4 v1, -0x1

    if-nez p0, :cond_4

    return v1

    .line 160
    :cond_4
    const-string v8, "totalPoints"

    const-string v9, "remain"

    const-string v2, "available_points"

    const-string v3, "total_points"

    const-string v4, "balance"

    const-string v5, "points"

    const-string v6, "score"

    const-string v7, "availablePoints"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    .line 162
    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    filled-new-array {p0, v0}, [Lorg/json/JSONObject;

    move-result-object p0

    .line 163
    const/4 v3, 0x0

    move v4, v3

    :goto_24
    const/4 v0, 0x2

    if-ge v4, v0, :cond_5d

    aget-object v5, p0, v4

    .line 164
    if-nez v5, :cond_2c

    goto :goto_5a

    .line 165
    :cond_2c
    move v6, v3

    :goto_2d
    const/16 v0, 0x8

    if-ge v6, v0, :cond_5a

    aget-object v0, v2, v6

    .line 166
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_57

    .line 167
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 168
    instance-of v7, v0, Ljava/lang/Number;

    if-eqz v7, :cond_48

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 170
    :cond_48
    :try_start_48
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    .line 171
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v0
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_54} :catch_56

    long-to-int p0, v0

    return p0

    .line 172
    :catch_56
    move-exception v0

    .line 165
    :cond_57
    add-int/lit8 v6, v6, 0x1

    goto :goto_2d

    .line 163
    :cond_5a
    :goto_5a
    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    .line 177
    :cond_5d
    return v1
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 209
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 210
    :cond_8
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->summaryDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 211
    if-nez v0, :cond_f

    return-object v1

    .line 212
    :cond_f
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 213
    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 214
    const-string v1, ""

    if-eqz v0, :cond_36

    .line 215
    const-string v2, "account_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 216
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2f

    const-string v2, "uid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 217
    :cond_2f
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_36

    move-object p0, v2

    .line 219
    :cond_36
    filled-new-array {p0, v1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 223
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string p0, "invalid"

    return-object p0

    .line 224
    :cond_9
    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->summaryDoc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 225
    if-nez p0, :cond_12

    const-string p0, "error"

    return-object p0

    .line 226
    :cond_12
    const-string p0, "ok"

    return-object p0
.end method

.method private static summaryDoc(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 146
    const-string v0, "https://loomy.xunfei.cn/api/workspace/auth/points-summary"

    const/4 v1, 0x0

    const-string v2, "GET"

    const/4 v3, 0x0

    invoke-static {v0, p0, v1, v2, v3}, Lcom/codearts/xhx/LoomyProvider;->call(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/LoomyProvider$Resp;

    move-result-object p0

    .line 147
    iget-boolean v0, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->network:Z

    if-nez v0, :cond_30

    iget v0, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_30

    iget-object v0, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_19

    goto :goto_30

    .line 149
    :cond_19
    :try_start_19
    iget-object p0, p0, Lcom/codearts/xhx/LoomyProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 150
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    return-object v3

    .line 151
    :cond_28
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_2d} :catch_2e

    return-object v0

    .line 152
    :catch_2e
    move-exception p0

    .line 153
    return-object v3

    .line 147
    :cond_30
    :goto_30
    return-object v3
.end method

.method private static todayBj()Ljava/lang/String;
    .registers 3

    .line 183
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 184
    const-string v1, "Asia/Shanghai"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 185
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static todayDone(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 193
    sget-object v0, Lcom/codearts/xhx/LoomyProvider;->sp:Landroid/content/SharedPreferences;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 194
    :cond_7
    sget-object v0, Lcom/codearts/xhx/LoomyProvider;->sp:Landroid/content/SharedPreferences;

    invoke-static {p0}, Lcom/codearts/xhx/LoomyProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 195
    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_37

    .line 196
    :cond_1a
    const-string v0, "\\|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 197
    array-length v0, p0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_36

    invoke-static {}, Lcom/codearts/xhx/LoomyProvider;->todayBj()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_36

    .line 198
    :cond_32
    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 197
    :cond_36
    :goto_36
    return-object v1

    .line 195
    :cond_37
    :goto_37
    return-object v1
.end method

.method public static uidOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 81
    const-string v0, "account_id"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    .line 83
    :cond_d
    const-string v0, "uid"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1a

    return-object v0

    .line 85
    :cond_1a
    const-string v0, "loomy_session"

    invoke-static {p0, v0}, Lcom/codearts/xhx/LoomyProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_29

    const-string p0, "loomy"

    goto :goto_4b

    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "l"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4b
    return-object p0
.end method
