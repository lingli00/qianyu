.class public final Lcom/codearts/xhx/DumateProvider;
.super Ljava/lang/Object;
.source "DumateProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/DumateProvider$Resp;,
        Lcom/codearts/xhx/DumateProvider$Side;
    }
.end annotation


# static fields
.field private static final BONUS_PATH:Ljava/lang/String; = "/api/dumate/points/loginBonus"

.field private static final BRAND_UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) DuMate/1.0.100 Chrome/150.0.7871.114 Electron/43.1.1 Safari/537.36"

.field private static final CHANNEL:Ljava/lang/String; = "1064598n"

.field public static final CONSOLE:Ljava/lang/String; = "https://console.bce.baidu.com"

.field private static final CONSOLE_VERSION:Ljava/lang/String; = "1.0.100"

.field public static final COOKIE_HOST:Ljava/lang/String; = "https://console.bce.baidu.com"

.field public static final ID:Ljava/lang/String; = "dumate"

.field private static final INFO_PATH:Ljava/lang/String; = "/api/dumate/points/loginBonusInfo"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://login.bce.baidu.com/?from=oa_dumate&redirect=https%3A%2F%2Fconsole.bce.baidu.com%2F"

.field private static final QUOTA_PATH:Ljava/lang/String; = "/api/dumate/points/quota_overview?timezone=Asia%2FShanghai&clientType=desktop&ignoreLoginBonus=true"

.field public static final SOURCE:Ljava/lang/String; = "\u7f51\u9875\u767b\u5f55"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36"

.field private static final WEB_BASES:[Ljava/lang/String;

.field private static final WEB_COOKIE_NAMES:[Ljava/lang/String;

.field private static final WEB_VERSION:Ljava/lang/String; = "1.0.0"

.field private static sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 18

    .line 43
    const-string v0, "https://console.bce.baidu.com"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/DumateProvider;->WEB_BASES:[Ljava/lang/String;

    .line 58
    const-string v16, "uc_login_unique"

    const-string v17, "uc_recom_mark"

    const-string v1, "BAIDUID"

    const-string v2, "BAIDUID_BFESS"

    const-string v3, "BDUSS"

    const-string v4, "BDUSS_BFESS"

    const-string v5, "STOKEN"

    const-string v6, "PTOKEN"

    const-string v7, "BIDUPSID"

    const-string v8, "PSTM"

    const-string v9, "ZFY"

    const-string v10, "H_PS_PSSID"

    const-string v11, "ppfuid"

    const-string v12, "HMACCOUNT"

    const-string v13, "__bid_n"

    const-string v14, "ab_sr"

    const-string v15, "SIGNIN_UC"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/DumateProvider;->WEB_COOKIE_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    return-void
.end method

.method private static addedPacksLine(Lorg/json/JSONArray;Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 19

    .line 744
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 745
    const-string v3, "expire"

    const-string v4, "total"

    const-string v5, "name"

    const/4 v6, 0x0

    const-string v7, "|"

    const-wide/16 v8, 0x0

    const-string v11, ""

    if-eqz v0, :cond_70

    .line 746
    move v12, v6

    :goto_19
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_6e

    .line 747
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 748
    if-nez v13, :cond_27

    const/4 v15, 0x1

    goto :goto_6b

    .line 749
    :cond_27
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    move-object/from16 v16, v11

    const/4 v15, 0x1

    invoke-virtual {v13, v4, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    invoke-virtual {v14, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v11, v16

    invoke-virtual {v13, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 750
    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 751
    if-nez v13, :cond_5f

    move v13, v15

    goto :goto_64

    :cond_5f
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    add-int/2addr v13, v15

    :goto_64
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v2, v10, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 746
    :goto_6b
    add-int/lit8 v12, v12, 0x1

    goto :goto_19

    :cond_6e
    const/4 v15, 0x1

    goto :goto_71

    .line 745
    :cond_70
    const/4 v15, 0x1

    .line 754
    :goto_71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 755
    nop

    .line 756
    if-eqz v1, :cond_f2

    .line 757
    move-wide v12, v8

    :goto_7a
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v6, v10, :cond_f1

    .line 758
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 759
    if-nez v10, :cond_8c

    move/from16 p0, v6

    move/from16 v16, v15

    move-object v15, v5

    goto :goto_eb

    .line 760
    :cond_8c
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v15

    invoke-virtual {v10, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    move-object v15, v5

    move/from16 p0, v6

    invoke-virtual {v10, v4, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-virtual {v14, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v10, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 761
    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 762
    if-eqz v6, :cond_d6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-lez v14, :cond_d6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_eb

    .line 763
    :cond_d6
    const-string v5, "points"

    invoke-virtual {v10, v5, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 764
    add-long/2addr v12, v5

    .line 765
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_e8

    const-string v10, " / "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 766
    :cond_e8
    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 757
    :goto_eb
    add-int/lit8 v6, p0, 0x1

    move-object v5, v15

    move/from16 v15, v16

    goto :goto_7a

    :cond_f1
    move-wide v8, v12

    .line 769
    :cond_f2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_f9

    return-object v11

    .line 770
    :cond_f9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u672c\u6b21\u65b0\u589e\u79ef\u5206\u5305\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u5408\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 9

    .line 957
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->quota(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 958
    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 959
    :cond_8
    const-string v0, "pooledValid"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_24

    .line 960
    const-string v0, "pooled"

    invoke-virtual {p0, v0, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 961
    cmpg-double p0, v4, v2

    if-gez p0, :cond_1e

    goto :goto_23

    :cond_1e
    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    :goto_23
    return v1

    .line 963
    :cond_24
    const-string v0, "total"

    invoke-virtual {p0, v0, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    const-string v0, "used"

    invoke-virtual {p0, v0, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    sub-double/2addr v4, v6

    .line 964
    cmpg-double p0, v4, v2

    if-gez p0, :cond_36

    goto :goto_3b

    :cond_36
    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    :goto_3b
    return v1
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 15

    .line 997
    const-string v0, "expire"

    const-string v1, ""

    const-string v2, "total"

    const-string v3, "points"

    const-string v4, "name"

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 998
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->quota(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 999
    if-nez p0, :cond_16

    return-object v5

    .line 1000
    :cond_16
    const-string v6, "packs"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 1001
    if-nez p0, :cond_1f

    return-object v5

    .line 1002
    :cond_1f
    const/4 v6, 0x0

    move v7, v6

    :goto_21
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_73

    .line 1003
    invoke-virtual {p0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1004
    if-nez v8, :cond_2e

    goto :goto_70

    .line 1006
    :cond_2e
    :try_start_2e
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 1007
    const-string v10, "kind"

    const-string v11, "package"

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1008
    const-string v10, "\u79ef\u5206\u5305"

    invoke-virtual {v8, v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1009
    const-wide/16 v10, 0x0

    invoke-virtual {v8, v3, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v9, v3, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1010
    const-string v12, "used"

    invoke-virtual {v9, v12, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1011
    invoke-virtual {v8, v2, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    invoke-virtual {v9, v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1012
    const-string v10, "grant"

    invoke-virtual {v9, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1013
    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1014
    const-string v8, "source"

    const-string v10, "\u767e\u5ea6\u4e91\u989d\u5ea6"

    invoke-virtual {v9, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1015
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_6e} :catch_6f

    .line 1017
    goto :goto_70

    .line 1016
    :catch_6f
    move-exception v8

    .line 1002
    :goto_70
    add-int/lit8 v7, v7, 0x1

    goto :goto_21

    .line 1019
    :cond_73
    return-object v5
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;
    .registers 10

    .line 81
    const-string v0, "https://console.bce.baidu.com"

    const-string v1, "POST"

    .line 82
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 84
    const/4 v2, 0x0

    :try_start_8
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    sget-object p1, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v3, p1}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_26} :catch_12e
    .catchall {:try_start_8 .. :try_end_26} :catchall_127

    .line 85
    :try_start_26
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 86
    const/16 v3, 0x3a98

    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 87
    const/16 v3, 0x4e20

    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 88
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 89
    const-string v4, "Accept"

    const-string v5, "application/json, text/plain, */*"

    invoke-virtual {p1, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36"

    invoke-virtual {p1, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v4, "Origin"

    invoke-virtual {p1, v4, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string v0, "Referer"

    const-string v4, "https://console.bce.baidu.com/"

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    .line 96
    const-string v0, "dumate-version"

    const-string v4, "1.0.100"

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v0, "X-Dumate-Client-Type"

    const-string v4, "desktop"

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v0, "X-Dumate-Device-Id"

    invoke-static {p2}, Lcom/codearts/xhx/DumateProvider;->deviceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v0, "X-Dumate-Channel"

    const-string v4, "1064598n"

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    :cond_75
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 102
    const-string v0, "Content-Type"

    const-string v4, "application/json; charset=utf-8"

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string v0, "X-Requested-With"

    const-string v4, "XMLHttpRequest"

    invoke-virtual {p1, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    invoke-static {p2}, Lcom/codearts/xhx/DumateProvider;->csrfToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_97

    invoke-static {p2}, Lcom/codearts/xhx/DumateProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 106
    :cond_97
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a7

    .line 107
    const-string v4, "csrftoken"

    invoke-virtual {p1, v4, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    const-string v4, "X-CSRF-Token"

    invoke-virtual {p1, v4, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    :cond_a7
    if-eqz p2, :cond_b8

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b8

    .line 112
    const-string v0, "Cookie"

    invoke-static {p2}, Lcom/codearts/xhx/DumateProvider;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :cond_b8
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_bc
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_bc} :catch_125
    .catchall {:try_start_26 .. :try_end_bc} :catchall_122

    const-string p2, "UTF-8"

    if-eqz p0, :cond_de

    .line 115
    const/4 p0, 0x1

    :try_start_c1
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 116
    if-nez p3, :cond_c8

    const-string p3, "{}"

    :cond_c8
    invoke-virtual {p3, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 117
    array-length p3, p0

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 118
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/io/OutputStream;->write([B)V

    .line 119
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 121
    :cond_de
    new-instance p0, Lcom/codearts/xhx/DumateProvider$Resp;

    invoke-direct {p0}, Lcom/codearts/xhx/DumateProvider$Resp;-><init>()V

    .line 122
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    iput p3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    .line 123
    iget p3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v0, 0x190

    if-lt p3, v0, :cond_f4

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_f8

    :cond_f4
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    .line 124
    :goto_f8
    if-eqz p3, :cond_11b

    .line 125
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 126
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 128
    :goto_103
    invoke-virtual {p3, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_10d

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_103

    .line 129
    :cond_10d
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 130
    new-instance p3, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {p3, v0, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;
    :try_end_11b
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_11b} :catch_125
    .catchall {:try_start_c1 .. :try_end_11b} :catchall_122

    .line 132
    :cond_11b
    nop

    .line 136
    if-eqz p1, :cond_121

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 132
    :cond_121
    return-object p0

    .line 136
    :catchall_122
    move-exception p0

    move-object v2, p1

    goto :goto_128

    .line 133
    :catch_125
    move-exception p0

    goto :goto_130

    .line 136
    :catchall_127
    move-exception p0

    :goto_128
    if-eqz v2, :cond_12d

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 137
    :cond_12d
    throw p0

    .line 133
    :catch_12e
    move-exception p0

    move-object p1, v2

    .line 134
    :goto_130
    nop

    .line 136
    if-eqz p1, :cond_136

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 134
    :cond_136
    return-object v2
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 1

    .line 608
    invoke-static {p0, p0}, Lcom/codearts/xhx/DumateProvider;->checkin(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkin(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 616
    const-string v0, ""

    invoke-static {p0, p1, v0}, Lcom/codearts/xhx/DumateProvider;->checkin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 10

    move-object v0, p2

    if-eqz p2, :no_desktop

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cookie_ready

    :no_desktop
    move-object v0, p0

    if-eqz p0, :try_web

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cookie_ready

    :try_web
    move-object v0, p1

    :cookie_ready
    const-string v1, "BDUSS"

    const-string v2, "bce-sessionid"

    const-string v3, "bce-user-info"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/codearts/xhx/DumateProvider;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :invalid_cred

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->packs(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->consoleSide(Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Side;

    move-result-object v3

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->packs(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/codearts/xhx/DumateProvider;->addedPacksLine(Lorg/json/JSONArray;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v5

    iget-object v1, v3, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    const-string v6, "claimed"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :not_claimed

    const-string v1, "success"

    const-string v0, "签到成功"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :claimed_done

    const-string v0, "；"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :claimed_done
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :not_claimed
    iget-object v1, v3, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    const-string v6, "done"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :not_done

    const-string v1, "already"

    const-string v0, "今日已签到"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :not_done
    iget-object v1, v3, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    const-string v6, "invalid"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :failed

    const-string v1, "invalid"

    goto :return_side

    :failed
    const-string v1, "fail"

    :return_side
    iget-object v0, v3, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :side_message_ready


    const-string v0, "签到失败，请稍后重试"

    :side_message_ready
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :invalid_cred
    const-string v1, "invalid"

    const-string v0, "缺少有效登录态（BDUSS / bce-sessionid），请在本模块重新登录百度账号"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 429
    const-string v0, "/api/dumate/points/loginBonusInfo"

    const/4 v1, 0x0

    const-string v2, "GET"

    invoke-static {v2, v0, p0, v1}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->parseStatus(Lcom/codearts/xhx/DumateProvider$Resp;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static collectPacks(Lorg/json/JSONArray;Lorg/json/JSONArray;[D)V
    .registers 22

    .line 927
    move-object/from16 v1, p0

    const-string v2, "name"

    const-string v3, "remainPoints"

    if-nez v1, :cond_9

    return-void

    .line 928
    :cond_9
    const/4 v5, 0x0

    :goto_a
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v5, v0, :cond_d9

    .line 929
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 930
    if-nez v0, :cond_1c

    move-object/from16 v4, p1

    const/16 v16, 0x0

    goto/16 :goto_d5

    .line 931
    :cond_1c
    const-string v6, "status"

    const-string v7, "active"

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_30

    move-object/from16 v4, p1

    const/16 v16, 0x0

    goto/16 :goto_d5

    .line 932
    :cond_30
    const-string v6, "product"

    const-string v7, "dumate"

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 933
    if-eqz v6, :cond_40

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_41

    :cond_40
    move-object v6, v7

    .line 934
    :cond_41
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4d

    move-object/from16 v4, p1

    const/16 v16, 0x0

    goto/16 :goto_d5

    .line 936
    :cond_4d
    :try_start_4d
    const-string v6, "totalPoints"

    const-wide/16 v7, 0x0

    invoke-virtual {v0, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    .line 937
    const-string v6, "usedPoints"

    invoke-virtual {v0, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    .line 938
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_66

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    goto :goto_6c

    :cond_66
    sub-double v11, v9, v11

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 939
    :goto_6c
    const-string v8, "expireDate"

    const-wide/16 v11, 0x0

    invoke-virtual {v0, v8, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 940
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 941
    const-string v15, "title"
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_7b} :catch_d0

    const/16 v16, 0x0

    :try_start_7d
    const-string v4, "\u79ef\u5206\u5305"

    invoke-virtual {v0, v15, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 942
    const-string v0, "points"

    move-wide/from16 v17, v11

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    invoke-virtual {v8, v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 943
    const-string v0, "total"

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    invoke-virtual {v8, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 944
    const-string v0, "expire"

    cmp-long v4, v13, v17

    if-lez v4, :cond_ba

    .line 946
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy-MM-dd HH:mm:ss"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    const-wide/16 v10, 0x3e8

    mul-long/2addr v13, v10

    invoke-direct {v9, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    goto :goto_bc

    .line 947
    :cond_ba
    const-string v4, ""

    .line 944
    :goto_bc
    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_bf} :catch_cc

    .line 948
    move-object/from16 v4, p1

    :try_start_c1
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 949
    aget-wide v8, p2, v16

    add-double/2addr v8, v6

    aput-wide v8, p2, v16
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_c9} :catch_ca

    .line 951
    goto :goto_d5

    .line 950
    :catch_ca
    move-exception v0

    goto :goto_d5

    :catch_cc
    move-exception v0

    move-object/from16 v4, p1

    goto :goto_d5

    :catch_d0
    move-exception v0

    move-object/from16 v4, p1

    const/16 v16, 0x0

    .line 928
    :goto_d5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_a

    .line 953
    :cond_d9
    return-void
.end method

.method private static consoleSide(Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Side;
    .registers 17

    .line 460
    move-object/from16 v0, p0

    new-instance v1, Lcom/codearts/xhx/DumateProvider$Side;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/codearts/xhx/DumateProvider$Side;-><init>(Lcom/codearts/xhx/DumateProvider$1;)V

    .line 461
    const-string v3, "PC"

    iput-object v3, v1, Lcom/codearts/xhx/DumateProvider$Side;->name:Ljava/lang/String;

    .line 462
    const-string v3, "GET"

    const-string v4, "/api/dumate/points/loginBonusInfo"

    invoke-static {v3, v4, v0, v2}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v2

    .line 463
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "console GET status="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "null"

    if-nez v2, :cond_25

    move-object v5, v4

    goto :goto_2b

    :cond_25
    iget v5, v2, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :goto_2b
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " body="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ""

    if-nez v2, :cond_3b

    move-object v7, v6

    goto :goto_3d

    :cond_3b
    iget-object v7, v2, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    :goto_3d
    invoke-static {v7}, Lcom/codearts/xhx/DumateProvider;->trunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/codearts/xhx/DumateProvider;->log(Ljava/lang/String;)V

    .line 464
    invoke-static {v2}, Lcom/codearts/xhx/DumateProvider;->parseStatus(Lcom/codearts/xhx/DumateProvider$Resp;)Lorg/json/JSONObject;

    move-result-object v2

    .line 465
    const-string v3, "invalid"

    if-nez v2, :cond_5b

    .line 466
    iput-object v3, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 467
    const-string v0, "\u767b\u5f55\u6001\u4e0d\u53ef\u8bfb\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55\u767e\u5ea6\u8d26\u53f7"

    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 468
    return-object v1

    .line 470
    :cond_5b
    const-string v7, "totalTimes"

    const/4 v8, 0x0

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v1, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    .line 471
    const-string v9, "hasIssued"

    invoke-virtual {v2, v9, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_75

    .line 472
    const-string v0, "done"

    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 473
    const-string v0, "PC \u7aef\u4eca\u65e5\u5df2\u7b7e"

    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 474
    return-object v1

    .line 476
    :cond_75
    const-string v10, "totalPoints"

    const-wide/16 v11, 0x0

    invoke-virtual {v2, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 477
    const-string v2, "/api/dumate/points/loginBonus"

    const-string v15, "{}"

    const-string v11, "POST"

    invoke-static {v11, v2, v0, v15}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v2

    .line 478
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "console POST status="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    if-nez v2, :cond_95

    goto :goto_9b

    :cond_95
    iget v4, v2, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_9b
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v2, :cond_a6

    goto :goto_a8

    :cond_a6
    iget-object v6, v2, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    :goto_a8
    invoke-static {v6}, Lcom/codearts/xhx/DumateProvider;->trunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/codearts/xhx/DumateProvider;->log(Ljava/lang/String;)V

    .line 479
    const-string v4, "fail"

    if-nez v2, :cond_c2

    .line 480
    iput-object v4, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 481
    const-string v0, "\u7f51\u7edc\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 482
    return-object v1

    .line 484
    :cond_c2
    iget v5, v2, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v6, 0x191

    if-eq v5, v6, :cond_12d

    iget v5, v2, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v6, 0x193

    if-eq v5, v6, :cond_12d

    iget-object v5, v2, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v5}, Lcom/codearts/xhx/DumateProvider;->isExpiredBody(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d7

    goto :goto_12d

    .line 489
    :cond_d7
    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 490
    if-eqz v0, :cond_122

    invoke-virtual {v0, v9, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_122

    .line 491
    const-string v2, "claimed"

    iput-object v2, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 492
    const-wide/16 v2, 0x0

    invoke-virtual {v0, v10, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    sub-double/2addr v2, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, v1, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    .line 493
    iget v2, v1, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    .line 494
    iget v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    if-lez v0, :cond_11d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PC \u7aef +"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v1, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_11f

    :cond_11d
    const-string v0, "PC \u7aef\u5df2\u7b7e"

    :goto_11f
    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 495
    return-object v1

    .line 497
    :cond_122
    iput-object v4, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 498
    iget-object v0, v2, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->parseFailMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 499
    return-object v1

    .line 485
    :cond_12d
    :goto_12d
    iput-object v3, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 486
    iget-object v0, v2, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->expiredMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 487
    return-object v1
.end method

.method private static cookieHeader(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 224
    if-eqz p0, :cond_90

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_90

    .line 225
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 226
    const-string v1, ";\\s*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_18
    if-ge v3, v1, :cond_8b

    aget-object v4, p0, v3

    .line 227
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 228
    if-gtz v6, :cond_25

    goto :goto_88

    .line 229
    :cond_25
    invoke-virtual {v4, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 230
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 231
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const-string v8, "\""

    const/4 v9, 0x1

    if-le v6, v9, :cond_55

    invoke-virtual {v4, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-virtual {v4, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_55

    .line 232
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v9

    invoke-virtual {v4, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 234
    :cond_55
    const-string v6, ".*[:|;=\\s].*"

    invoke-virtual {v4, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_72

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 235
    :cond_72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_7d

    const-string v6, "; "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    :cond_7d
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    :goto_88
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 238
    :cond_8b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 224
    :cond_90
    :goto_90
    const-string p0, ""

    return-object p0
.end method

.method private static cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 192
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 193
    :cond_5
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 194
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_3b

    aget-object v4, p0, v3

    .line 195
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 196
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 197
    if-gtz v5, :cond_1f

    goto :goto_38

    .line 198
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

    .line 194
    :cond_38
    :goto_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 200
    :cond_3b
    return-object v0
.end method

.method public static credentialSummary(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 706
    const-string v6, "csrfToken"

    const-string v7, "csrftoken"

    const-string v0, "bce-sessionid"

    const-string v1, "bce-long-term-sessionid"

    const-string v2, "bce-user-info"

    const-string v3, "BDUSS"

    const-string v4, "BDUSS_BFESS"

    const-string v5, "STOKEN"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 708
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 709
    const/4 v2, 0x0

    :goto_1a
    const/16 v3, 0x8

    if-ge v2, v3, :cond_44

    aget-object v3, v0, v2

    .line 710
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2b

    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 711
    :cond_2b
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p0, v3}, Lcom/codearts/xhx/DumateProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3c

    const-string v3, "=\u7f3a"

    goto :goto_3e

    :cond_3c
    const-string v3, "=\u6709"

    :goto_3e
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 709
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 714
    :cond_44
    const-string v0, ",csrf\u5934\u957f\u5ea6="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->csrfToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 715
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static csrfToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 215
    const-string v0, "bce-user-info"

    invoke-static {p0, v0}, Lcom/codearts/xhx/DumateProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 216
    if-nez p0, :ret

    const-string p0, ""

    :ret
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :stripped

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v1, 0x22

    if-ne v2, v1, :stripped

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v1, :stripped

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :stripped
    return-object p0
.end method

.method public static desktopSummary(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 864
    const-string v0, "\u65e0"

    if-eqz p0, :cond_80

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_80

    .line 865
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 866
    nop

    .line 867
    const-string v2, ";\\s*"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1c
    if-ge v4, v2, :cond_74

    aget-object v6, p0, v4

    .line 868
    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 869
    if-lez v7, :cond_31

    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    goto :goto_35

    :cond_31
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 870
    :goto_35
    if-lez v7, :cond_3f

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x1

    goto :goto_40

    :cond_3f
    move v6, v3

    .line 871
    :goto_40
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_47

    goto :goto_71

    .line 872
    :cond_47
    const/16 v7, 0x8

    if-lt v5, v7, :cond_51

    const-string p0, ",\u2026"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_74

    .line 873
    :cond_51
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_5c

    const/16 v7, 0x2c

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 874
    :cond_5c
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x28

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x29

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 875
    add-int/lit8 v5, v5, 0x1

    .line 867
    :goto_71
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 877
    :cond_74
    :goto_74
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_7b

    goto :goto_7f

    :cond_7b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_7f
    return-object v0

    .line 864
    :cond_80
    :goto_80
    return-object v0
.end method

.method static deviceId(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 300
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_13

    if-nez p0, :cond_f

    move-object p0, v2

    :cond_f
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 302
    :cond_13
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dumdev_"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v3, 0x10

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 303
    sget-object v0, Lcom/codearts/xhx/DumateProvider;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_37

    move-object v0, v2

    goto :goto_3d

    :cond_37
    sget-object v0, Lcom/codearts/xhx/DumateProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 304
    :goto_3d
    if-eqz v0, :cond_45

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 305
    :cond_45
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "qianfan"

    invoke-static {v0, v1}, Lcom/codearts/xhx/DumateProvider;->hmacHex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 306
    sget-object v1, Lcom/codearts/xhx/DumateProvider;->sp:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_6a

    sget-object v1, Lcom/codearts/xhx/DumateProvider;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 308
    :cond_6a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1|windows."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static diag(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 384
    const-string v0, "GET"

    const-string v1, "/api/dumate/user/info"

    const/4 v2, 0x0

    invoke-static {v0, v1, p0, v2}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v1

    .line 385
    const-string v3, "/api/dumate/points/loginBonusInfo"

    invoke-static {v0, v3, p0, v2}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v4

    .line 386
    const-string v5, "/api/dumate/points/quota_overview?timezone=Asia%2FShanghai&clientType=desktop&ignoreLoginBonus=true"

    invoke-static {v0, v5, p0, v2}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v5

    .line 387
    const-string v6, "BDUSS"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/codearts/xhx/DumateProvider;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_42

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " | web="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/codearts/xhx/DumateProvider;->WEB_BASES:[Ljava/lang/String;

    const/4 v8, 0x0

    aget-object v7, v7, v8

    invoke-static {v7, v0, v3, p0, v2}, Lcom/codearts/xhx/DumateProvider;->webCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->fmt(Lcom/codearts/xhx/DumateProvider$Resp;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_44

    :cond_42
    const-string p0, ""

    .line 388
    :goto_44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "user/info="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/codearts/xhx/DumateProvider;->fmt(Lcom/codearts/xhx/DumateProvider$Resp;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | loginBonusInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4}, Lcom/codearts/xhx/DumateProvider;->fmt(Lcom/codearts/xhx/DumateProvider$Resp;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | quota="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5}, Lcom/codearts/xhx/DumateProvider;->fmt(Lcom/codearts/xhx/DumateProvider$Resp;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static expiredMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 580
    if-eqz p0, :cond_15

    const-string v0, "\u8fc7\u671f"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "\u91cd\u65b0\u767b\u5f55"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_15

    .line 581
    :cond_12
    const-string p0, "\u767b\u5f55\u5df2\u8fc7\u671f\uff0c\u8bf7\u5728\u672c\u6a21\u5757\u91cd\u65b0\u767b\u5f55"

    return-object p0

    .line 583
    :cond_15
    const-string p0, "\u767b\u5f55\u6001\u5df2\u5931\u6548\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    return-object p0
.end method

.method public static expiryItems(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 1

    .line 969
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->quota(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->expiryItems(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static expiryItems(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .registers 13

    .line 974
    const-string v0, "name"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 975
    if-nez p0, :cond_a

    return-object v1

    .line 976
    :cond_a
    const-string v2, "packs"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 977
    if-nez p0, :cond_13

    return-object v1

    .line 978
    :cond_13
    const/4 v2, 0x0

    :goto_14
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_58

    .line 979
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 980
    if-nez v3, :cond_21

    goto :goto_55

    .line 981
    :cond_21
    const-string v4, ""

    const-string v5, "expire"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 982
    const-string v6, "points"

    const-wide/16 v7, 0x0

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 983
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_55

    cmp-long v7, v9, v7

    if-gtz v7, :cond_3c

    goto :goto_55

    .line 985
    :cond_3c
    :try_start_3c
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 986
    const-string v8, "\u79ef\u5206\u5305"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 987
    invoke-virtual {v7, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 988
    invoke-virtual {v7, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 989
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_53} :catch_54

    .line 991
    goto :goto_55

    .line 990
    :catch_54
    move-exception v3

    .line 978
    :cond_55
    :goto_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 993
    :cond_58
    return-object v1
.end method

.method private static varargs first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 350
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 351
    :cond_5
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_23

    aget-object v3, p1, v2

    .line 352
    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 353
    if-eqz v3, :cond_20

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    return-object v3

    .line 351
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 355
    :cond_23
    return-object v0
.end method

.method private static fmt(Lcom/codearts/xhx/DumateProvider$Resp;)Ljava/lang/String;
    .registers 4

    .line 392
    if-nez p0, :cond_5

    const-string p0, "null"

    return-object p0

    .line 393
    :cond_5
    iget-object v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, ""

    goto :goto_1c

    :cond_c
    iget-object v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 394
    :goto_1c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1f4

    if-le v1, v2, :cond_29

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 395
    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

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

.method private static varargs hasAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    .line 420
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 421
    :cond_4
    array-length v1, p1

    move v2, v0

    :goto_6
    if-ge v2, v1, :cond_19

    aget-object v3, p1, v2

    .line 422
    invoke-static {p0, v3}, Lcom/codearts/xhx/DumateProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_16

    const/4 p0, 0x1

    return p0

    .line 421
    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 424
    :cond_19
    return v0
.end method

.method public static hasFullSession(Ljava/lang/String;)Z
    .registers 3

    .line 317
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1c

    .line 318
    :cond_a
    const-string v1, "BDUSS="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "bce-user-info="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    :cond_1b
    return v0

    .line 317
    :cond_1c
    :goto_1c
    return v0
.end method

.method public static hasLogin(Ljava/lang/String;)Z
    .registers 3

    .line 323
    const/4 v0, 0x0

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_24

    .line 324
    :cond_a
    const-string v1, "BDUSS="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string v1, "bce-sessionid="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string v1, "STOKEN="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_23

    :cond_22
    const/4 v0, 0x1

    :cond_23
    return v0

    .line 323
    :cond_24
    :goto_24
    return v0
.end method

.method private static hmacHex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 284
    const-string v0, "UTF-8"

    const-string v1, "HmacSHA256"

    const/4 v2, 0x0

    :try_start_5
    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v3

    .line 285
    new-instance v4, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v4, v5, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v3, v4}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 286
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v0

    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 288
    array-length v3, v0

    move v4, v2

    :goto_24
    if-ge v4, v3, :cond_3c

    aget-byte v5, v0, v4

    const-string v6, "%02x"

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    .line 289
    :cond_3c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_40} :catch_41

    return-object p0

    .line 290
    :catch_41
    move-exception v0

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/codearts/xhx/DumateProvider;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x40

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init(Landroid/content/SharedPreferences;)V
    .registers 1

    .line 71
    sput-object p0, Lcom/codearts/xhx/DumateProvider;->sp:Landroid/content/SharedPreferences;

    .line 72
    return-void
.end method

.method private static isExpiredBody(Ljava/lang/String;)Z
    .registers 3

    .line 377
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 378
    :cond_4
    const-string v1, "\u767b\u5f55\u51ed\u8bc1\u5df2\u8fc7\u671f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "\u8bf7\u91cd\u65b0\u767b\u5f55"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    .line 379
    const-string v1, "Unauthorized"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "not logged in"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_25

    :cond_24
    const/4 v0, 0x1

    .line 378
    :cond_25
    return v0
.end method

.method private static log(Ljava/lang/String;)V
    .registers 2

    .line 399
    :try_start_0
    const-string v0, "XHXAPP"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception p0

    .line 400
    :goto_7
    return-void
.end method

.method public static packs(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 2

    .line 720
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->quota(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 721
    if-nez p0, :cond_c

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0

    .line 722
    :cond_c
    const-string v0, "packs"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 723
    if-nez p0, :cond_19

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    :cond_19
    return-object p0
.end method

.method public static packsLine(Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 10

    .line 728
    if-eqz p0, :cond_54

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_54

    .line 729
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 730
    nop

    .line 731
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v4, v1

    :goto_13
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_38

    .line 732
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 733
    if-nez v6, :cond_20

    goto :goto_35

    .line 734
    :cond_20
    const-string v7, "points"

    invoke-virtual {v6, v7, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 735
    add-long/2addr v4, v6

    .line 736
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_32

    const-string v8, " / "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    :cond_32
    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 731
    :goto_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 739
    :cond_38
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff0c\u5408\u8ba1 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 728
    :cond_54
    :goto_54
    const-string p0, "\u65e0"

    return-object p0
.end method

.method public static parseDesktopCookieText(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 784
    const-string v0, "="

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p0, :cond_ed

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_12

    goto/16 :goto_ed

    .line 788
    :cond_12
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 789
    nop

    .line 790
    const-string v3, "{"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "["

    if-nez v3, :cond_2e

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_2e

    .line 824
    :cond_28
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_b2

    .line 792
    :cond_2e
    :goto_2e
    :try_start_2e
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 793
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->serializeCookies(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_b1

    .line 795
    :cond_3f
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 796
    const-string p0, "cookies"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 797
    if-nez p0, :cond_52

    const-string p0, "Cookies"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 798
    :cond_52
    if-nez p0, :cond_5a

    const-string p0, "cookie"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 799
    :cond_5a
    instance-of v4, p0, Lorg/json/JSONArray;

    if-eqz v4, :cond_65

    .line 800
    check-cast p0, Lorg/json/JSONArray;

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->serializeCookies(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    goto :goto_b1

    .line 801
    :cond_65
    instance-of v4, p0, Ljava/lang/String;

    if-eqz v4, :cond_92

    .line 802
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 803
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_82

    const-string v3, ";"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_82

    .line 804
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_8c

    .line 805
    :cond_82
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 806
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 813
    :goto_8c
    goto :goto_b1

    .line 809
    :cond_8d
    const-string p0, "auth.json \u91cc\u7684 cookies \u662f\u52a0\u5bc6\u7684\uff08\u9700\u8981\u540c\u76ee\u5f55 .cookie-key\uff09\uff0c\u8bf7\u6539\u7528\u300c\u76f4\u63a5\u7c98\u8d34 cookie \u5b57\u7b26\u4e32\u300d"

    aput-object p0, p1, v2

    .line 811
    return-object v1

    .line 813
    :cond_92
    const-string p0, "name"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_af

    const-string p0, "value"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_af

    .line 814
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 815
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 816
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->serializeCookies(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object p0
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_ae} :catch_d2

    goto :goto_b1

    .line 822
    :cond_af
    const-string p0, ""

    :goto_b1
    nop

    .line 826
    :goto_b2
    if-eqz p0, :cond_cd

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_bb

    goto :goto_cd

    .line 830
    :cond_bb
    const-string v0, "bce-sessionid"

    invoke-static {p0, v0}, Lcom/codearts/xhx/DumateProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_cc

    .line 831
    const-string p0, "\u7f3a\u5c11 bce-sessionid\uff08\u684c\u9762\u4f1a\u8bdd\u5fc5\u9700\uff09\uff0c\u8bf7\u786e\u8ba4\u590d\u5236\u7684\u662f console.bce.baidu.com \u7684\u767b\u5f55\u6001"

    aput-object p0, p1, v2

    .line 832
    return-object v1

    .line 834
    :cond_cc
    return-object p0

    .line 827
    :cond_cd
    :goto_cd
    const-string p0, "\u6ca1\u6709\u89e3\u6790\u51fa cookie"

    aput-object p0, p1, v2

    .line 828
    return-object v1

    .line 819
    :catch_d2
    move-exception p0

    .line 820
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "JSON \u89e3\u6790\u5931\u8d25\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v2

    .line 821
    return-object v1

    .line 785
    :cond_ed
    :goto_ed
    const-string p0, "\u5185\u5bb9\u4e3a\u7a7a"

    aput-object p0, p1, v2

    .line 786
    return-object v1
.end method

.method private static parseFailMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 587
    const-string v0, "code"

    const-string v1, "message"

    if-nez p0, :cond_9

    const-string p0, "\u7ad9\u70b9\u65e0\u54cd\u5e94\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    return-object p0

    .line 589
    :cond_9
    :try_start_9
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 590
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_12} :catch_60

    .line 591
    const-string v4, ""

    if-nez v3, :cond_1b

    :try_start_16
    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_21

    :cond_1b
    const-string v1, "global"

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 592
    :goto_21
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7ad9\u70b9\u62d2\u7edd\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 593
    :cond_3b
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7ad9\u70b9\u62d2\u7edd\uff08code "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_5e} :catch_60

    return-object p0

    .line 595
    :cond_5f
    goto :goto_61

    .line 594
    :catch_60
    move-exception v0

    .line 596
    :goto_61
    const-string v0, "\u9a8c\u8bc1\u7801"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_75

    const-string v0, "captcha"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_72

    goto :goto_75

    .line 597
    :cond_72
    const-string p0, "\u7b7e\u5230\u672a\u786e\u8ba4\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    goto :goto_77

    .line 596
    :cond_75
    :goto_75
    const-string p0, "\u7ad9\u70b9\u8981\u6c42\u9a8c\u8bc1\u7801\uff0c\u8bf7\u5230\u5b98\u65b9 App \u624b\u52a8\u7b7e\u5230"

    :goto_77
    return-object p0
.end method

.method private static parseStatus(Lcom/codearts/xhx/DumateProvider$Resp;)Lorg/json/JSONObject;
    .registers 8

    .line 433
    const-string v0, "totalPoints"

    const-string v1, "hasIssued"

    const/4 v2, 0x0

    if-eqz p0, :cond_5a

    iget v3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_5a

    iget-object v3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    if-nez v3, :cond_12

    goto :goto_5a

    .line 435
    :cond_12
    :try_start_12
    new-instance v3, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 436
    const-string p0, "data"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 437
    if-nez p0, :cond_27

    const-string p0, "result"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 438
    :cond_27
    if-nez p0, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v3, p0

    .line 439
    :goto_2b
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_2f} :catch_58

    const-string v4, "totalTimes"

    if-nez p0, :cond_3a

    :try_start_33
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3a

    return-object v2

    .line 440
    :cond_3a
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 441
    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {p0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 442
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 443
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v0, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-virtual {p0, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_57} :catch_58

    .line 444
    return-object p0

    .line 445
    :catch_58
    move-exception p0

    .line 446
    return-object v2

    .line 433
    :cond_5a
    :goto_5a
    return-object v2
.end method

.method public static precheckDesktop(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 885
    const-string v0, "/api/dumate/points/loginBonusInfo"

    const/4 v1, 0x0

    const-string v2, "GET"

    invoke-static {v2, v0, p0, v1}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v0

    .line 886
    if-nez v0, :cond_e

    const-string p0, "\u9884\u68c0\u5931\u8d25\uff1a\u7f51\u7edc\u4e0d\u53ef\u8fbe"

    return-object p0

    .line 887
    :cond_e
    iget v1, v0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v2, 0x191

    const-string v3, "\u9884\u68c0\u5931\u8d25\uff1aHTTP "

    if-eq v1, v2, :cond_a6

    iget v1, v0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v2, 0x193

    if-ne v1, v2, :cond_1e

    goto/16 :goto_a6

    .line 888
    :cond_1e
    iget v1, v0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_38

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 889
    :cond_38
    iget-object v1, v0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v1}, Lcom/codearts/xhx/DumateProvider;->isExpiredBody(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_43

    const-string p0, "\u9884\u68c0\u5931\u8d25\uff1a\u4f1a\u8bdd\u88ab\u7ad9\u70b9\u5224\u5b9a\u8fc7\u671f"

    return-object p0

    .line 890
    :cond_43
    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->parseStatus(Lcom/codearts/xhx/DumateProvider$Resp;)Lorg/json/JSONObject;

    move-result-object v0

    .line 891
    if-nez v0, :cond_4c

    const-string p0, "\u9884\u68c0\u5931\u8d25\uff1a\u54cd\u5e94\u4e0d\u53ef\u89e3\u6790"

    return-object p0

    .line 892
    :cond_4c
    const-string v1, "totalPoints"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    .line 893
    const-string v3, "totalTimes"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 894
    const-string v5, "hasIssued"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 895
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->packs(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 896
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u9884\u68c0\u901a\u8fc7\uff1aHTTP 200 \u00b7 \u7d2f\u8ba1 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u5929 \u00b7 \u4eca\u65e5"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_83

    const-string v0, "\u5df2\u9886"

    goto :goto_85

    :cond_83
    const-string v0, "\u672a\u9886"

    :goto_85
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 \u79ef\u5206\u5305 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 897
    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->packsLine(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u00b7 \u7d2f\u8ba1\u79ef\u5206 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 896
    return-object p0

    .line 887
    :cond_a6
    :goto_a6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff08\u4f1a\u8bdd\u65e0\u6548\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 12

    .line 329
    const-string v0, "GET"

    const-string v1, "/api/dumate/user/info"

    const/4 v2, 0x0

    invoke-static {v0, v1, p0, v2}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object p0

    .line 330
    if-eqz p0, :cond_85

    iget v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_85

    iget-object v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_16

    goto :goto_85

    .line 332
    :cond_16
    :try_start_16
    new-instance v0, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 333
    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 334
    if-nez p0, :cond_2b

    const-string p0, "result"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 335
    :cond_2b
    if-nez p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, p0

    .line 336
    :goto_2f
    const-string v3, "bceAccountId"

    const-string v4, "accountId"

    const-string v5, "uid"

    const-string v6, "userId"

    const-string v7, "user_id"

    const-string v8, "passportId"

    const-string v9, "account"

    const-string v10, "id"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/codearts/xhx/DumateProvider;->first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 337
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_65

    .line 338
    const-string v1, "userInfo"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 339
    if-eqz v1, :cond_65

    const-string p0, "uid"

    const-string v3, "userId"

    const-string v4, "accountId"

    const-string v5, "id"

    filled-new-array {p0, v3, v4, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/codearts/xhx/DumateProvider;->first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 341
    :cond_65
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6c

    return-object v2

    .line 342
    :cond_6c
    const-string v1, "userName"

    const-string v3, "displayName"

    const-string v4, "nickname"

    const-string v5, "name"

    const-string v6, "accountName"

    filled-new-array {v1, v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/codearts/xhx/DumateProvider;->first(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 343
    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_82} :catch_83

    return-object p0

    .line 344
    :catch_83
    move-exception v0

    .line 345
    return-object v2

    .line 330
    :cond_85
    :goto_85
    return-object v2
.end method

.method public static proxyInfo()Ljava/lang/String;
    .registers 3

    .line 411
    :try_start_0
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v0

    .line 412
    new-instance v1, Ljava/net/URI;

    const-string v2, "https://dumate.baidu.com"

    invoke-direct {v1, v2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object v0

    .line 413
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return-object v0

    .line 414
    :catchall_14
    move-exception v0

    .line 415
    const-string v0, "n/a"

    return-object v0
.end method

.method public static quota(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 9

    .line 902
    const-string v0, "GET"

    const-string v1, "/api/dumate/points/quota_overview?timezone=Asia%2FShanghai&clientType=desktop&ignoreLoginBonus=true"

    const/4 v2, 0x0

    invoke-static {v0, v1, p0, v2}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object p0

    .line 903
    if-eqz p0, :cond_85

    iget v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_85

    iget-object v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_16

    goto :goto_85

    .line 905
    :cond_16
    :try_start_16
    new-instance v0, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 906
    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 907
    if-nez p0, :cond_2b

    const-string p0, "result"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 908
    :cond_2b
    if-nez p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, p0

    .line 909
    :goto_2f
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 910
    const-string v1, "total"

    const-string v3, "totalPoints"

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    invoke-virtual {p0, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 911
    const-string v1, "used"

    const-string v3, "usedPoints"

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    invoke-virtual {p0, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 912
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 913
    const/4 v3, 0x1

    new-array v6, v3, [D

    const/4 v7, 0x0

    aput-wide v4, v6, v7

    .line 914
    const-string v4, "subscription"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4, v1, v6}, Lcom/codearts/xhx/DumateProvider;->collectPacks(Lorg/json/JSONArray;Lorg/json/JSONArray;[D)V

    .line 915
    const-string v4, "incremental"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, v1, v6}, Lcom/codearts/xhx/DumateProvider;->collectPacks(Lorg/json/JSONArray;Lorg/json/JSONArray;[D)V

    .line 916
    const-string v0, "packs"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 917
    const-string v0, "pooled"

    aget-wide v4, v6, v7

    invoke-virtual {p0, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 918
    const-string v0, "pooledValid"

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_7e

    goto :goto_7f

    :cond_7e
    move v3, v7

    :goto_7f
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_82} :catch_83

    .line 919
    return-object p0

    .line 920
    :catch_83
    move-exception p0

    .line 921
    return-object v2

    .line 903
    :cond_85
    :goto_85
    return-object v2
.end method

.method private static serializeCookies(Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 11

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 840
    nop

    .line 841
    const/4 v1, 0x0

    :goto_7
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_c2

    .line 842
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 843
    if-nez v2, :cond_15

    goto/16 :goto_be

    .line 844
    :cond_15
    const-string v3, "name"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 845
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_29

    goto/16 :goto_be

    .line 846
    :cond_29
    const-string v5, "domain"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 847
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_66

    .line 848
    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_46

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 849
    :cond_46
    const-string v8, "console.bce.baidu.com"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_66

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_66

    goto :goto_be

    .line 851
    :cond_66
    const-string v5, "value"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 852
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "\""

    if-le v4, v7, :cond_89

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_89

    invoke-virtual {v2, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_89

    .line 853
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v7

    invoke-virtual {v2, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 855
    :cond_89
    const-string v4, ".*[:|;=\\s].*"

    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 856
    :cond_a6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_b1

    const-string v4, "; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 857
    :cond_b1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 841
    :goto_be
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_7

    .line 859
    :cond_c2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sha1(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 272
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 273
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 275
    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_2f

    aget-byte v3, p0, v2

    const-string v4, "%02x"

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 276
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_33} :catch_34

    return-object p0

    .line 277
    :catch_34
    move-exception p0

    .line 278
    const-string p0, "0000000000000000000000000000000000000000"

    return-object p0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 360
    const-string v0, "/api/dumate/points/loginBonusInfo"

    const/4 v1, 0x0

    const-string v2, "GET"

    invoke-static {v2, v0, p0, v1}, Lcom/codearts/xhx/DumateProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object p0

    .line 361
    const-string v0, "error"

    if-nez p0, :cond_e

    return-object v0

    .line 362
    :cond_e
    iget v1, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v2, 0x191

    const-string v3, "invalid"

    if-eq v1, v2, :cond_68

    iget v1, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v2, 0x193

    if-ne v1, v2, :cond_1d

    goto :goto_68

    .line 363
    :cond_1d
    iget v1, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_67

    iget-object v1, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_28

    goto :goto_67

    .line 364
    :cond_28
    iget-object v1, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v1}, Lcom/codearts/xhx/DumateProvider;->isExpiredBody(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    return-object v3

    .line 366
    :cond_31
    :try_start_31
    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 367
    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 368
    if-nez p0, :cond_46

    const-string p0, "result"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 369
    :cond_46
    if-nez p0, :cond_49

    goto :goto_4a

    :cond_49
    move-object v1, p0

    .line 370
    :goto_4a
    const-string p0, "hasIssued"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_62

    const-string p0, "totalTimes"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_62

    const-string p0, "totalPoints"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_64

    :cond_62
    const-string v0, "ok"
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_64} :catch_65

    :cond_64
    return-object v0

    .line 371
    :catch_65
    move-exception p0

    .line 372
    return-object v0

    .line 363
    :cond_67
    :goto_67
    return-object v0

    .line 362
    :cond_68
    :goto_68
    return-object v3
.end method

.method private static trunc(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 403
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 404
    :cond_5
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 405
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xdc

    if-le v0, v1, :cond_20

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_20
    return-object p0
.end method

.method private static uidOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 243
    const-string v0, "bce-user-info"

    invoke-static {p0, v0}, Lcom/codearts/xhx/DumateProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 244
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_f

    return-object v1

    .line 247
    :cond_f
    :try_start_f
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_15} :catch_16

    .line 250
    goto :goto_18

    .line 248
    :catch_16
    move-exception v0

    .line 249
    nop

    .line 251
    :goto_18
    const-string v0, "uid"

    const-string v2, "passportId"

    const-string v3, "bceAccountId"

    const-string v4, "accountId"

    filled-new-array {v3, v4, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 252
    const/4 v2, 0x0

    :goto_25
    const/4 v3, 0x4

    if-ge v2, v3, :cond_99

    aget-object v3, v0, v2

    .line 253
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 254
    if-gez v3, :cond_48

    goto :goto_96

    .line 255
    :cond_48
    const/16 v4, 0x3a

    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 256
    if-gez v3, :cond_51

    goto :goto_96

    .line 257
    :cond_51
    add-int/lit8 v3, v3, 0x1

    .line 258
    :goto_53
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x22

    const/16 v6, 0x20

    if-ge v3, v4, :cond_6c

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v6, :cond_69

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v5, :cond_6c

    :cond_69
    add-int/lit8 v3, v3, 0x1

    goto :goto_53

    .line 259
    :cond_6c
    move v4, v3

    .line 260
    :goto_6d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v4, v7, :cond_8f

    .line 261
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 262
    if-eq v7, v5, :cond_8f

    const/16 v8, 0x2c

    if-eq v7, v8, :cond_8f

    const/16 v8, 0x7d

    if-eq v7, v8, :cond_8f

    const/16 v8, 0x26

    if-eq v7, v8, :cond_8f

    const/16 v8, 0x3b

    if-eq v7, v8, :cond_8f

    if-ne v7, v6, :cond_8c

    goto :goto_8f

    .line 263
    :cond_8c
    add-int/lit8 v4, v4, 0x1

    .line 264
    goto :goto_6d

    .line 265
    :cond_8f
    :goto_8f
    if-le v4, v3, :cond_96

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 252
    :cond_96
    :goto_96
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 267
    :cond_99
    return-object v1
.end method

.method private static webCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;
    .registers 10

    .line 142
    const-string v0, "application/json"

    .line 143
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 145
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    sget-object p2, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v2, p2}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p2

    check-cast p2, Ljava/net/HttpURLConnection;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_24} :catch_131
    .catchall {:try_start_6 .. :try_end_24} :catchall_12a

    .line 146
    :try_start_24
    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 147
    const/16 v2, 0x3a98

    invoke-virtual {p2, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 148
    const/16 v2, 0x4e20

    invoke-virtual {p2, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 149
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 150
    const-string v3, "Accept"

    invoke-virtual {p2, v3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) DuMate/1.0.100 Chrome/150.0.7871.114 Electron/43.1.1 Safari/537.36"

    invoke-virtual {p2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v3, "Origin"

    invoke-virtual {p2, v3, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    const-string v3, "Referer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "/"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, v3, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "X-Requested-With"

    const-string v3, "XMLHttpRequest"

    invoke-virtual {p2, p0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string p0, "dumate-version"

    const-string v3, "1.0.0"

    invoke-virtual {p2, p0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    const-string p0, "x-dumate-client-type"

    const-string v3, "web"

    invoke-virtual {p2, p0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    const-string p0, "x-dumate-device-id"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "1|web."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, p0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-static {p3}, Lcom/codearts/xhx/DumateProvider;->webCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 158
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b4

    .line 159
    const-string v3, "Cookie"

    invoke-static {p0}, Lcom/codearts/xhx/DumateProvider;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, v3, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-static {p3}, Lcom/codearts/xhx/DumateProvider;->csrfToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a9

    invoke-static {p3}, Lcom/codearts/xhx/DumateProvider;->uidOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 162
    :cond_a9
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_b4

    const-string p3, "csrftoken"

    invoke-virtual {p2, p3, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    :cond_b4
    const-string p0, "POST"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_ba} :catch_128
    .catchall {:try_start_24 .. :try_end_ba} :catchall_125

    const-string p1, "UTF-8"

    if-eqz p0, :cond_e1

    .line 165
    :try_start_be
    const-string p0, "Content-Type"

    invoke-virtual {p2, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 167
    if-nez p4, :cond_cb

    const-string p4, "{}"

    :cond_cb
    invoke-virtual {p4, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 168
    array-length p3, p0

    invoke-virtual {p2, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 169
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/io/OutputStream;->write([B)V

    .line 170
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 172
    :cond_e1
    new-instance p0, Lcom/codearts/xhx/DumateProvider$Resp;

    invoke-direct {p0}, Lcom/codearts/xhx/DumateProvider$Resp;-><init>()V

    .line 173
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    iput p3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    .line 174
    iget p3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 p4, 0x190

    if-lt p3, p4, :cond_f7

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_fb

    :cond_f7
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    .line 175
    :goto_fb
    if-eqz p3, :cond_11e

    .line 176
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 177
    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 179
    :goto_106
    invoke-virtual {p3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_110

    invoke-virtual {p4, v0, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_106

    .line 180
    :cond_110
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 181
    new-instance p3, Ljava/lang/String;

    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p4

    invoke-direct {p3, p4, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object p3, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_11e} :catch_128
    .catchall {:try_start_be .. :try_end_11e} :catchall_125

    .line 183
    :cond_11e
    nop

    .line 187
    if-eqz p2, :cond_124

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 183
    :cond_124
    return-object p0

    .line 187
    :catchall_125
    move-exception p0

    move-object v1, p2

    goto :goto_12b

    .line 184
    :catch_128
    move-exception p0

    goto :goto_133

    .line 187
    :catchall_12a
    move-exception p0

    :goto_12b
    if-eqz v1, :cond_130

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 188
    :cond_130
    throw p0

    .line 184
    :catch_131
    move-exception p0

    move-object p2, v1

    .line 185
    :goto_133
    nop

    .line 187
    if-eqz p2, :cond_139

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 185
    :cond_139
    return-object v1
.end method

.method private static webCookie(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 206
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    return-object p0
.end method

.method private static webSide(Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Side;
    .registers 19

    .line 507
    new-instance v0, Lcom/codearts/xhx/DumateProvider$Side;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/codearts/xhx/DumateProvider$Side;-><init>(Lcom/codearts/xhx/DumateProvider$1;)V

    .line 508
    const-string v1, "\u7f51\u9875"

    iput-object v1, v0, Lcom/codearts/xhx/DumateProvider$Side;->name:Ljava/lang/String;

    .line 509
    const-string v1, "fail"

    iput-object v1, v0, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 510
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 511
    nop

    .line 512
    nop

    .line 513
    sget-object v3, Lcom/codearts/xhx/DumateProvider;->WEB_BASES:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    :goto_1e
    const-string v11, "invalid"

    const-string v12, "done"

    const-string v13, "claimed"

    if-ge v5, v4, :cond_92

    aget-object v14, v3, v5

    .line 514
    move-object/from16 v15, p0

    move-object/from16 v16, v1

    invoke-static {v14, v15}, Lcom/codearts/xhx/DumateProvider;->webSideOnce(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Side;

    move-result-object v1

    .line 515
    move-object/from16 v17, v3

    const-string v3, "dumate.cn"

    invoke-virtual {v14, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3d

    const-string v3, "\u7f51\u9875\u7aef(www.dumate.cn)"

    goto :goto_3f

    :cond_3d
    const-string v3, "\u7f51\u9875\u7aef(dumate.baidu.com)"

    .line 516
    :goto_3f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    if-lez v14, :cond_4a

    const-string v14, "\uff1b"

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    :cond_4a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v14, 0xff1a

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v14, v1, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    iget-object v3, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v13, 0x1

    if-eqz v3, :cond_70

    .line 519
    nop

    .line 520
    iget v3, v1, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    add-int/2addr v6, v3

    .line 521
    iget v1, v1, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v7, v1

    move v8, v13

    goto :goto_8b

    .line 522
    :cond_70
    iget-object v3, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_82

    .line 523
    nop

    .line 524
    iget v1, v1, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v7, v1

    move v9, v13

    goto :goto_8b

    .line 525
    :cond_82
    iget-object v1, v1, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 526
    move v10, v13

    .line 513
    :cond_8b
    :goto_8b
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v16

    move-object/from16 v3, v17

    goto :goto_1e

    .line 529
    :cond_92
    move-object/from16 v16, v1

    iput v6, v0, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    .line 530
    iput v7, v0, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    .line 531
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 532
    if-eqz v8, :cond_a2

    move-object v1, v13

    goto :goto_ac

    :cond_a2
    if-eqz v9, :cond_a6

    move-object v1, v12

    goto :goto_ac

    :cond_a6
    if-eqz v10, :cond_aa

    move-object v1, v11

    goto :goto_ac

    :cond_aa
    move-object/from16 v1, v16

    :goto_ac
    iput-object v1, v0, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 533
    return-object v0
.end method

.method private static webSideOnce(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Side;
    .registers 21

    .line 537
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lcom/codearts/xhx/DumateProvider$Side;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/codearts/xhx/DumateProvider$Side;-><init>(Lcom/codearts/xhx/DumateProvider$1;)V

    .line 538
    const-string v4, "\u7f51\u9875"

    iput-object v4, v2, Lcom/codearts/xhx/DumateProvider$Side;->name:Ljava/lang/String;

    .line 539
    const-string v4, "GET"

    const-string v5, "/api/dumate/points/loginBonusInfo"

    invoke-static {v0, v4, v5, v1, v3}, Lcom/codearts/xhx/DumateProvider;->webCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v6

    .line 540
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "web["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "] status="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "null"

    if-nez v6, :cond_31

    move-object v9, v8

    goto :goto_37

    :cond_31
    iget v9, v6, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_37
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " body="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ""

    if-nez v6, :cond_47

    move-object v11, v10

    goto :goto_49

    :cond_47
    iget-object v11, v6, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    :goto_49
    invoke-static {v11}, Lcom/codearts/xhx/DumateProvider;->trunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/codearts/xhx/DumateProvider;->log(Ljava/lang/String;)V

    .line 541
    invoke-static {v6}, Lcom/codearts/xhx/DumateProvider;->parseStatus(Lcom/codearts/xhx/DumateProvider$Resp;)Lorg/json/JSONObject;

    move-result-object v6

    .line 542
    const-string v7, "fail"

    if-nez v6, :cond_67

    .line 543
    iput-object v7, v2, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 544
    const-string v0, "\u7f51\u9875\u7aef\u72b6\u6001\u4e0d\u53ef\u8bfb"

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 545
    return-object v2

    .line 547
    :cond_67
    const-string v11, "totalTimes"

    const/4 v12, 0x0

    invoke-virtual {v6, v11, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    iput v13, v2, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    .line 548
    const-string v13, "hasIssued"

    invoke-virtual {v6, v13, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_81

    .line 549
    const-string v0, "done"

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 550
    const-string v0, "\u7f51\u9875\u7aef\u4eca\u65e5\u5df2\u7b7e"

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 551
    return-object v2

    .line 553
    :cond_81
    const-string v14, "totalPoints"

    move-object/from16 v16, v13

    const-wide/16 v12, 0x0

    invoke-virtual {v6, v14, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v17

    .line 554
    const-string v6, "/api/dumate/points/loginBonus"

    const-string v15, "{}"

    const-string v12, "POST"

    invoke-static {v0, v12, v6, v1, v15}, Lcom/codearts/xhx/DumateProvider;->webCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v6

    .line 555
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "web POST status="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-nez v6, :cond_a3

    goto :goto_a9

    :cond_a3
    iget v8, v6, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :goto_a9
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-nez v6, :cond_b4

    goto :goto_b6

    :cond_b4
    iget-object v10, v6, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    :goto_b6
    invoke-static {v10}, Lcom/codearts/xhx/DumateProvider;->trunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/codearts/xhx/DumateProvider;->log(Ljava/lang/String;)V

    .line 556
    if-nez v6, :cond_ce

    .line 557
    iput-object v7, v2, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 558
    const-string v0, "\u7f51\u9875\u7aef\u7f51\u7edc\u5931\u8d25"

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 559
    return-object v2

    .line 561
    :cond_ce
    iget v8, v6, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v9, 0x191

    if-eq v8, v9, :cond_141

    iget v8, v6, Lcom/codearts/xhx/DumateProvider$Resp;->status:I

    const/16 v9, 0x193

    if-eq v8, v9, :cond_141

    iget-object v8, v6, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v8}, Lcom/codearts/xhx/DumateProvider;->isExpiredBody(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_e3

    goto :goto_141

    .line 566
    :cond_e3
    invoke-static {v0, v4, v5, v1, v3}, Lcom/codearts/xhx/DumateProvider;->webCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/DumateProvider$Resp;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->parseStatus(Lcom/codearts/xhx/DumateProvider$Resp;)Lorg/json/JSONObject;

    move-result-object v0

    .line 567
    if-eqz v0, :cond_136

    move-object/from16 v1, v16

    const/4 v15, 0x0

    invoke-virtual {v0, v1, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_136

    .line 568
    const-string v1, "claimed"

    iput-object v1, v2, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 569
    const-wide/16 v3, 0x0

    invoke-virtual {v0, v14, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    sub-double v3, v3, v17

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v1, v3

    iput v1, v2, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    .line 570
    iget v1, v2, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    invoke-virtual {v0, v11, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->streak:I

    .line 571
    iget v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    if-lez v0, :cond_131

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u9875\u7aef +"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v2, Lcom/codearts/xhx/DumateProvider$Side;->credit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_133

    :cond_131
    const-string v0, "\u7f51\u9875\u7aef\u5df2\u7b7e"

    :goto_133
    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 572
    return-object v2

    .line 574
    :cond_136
    iput-object v7, v2, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 575
    iget-object v0, v6, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->parseFailMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 576
    return-object v2

    .line 562
    :cond_141
    :goto_141
    const-string v0, "invalid"

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->outcome:Ljava/lang/String;

    .line 563
    iget-object v0, v6, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->expiredMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    .line 564
    return-object v2
.end method
