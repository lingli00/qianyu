.class public final Lcom/codearts/xhx/ZhipuProvider;
.super Ljava/lang/Object;
.source "ZhipuProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/ZhipuProvider$Resp;
    }
.end annotation


# static fields
.field private static final APP_SECRET:Ljava/lang/String; = "8a1317a7468aa3ad86e997d08f3f31cb"

.field private static final APP_VERSION:Ljava/lang/String; = "2.0.7"

.field private static final BASE:Ljava/lang/String; = "https://chatglm.cn"

.field public static final ID:Ljava/lang/String; = "zhipu"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://chatglm.cn/main/alltoolsdetail"

.field public static final NAME:Ljava/lang/String; = "\u667a\u8c31\u6e05\u8a00"

.field private static final P_CHECKIN:Ljava/lang/String; = "/chatglm/member-api/member/daily_login_score"

.field private static final P_MEMBER:Ljava/lang/String; = "/chatglm/member-api/member/member_info"

.field private static final P_REFRESH:Ljava/lang/String; = "/chatglm/user-api/user/refresh"

.field private static final RENEWED_COOKIE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SOURCE:Ljava/lang/String; = "\u7f51\u9875\u767b\u5f55"

.field private static final ST_ALREADY:I = 0x2711

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 61
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/ZhipuProvider;->RENEWED_COOKIE:Ljava/util/Map;

    .line 60
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accessToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 83
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->parseCookie(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "chatglm_token"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_f

    const-string p0, ""

    goto :goto_19

    :cond_f
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->parseCookie(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_19
    return-object p0
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 2

    .line 421
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 422
    :cond_8
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->deviceIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/codearts/xhx/ZhipuProvider;->memberScoreWithRenew(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 427
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static call(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/ZhipuProvider$Resp;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/codearts/xhx/ZhipuProvider$Resp;"
        }
    .end annotation

    .line 206
    nop

    .line 207
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 209
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://chatglm.cn"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    sget-object p0, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v2, p0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_26} :catch_d6
    .catchall {:try_start_6 .. :try_end_26} :catchall_d4

    .line 210
    const/16 v2, 0x3a98

    :try_start_28
    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 211
    const/16 v2, 0x7530

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 212
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 213
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 214
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_68

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_68

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    :cond_68
    goto :goto_3b

    .line 216
    :cond_69
    const-string p1, "POST"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 217
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 218
    if-nez p3, :cond_78

    const-string p3, "{}"

    :cond_78
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 219
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 220
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 221
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 222
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 224
    :cond_8b
    new-instance p1, Lcom/codearts/xhx/ZhipuProvider$Resp;

    invoke-direct {p1, v1}, Lcom/codearts/xhx/ZhipuProvider$Resp;-><init>(Lcom/codearts/xhx/ZhipuProvider$1;)V

    .line 225
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    iput p2, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    .line 226
    iget p2, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    const/16 p3, 0x190

    if-lt p2, p3, :cond_a1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_a5

    :cond_a1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 227
    :goto_a5
    if-eqz p2, :cond_cb

    .line 228
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 229
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 231
    :goto_b0
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_bb

    const/4 v4, 0x0

    invoke-virtual {p3, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_b0

    .line 232
    :cond_bb
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 233
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p3, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object p2, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_cb} :catch_d2
    .catchall {:try_start_28 .. :try_end_cb} :catchall_f3

    .line 235
    :cond_cb
    nop

    .line 243
    if-eqz p0, :cond_d1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 235
    :cond_d1
    return-object p1

    .line 236
    :catch_d2
    move-exception p1

    goto :goto_d8

    .line 243
    :catchall_d4
    move-exception p1

    goto :goto_f5

    .line 236
    :catch_d6
    move-exception p1

    move-object p0, v1

    .line 237
    :goto_d8
    :try_start_d8
    new-instance p2, Lcom/codearts/xhx/ZhipuProvider$Resp;

    invoke-direct {p2, v1}, Lcom/codearts/xhx/ZhipuProvider$Resp;-><init>(Lcom/codearts/xhx/ZhipuProvider$1;)V

    .line 238
    iput-boolean v0, p2, Lcom/codearts/xhx/ZhipuProvider$Resp;->network:Z

    .line 239
    const/4 p3, -0x1

    iput p3, p2, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    .line 240
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;
    :try_end_ec
    .catchall {:try_start_d8 .. :try_end_ec} :catchall_f3

    .line 241
    nop

    .line 243
    if-eqz p0, :cond_f2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 241
    :cond_f2
    return-object p2

    .line 243
    :catchall_f3
    move-exception p1

    move-object v1, p0

    :goto_f5
    if-eqz v1, :cond_fa

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 244
    :cond_fa
    throw p1
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 19

    .line 439
    move-object/from16 v1, p0

    invoke-static {v1}, Lcom/codearts/xhx/ZhipuProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "invalid"

    if-nez v0, :cond_11

    .line 440
    const-string v0, "\u667a\u8c31\u767b\u5f55\u6001\u662f\u6e38\u5ba2\u6216\u7f3a\u5c11 refresh token\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u667a\u8c31\u6e05\u8a00"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 442
    :cond_11
    invoke-static {v1}, Lcom/codearts/xhx/ZhipuProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 443
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, "already"

    if-nez v3, :cond_22

    .line 444
    filled-new-array {v4, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 446
    :cond_22
    invoke-static {v1}, Lcom/codearts/xhx/ZhipuProvider;->deviceIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 447
    invoke-static {v1}, Lcom/codearts/xhx/ZhipuProvider;->currentCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 448
    invoke-static {v0}, Lcom/codearts/xhx/ZhipuProvider;->accessToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 449
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v7, "\u767b\u5f55\u6001\u5df2\u5931\u6548\uff08refresh \u540e\u4ecd\u662f\u6e38\u5ba2\uff09\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    const-string v8, "refresh token \u5df2\u5931\u6548\u6216\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u667a\u8c31\u6e05\u8a00"

    const/4 v9, 0x2

    const-string v10, "1"

    const/4 v11, 0x0

    if-eqz v6, :cond_5a

    .line 450
    invoke-static {v0}, Lcom/codearts/xhx/ZhipuProvider;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3, v0}, Lcom/codearts/xhx/ZhipuProvider;->refresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 451
    if-nez v5, :cond_4b

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 452
    :cond_4b
    aget-object v6, v5, v9

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_58

    filled-new-array {v2, v7}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 453
    :cond_58
    aget-object v5, v5, v11

    .line 455
    :cond_5a
    invoke-static {v3}, Lcom/codearts/xhx/ZhipuProvider;->signHeaders(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    .line 456
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Bearer "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v14, "Authorization"

    invoke-interface {v6, v14, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    const-string v12, "/chatglm/member-api/member/daily_login_score"

    const-string v15, "POST"

    move/from16 v16, v9

    const-string v9, "{}"

    invoke-static {v12, v6, v15, v9}, Lcom/codearts/xhx/ZhipuProvider;->call(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/ZhipuProvider$Resp;

    move-result-object v6

    .line 458
    invoke-static {v6}, Lcom/codearts/xhx/ZhipuProvider;->isZhipuAuthError(Lcom/codearts/xhx/ZhipuProvider$Resp;)Z

    move-result v17

    if-eqz v17, :cond_c2

    .line 459
    invoke-static {v0}, Lcom/codearts/xhx/ZhipuProvider;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3, v0}, Lcom/codearts/xhx/ZhipuProvider;->refresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 460
    if-nez v0, :cond_97

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 461
    :cond_97
    aget-object v5, v0, v16

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a4

    filled-new-array {v2, v7}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 462
    :cond_a4
    aget-object v5, v0, v11

    .line 463
    invoke-static {v3}, Lcom/codearts/xhx/ZhipuProvider;->signHeaders(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 464
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    invoke-static {v12, v0, v15, v9}, Lcom/codearts/xhx/ZhipuProvider;->call(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/ZhipuProvider$Resp;

    move-result-object v6

    .line 467
    :cond_c2
    iget-boolean v0, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->network:Z

    const-string v7, "fail"

    if-eqz v0, :cond_e2

    .line 468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u7edc\u9519\u8bef\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 470
    :cond_e2
    nop

    .line 471
    nop

    .line 473
    const/4 v8, 0x0

    const/4 v10, -0x1

    :try_start_e6
    new-instance v12, Lorg/json/JSONObject;

    iget-object v0, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_ed

    goto :goto_f3

    :cond_ed
    iget-object v0, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    :goto_f3
    invoke-direct {v12, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_f6
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_f6} :catch_ff

    .line 474
    :try_start_f6
    const-string v0, "status"

    invoke-virtual {v12, v0, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10
    :try_end_fc
    .catch Ljava/lang/Exception; {:try_start_f6 .. :try_end_fc} :catch_fd

    .line 476
    goto :goto_101

    .line 475
    :catch_fd
    move-exception v0

    goto :goto_101

    :catch_ff
    move-exception v0

    move-object v12, v8

    .line 477
    :goto_101
    iget v0, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    const/16 v9, 0xc8

    if-eq v0, v9, :cond_177

    .line 479
    const v0, 0x9c43

    const v1, 0x9ca7

    const v3, 0x9ca6

    if-ne v10, v0, :cond_115

    const-string v0, "\u7f3a Authorization \u5934\uff08\u5185\u90e8\u9519\u8bef\uff09"

    goto :goto_156

    .line 480
    :cond_115
    if-ne v10, v3, :cond_11a

    const-string v0, "access token \u65e0\u6548\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    goto :goto_156

    .line 481
    :cond_11a
    if-ne v10, v1, :cond_11f

    const-string v0, "token \u6709\u6548\u4f46\u662f\u6e38\u5ba2\u6001\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    goto :goto_156

    .line 482
    :cond_11f
    const v0, 0x9c41

    if-ne v10, v0, :cond_127

    const-string v0, "\u7b7e\u540d\u5934\u7f3a\u5931\uff08\u5185\u90e8\u9519\u8bef\uff09"

    goto :goto_156

    .line 483
    :cond_127
    const-string v0, "HTTP "

    new-instance v4, Ljava/lang/StringBuilder;

    if-nez v12, :cond_13f

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_156

    :cond_13f
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v6, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "message"

    invoke-virtual {v12, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 484
    :goto_156
    if-eq v10, v3, :cond_15a

    if-ne v10, v1, :cond_15b

    :cond_15a
    const/4 v11, 0x1

    .line 485
    :cond_15b
    if-eqz v11, :cond_15e

    goto :goto_15f

    :cond_15e
    move-object v2, v7

    :goto_15f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7b7e\u5230\u5931\u8d25\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 487
    :cond_177
    invoke-static {v5, v3}, Lcom/codearts/xhx/ZhipuProvider;->memberScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 488
    const/16 v2, 0x2711

    if-ne v10, v2, :cond_189

    .line 489
    const-string v2, "\u4eca\u65e5\u5df2\u7b7e\u5230\uff08\u4e4b\u524d\u9886\u8fc7\u4e86\uff09"

    invoke-static {v1, v2, v0}, Lcom/codearts/xhx/ZhipuProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 490
    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 492
    :cond_189
    if-eqz v10, :cond_1ae

    const/16 v2, 0x2710

    if-ne v10, v2, :cond_190

    goto :goto_1ae

    .line 509
    :cond_190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u672a\u6210\u529f\uff08status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 493
    :cond_1ae
    :goto_1ae
    nop

    .line 494
    if-nez v12, :cond_1b2

    goto :goto_1b8

    :cond_1b2
    const-string v2, "result"

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 495
    :goto_1b8
    if-eqz v8, :cond_1da

    .line 496
    const-string v2, "gain"

    const-string v3, "points"

    const-string v4, "score"

    const-string v5, "reward"

    const-string v6, "add_score"

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 497
    move v3, v11

    :goto_1c9
    const/4 v4, 0x5

    if-ge v3, v4, :cond_1da

    aget-object v4, v2, v3

    .line 498
    invoke-virtual {v8, v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 499
    if-lez v4, :cond_1d7

    .line 500
    nop

    .line 501
    move v11, v4

    goto :goto_1da

    .line 497
    :cond_1d7
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c9

    .line 505
    :cond_1da
    :goto_1da
    if-lez v11, :cond_1f6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7b7e\u5230\u6210\u529f +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u79ef\u5206"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1f8

    :cond_1f6
    const-string v2, "\u7b7e\u5230\u6210\u529f"

    .line 506
    :goto_1f8
    invoke-static {v1, v2, v0}, Lcom/codearts/xhx/ZhipuProvider;->markDone(Ljava/lang/String;Ljava/lang/String;I)V

    .line 507
    const-string v0, "success"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 406
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 407
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return-object v1

    .line 409
    :cond_c
    :try_start_c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 410
    const-string v2, "todayDone"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 411
    const-string v2, "streak"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 412
    const-string v2, "points"

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->balance(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_26} :catch_27

    .line 413
    return-object v0

    .line 414
    :catch_27
    move-exception p0

    .line 415
    return-object v1
.end method

.method private static cookieWithFresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 272
    const-string v0, "chatglm_token"

    invoke-static {p0, v0, p1}, Lcom/codearts/xhx/ZhipuProvider;->setCookieValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "chatglm_refresh_token"

    invoke-static {p0, p1, p2}, Lcom/codearts/xhx/ZhipuProvider;->setCookieValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static currentCookie(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 277
    sget-object v0, Lcom/codearts/xhx/ZhipuProvider;->RENEWED_COOKIE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 278
    if-nez v0, :cond_b

    goto :goto_c

    :cond_b
    move-object p0, v0

    :goto_c
    return-object p0
.end method

.method private static deviceIdOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 132
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->accessToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 133
    const/4 v1, 0x0

    move v2, v1

    :goto_e
    const-string v3, ""

    const/4 v4, 0x2

    if-ge v2, v4, :cond_3d

    aget-object v4, v0, v2

    .line 134
    if-eqz v4, :cond_3a

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1e

    goto :goto_3a

    .line 135
    :cond_1e
    invoke-static {v4}, Lcom/codearts/xhx/ZhipuProvider;->jwtPayload(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 136
    if-nez v4, :cond_25

    goto :goto_3a

    .line 137
    :cond_25
    const-string v5, "device_id"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3a

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3a

    return-object v3

    .line 133
    :cond_3a
    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 140
    :cond_3d
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v4, "chatglm-device-"

    if-nez v2, :cond_5f

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 142
    :cond_5f
    if-nez p0, :cond_62

    move-object p0, v3

    .line 143
    :cond_62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x40

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 431
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method public static hasSession(Ljava/lang/String;)Z
    .registers 4

    .line 107
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 108
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    .line 109
    :cond_c
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->jwtPayload(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 110
    if-nez p0, :cond_13

    return v1

    .line 111
    :cond_13
    const-string v0, "is_guest"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1c

    return v1

    .line 112
    :cond_1c
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_24

    return v1

    .line 113
    :cond_24
    return v0
.end method

.method public static init(Landroid/content/SharedPreferences;)V
    .registers 1

    .line 64
    sput-object p0, Lcom/codearts/xhx/ZhipuProvider;->sp:Landroid/content/SharedPreferences;

    .line 65
    return-void
.end method

.method private static isZhipuAuthError(Lcom/codearts/xhx/ZhipuProvider$Resp;)Z
    .registers 5

    .line 326
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 327
    :cond_4
    iget v1, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    const/16 v2, 0x191

    const/4 v3, 0x1

    if-ne v1, v2, :cond_c

    return v3

    .line 329
    :cond_c
    :try_start_c
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_15

    const-string p0, "{}"

    goto :goto_1b

    :cond_15
    iget-object p0, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_1b
    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 330
    const-string p0, "status"

    const/4 v2, -0x1

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_25} :catch_31

    .line 331
    const v1, 0x9ca6

    if-eq p0, v1, :cond_2f

    const v1, 0x9ca7

    if-ne p0, v1, :cond_30

    :cond_2f
    move v0, v3

    :cond_30
    return v0

    .line 332
    :catch_31
    move-exception p0

    .line 333
    return v0
.end method

.method private static jwtPayload(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 94
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 95
    array-length v1, p0

    const/4 v2, 0x2

    if-ge v1, v2, :cond_c

    return-object v0

    .line 96
    :cond_c
    const/4 v1, 0x1

    aget-object p0, p0, v1

    const/16 v1, 0x2d

    const/16 v3, 0x2b

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x5f

    const/16 v3, 0x2f

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 97
    :goto_1f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_3b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1f

    .line 98
    :cond_3b
    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 99
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4b} :catch_4c

    return-object v1

    .line 100
    :catch_4c
    move-exception p0

    .line 101
    return-object v0
.end method

.method private static markDone(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 382
    sget-object v0, Lcom/codearts/xhx/ZhipuProvider;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5

    return-void

    .line 383
    :cond_5
    sget-object v0, Lcom/codearts/xhx/ZhipuProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/codearts/xhx/ZhipuProvider;->todayBj()Ljava/lang/String;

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

    .line 384
    return-void
.end method

.method private static markKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "zp_done_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_20

    :cond_14
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_22

    :cond_20
    :goto_20
    const-string p0, "zhipu"

    :goto_22
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static md5(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 172
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 173
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 175
    array-length v1, p0

    const/4 v2, 0x0

    :goto_19
    if-ge v2, v1, :cond_33

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%02x"

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 176
    :cond_33
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_37} :catch_38

    return-object p0

    .line 177
    :catch_38
    move-exception p0

    .line 178
    const-string p0, ""

    return-object p0
.end method

.method private static memberScore(Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 339
    const-string v0, "left_score"

    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->signHeaders(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bearer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Authorization"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    const-string p0, "GET"

    const/4 v1, 0x0

    const-string v2, "/chatglm/member-api/member/member_info"

    invoke-static {v2, p1, p0, v1}, Lcom/codearts/xhx/ZhipuProvider;->call(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/ZhipuProvider$Resp;

    move-result-object p0

    .line 342
    iget-boolean p1, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->network:Z

    const/4 v1, -0x1

    if-nez p1, :cond_85

    iget p1, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne p1, v2, :cond_85

    iget-object p1, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    if-nez p1, :cond_37

    goto :goto_85

    .line 344
    :cond_37
    :try_start_37
    new-instance p1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 345
    const-string p0, "status"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_4b

    return v1

    .line 346
    :cond_4b
    const-string p0, "result"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 347
    if-nez p0, :cond_54

    goto :goto_55

    :cond_54
    move-object p1, p0

    .line 348
    :goto_55
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5c

    return v1

    .line 350
    :cond_5c
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 351
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_6b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    goto :goto_73

    .line 352
    :cond_6b
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0

    .line 353
    :goto_73
    const-wide/16 v2, 0x0

    cmpg-double v0, p0, v2

    if-gez v0, :cond_7a

    return v1

    .line 354
    :cond_7a
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_81} :catch_83

    long-to-int p0, p0

    return p0

    .line 355
    :catch_83
    move-exception p0

    .line 356
    return v1

    .line 342
    :cond_85
    :goto_85
    return v1
.end method

.method private static memberScoreWithRenew(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 314
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->currentCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 315
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->accessToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 316
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    .line 317
    invoke-static {v0, p1}, Lcom/codearts/xhx/ZhipuProvider;->memberScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 318
    if-ltz v0, :cond_15

    return v0

    .line 320
    :cond_15
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p0}, Lcom/codearts/xhx/ZhipuProvider;->refresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 321
    if-eqz p0, :cond_33

    const/4 v0, 0x2

    aget-object v0, p0, v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_33

    .line 322
    :cond_2b
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0, p1}, Lcom/codearts/xhx/ZhipuProvider;->memberScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 321
    :cond_33
    :goto_33
    const/4 p0, -0x1

    return p0
.end method

.method private static nonce()Ljava/lang/String;
    .registers 7

    .line 163
    const/16 v0, 0x10

    new-array v1, v0, [B

    .line 164
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 166
    const/4 v3, 0x0

    :goto_14
    if-ge v3, v0, :cond_2e

    aget-byte v4, v1, v3

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%02x"

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 167
    :cond_2e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseCookie(Ljava/lang/String;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 71
    if-nez p0, :cond_8

    return-object v0

    .line 72
    :cond_8
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_11
    if-ge v3, v1, :cond_42

    aget-object v4, p0, v3

    .line 73
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 74
    if-gtz v5, :cond_1e

    goto :goto_3f

    .line 75
    :cond_1e
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 76
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 77
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3f

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3f

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :cond_3f
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 79
    :cond_42
    return-object v0
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 390
    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2f

    .line 391
    :cond_a
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->hasSession(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    return-object v0

    .line 392
    :cond_11
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->deviceIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/codearts/xhx/ZhipuProvider;->memberScoreWithRenew(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1c

    return-object v0

    .line 393
    :cond_1c
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 394
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    const-string p0, "zhipu"

    .line 395
    :cond_28
    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 390
    :cond_2f
    :goto_2f
    return-object v0
.end method

.method private static refresh(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 283
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/codearts/xhx/ZhipuProvider;->refresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static refresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 287
    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->signHeaders(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bearer "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authorization"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    const-string v0, "POST"

    const-string v1, "{}"

    const-string v2, "/chatglm/user-api/user/refresh"

    invoke-static {v2, p1, v0, v1}, Lcom/codearts/xhx/ZhipuProvider;->call(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/ZhipuProvider$Resp;

    move-result-object p1

    .line 290
    iget-boolean v0, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->network:Z

    const/4 v1, 0x0

    if-nez v0, :cond_98

    iget v0, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_98

    iget-object v0, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_36

    goto :goto_98

    .line 292
    :cond_36
    :try_start_36
    new-instance v0, Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/codearts/xhx/ZhipuProvider$Resp;->body:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 293
    const-string p1, "status"

    const/4 v2, -0x1

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_4b

    return-object v1

    .line 294
    :cond_4b
    const-string p1, "result"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 295
    if-nez p1, :cond_54

    return-object v1

    .line 296
    :cond_54
    const-string v0, "access_token"

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 297
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_63

    return-object v1

    .line 298
    :cond_63
    const-string v2, "refresh_token"

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 299
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_70

    goto :goto_71

    :cond_70
    move-object p0, v2

    .line 300
    :goto_71
    const-string v2, "is_guest"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 301
    if-eqz p2, :cond_8a

    if-nez p1, :cond_8a

    .line 302
    invoke-static {p2, v0, p0}, Lcom/codearts/xhx/ZhipuProvider;->cookieWithFresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 303
    sget-object v3, Lcom/codearts/xhx/ZhipuProvider;->RENEWED_COOKIE:Ljava/util/Map;

    invoke-interface {v3, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    const-string v3, "zhipu"

    invoke-static {v3, p2, v2}, Lcom/codearts/xhx/RenewContract;->notifyRenewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    :cond_8a
    if-eqz p1, :cond_8f

    const-string p1, "1"

    goto :goto_91

    :cond_8f
    const-string p1, "0"

    :goto_91
    filled-new-array {v0, p0, p1}, [Ljava/lang/String;

    move-result-object p0
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_95} :catch_96

    return-object p0

    .line 307
    :catch_96
    move-exception p0

    .line 308
    return-object v1

    .line 290
    :cond_98
    :goto_98
    return-object v1
.end method

.method public static refreshToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 87
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->parseCookie(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 88
    const-string v0, "chatglm_refresh_token"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 89
    if-nez p0, :cond_10

    const-string p0, ""

    :cond_10
    return-object p0
.end method

.method private static setCookieValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 248
    if-nez p0, :cond_4

    const-string p0, ""

    .line 249
    :cond_4
    const-string v0, ";"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 250
    nop

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 252
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_14
    array-length v4, p0

    const/16 v5, 0x3b

    const/16 v6, 0x3d

    if-ge v2, v4, :cond_6d

    .line 253
    aget-object v4, p0, v2

    .line 254
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 255
    invoke-virtual {v7, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 256
    if-lez v6, :cond_4d

    invoke-virtual {v7, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4d

    .line 257
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 258
    const/4 v3, 0x1

    .line 260
    :cond_4d
    if-lez v2, :cond_52

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 261
    :cond_52
    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_62

    const-string v5, "\t"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_67

    :cond_62
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 262
    :cond_67
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 264
    :cond_6d
    if-nez v3, :cond_83

    .line 265
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_78

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 266
    :cond_78
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    :cond_83
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static signHeaders(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 183
    invoke-static {}, Lcom/codearts/xhx/ZhipuProvider;->signedTimestamp()Ljava/lang/String;

    move-result-object v0

    .line 184
    invoke-static {}, Lcom/codearts/xhx/ZhipuProvider;->nonce()Ljava/lang/String;

    move-result-object v1

    .line 185
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 186
    const-string v3, "Content-Type"

    const-string v4, "application/json"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    const-string v3, "App-Name"

    const-string v4, "chatglm"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    const-string v3, "X-App-Platform"

    const-string v4, "pc"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    const-string v3, "X-App-Version"

    const-string v4, "2.0.7"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_36

    const-string v3, "X-Device-Id"

    invoke-interface {v2, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    :cond_36
    const-string p0, "X-Timestamp"

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    const-string p0, "X-Nonce"

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "8a1317a7468aa3ad86e997d08f3f31cb"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "X-Sign"

    invoke-interface {v2, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    return-object v2
.end method

.method private static signedTimestamp()Ljava/lang/String;
    .registers 7

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_10

    return-object v0

    .line 152
    :cond_10
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    new-array v2, v1, [I

    .line 153
    nop

    .line 154
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_2e

    .line 155
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int/lit8 v6, v6, -0x30

    aput v6, v2, v4

    .line 156
    aget v6, v2, v4

    add-int/2addr v5, v6

    .line 154
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 158
    :cond_2e
    add-int/lit8 v1, v1, -0x2

    aget v1, v2, v1

    sub-int/2addr v5, v1

    rem-int/lit8 v5, v5, 0xa

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 400
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->hasSession(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-nez v0, :cond_9

    return-object v1

    .line 401
    :cond_9
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->deviceIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/codearts/xhx/ZhipuProvider;->memberScoreWithRenew(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_15

    const-string v1, "ok"

    :cond_15
    return-object v1
.end method

.method private static todayBj()Ljava/lang/String;
    .registers 3

    .line 363
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 364
    const-string v1, "Asia/Shanghai"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 365
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static todayDone(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 373
    sget-object v0, Lcom/codearts/xhx/ZhipuProvider;->sp:Landroid/content/SharedPreferences;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 374
    :cond_7
    sget-object v0, Lcom/codearts/xhx/ZhipuProvider;->sp:Landroid/content/SharedPreferences;

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->markKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 375
    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_3b

    .line 376
    :cond_1e
    const-string v0, "\\|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 377
    array-length v0, p0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_3a

    invoke-static {}, Lcom/codearts/xhx/ZhipuProvider;->todayBj()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    goto :goto_3a

    .line 378
    :cond_36
    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 377
    :cond_3a
    :goto_3a
    return-object v1

    .line 375
    :cond_3b
    :goto_3b
    return-object v1
.end method

.method public static uidOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 117
    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->accessToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/ZhipuProvider;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 118
    const/4 v0, 0x0

    move v1, v0

    :goto_e
    const-string v2, ""

    const/4 v3, 0x2

    if-ge v1, v3, :cond_50

    aget-object v3, p0, v1

    .line 119
    if-eqz v3, :cond_4d

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1e

    goto :goto_4d

    .line 120
    :cond_1e
    invoke-static {v3}, Lcom/codearts/xhx/ZhipuProvider;->jwtPayload(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 121
    if-nez v3, :cond_25

    goto :goto_4d

    .line 122
    :cond_25
    const-string v4, "user_id"

    const-string v5, "userId"

    const-string v6, "uid"

    const-string v7, "sub"

    filled-new-array {v6, v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 123
    move v5, v0

    :goto_32
    const/4 v6, 0x4

    if-ge v5, v6, :cond_4d

    aget-object v6, v4, v5

    .line 124
    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 125
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4a

    const-string v7, "null"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4a

    return-object v6

    .line 123
    :cond_4a
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 118
    :cond_4d
    :goto_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 128
    :cond_50
    return-object v2
.end method
