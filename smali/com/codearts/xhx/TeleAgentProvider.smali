.class public Lcom/codearts/xhx/TeleAgentProvider;
.super Ljava/lang/Object;
.source "TeleAgentProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/TeleAgentProvider$Resp;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "https://agent.teleai.com.cn/meter/super-agent/user/portal"

.field public static final HOME_URL:Ljava/lang/String; = "https://agent.teleai.com.cn/teleagent"

.field public static final ID:Ljava/lang/String; = "teleagent"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://agent.teleai.com.cn/teleagent"

.field public static final NAME:Ljava/lang/String; = "TeleAgent"

.field public static final SOURCE:Ljava/lang/String; = "\u684c\u9762\u7aef Cookie"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131 Safari/537.36"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static balance(Ljava/lang/String;)I
    .registers 7

    .line 129
    const-string v0, "current_points_balance"

    const-string v1, "pointsBalance"

    const-string v2, "/points/detail"

    invoke-static {v2, p0}, Lcom/codearts/xhx/TeleAgentProvider;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;

    move-result-object p0

    .line 130
    const/4 v2, -0x1

    if-eqz p0, :cond_4d

    iget v3, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_4d

    iget-object v3, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    if-nez v3, :cond_18

    goto :goto_4d

    .line 132
    :cond_18
    :try_start_18
    new-instance v3, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 133
    if-nez p0, :cond_28

    return v2

    .line 134
    :cond_28
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    if-eqz v3, :cond_3a

    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    .line 136
    :cond_3a
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-virtual {p0, v0, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_48} :catch_4b

    long-to-int p0, v0

    return p0

    .line 137
    :cond_4a
    return v2

    .line 138
    :catch_4b
    move-exception p0

    .line 139
    return v2

    .line 130
    :cond_4d
    :goto_4d
    return v2
.end method

.method public static bills(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 4

    .line 145
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->fetchDetail(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/TeleAgentProvider;->billsFrom(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :fallback

    return-object v0

    :fallback
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->fetchUserCenter(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/TeleAgentProvider;->billsFromCenter(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method private static fetchUserCenter(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    const-string v0, "/companyStore/userCenter"

    invoke-static {v0, p0}, Lcom/codearts/xhx/TeleAgentProvider;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :end

    iget v1, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :end

    iget-object v1, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    if-eqz v1, :end

    :try_start
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch

    return-object p0

    :catch
    :end
    return-object v0
.end method

.method private static billsFromCenter(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .registers 12

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :done

    const-string v1, "activities"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :done

    const/4 v2, 0x0

    :loop
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :done

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :next

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "kind"

    const-string v6, "package"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "name"

    const-string v6, "\u79ef\u5206\u5305"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "total_activity_points"

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v7, "remaining_activity_points"

    const-string v8, "balance"

    invoke-virtual {v3, v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    sub-int v8, v5, v7

    if-gez v8, :used_ok

    const/4 v8, 0x0

    :used_ok
    if-lez v5, :points_remain

    move v9, v5

    goto :points_ready

    :points_remain
    move v9, v7

    :points_ready
    const-string v10, "points"

    invoke-virtual {v4, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v10, "remaining"

    invoke-virtual {v4, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v10, "used"

    invoke-virtual {v4, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "grant"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "expire_days"

    const/4 v6, -0x1

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, ""

    if-ltz v5, :expire_done

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5269\u4f59 "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, " \u5929"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :expire_done
    const-string v10, "expire"

    invoke-virtual {v4, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "source"

    const-string v5, "\u79ef\u5206\u6d3b\u52a8"

    invoke-virtual {v4, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :done
    return-object v0
.end method

.method public static billsFrom(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .registers 11

    .line 161
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 162
    if-nez p0, :cond_8

    return-object v0

    .line 164
    :cond_8
    const/4 v1, 0x0

    if-nez p0, :cond_d

    move-object p0, v1

    goto :goto_13

    :cond_d
    :try_start_d
    const-string v2, "groups"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 165
    :goto_13
    if-nez p0, :cond_16

    return-object v0

    .line 166
    :cond_16
    const/4 v2, 0x0

    move v3, v2

    :goto_18
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_70

    .line 167
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 168
    if-nez v4, :cond_26

    move-object v5, v1

    goto :goto_2c

    :cond_26
    const-string v5, "active"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 169
    :goto_2c
    if-nez v5, :cond_2f

    goto :goto_6c

    .line 170
    :cond_2f
    move v6, v2

    :goto_30
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_6c

    .line 171
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 172
    if-nez v7, :cond_3d

    goto :goto_69

    .line 173
    :cond_3d
    const-string v8, "subItems"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 174
    if-eqz v8, :cond_62

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lez v9, :cond_62

    .line 176
    move v7, v2

    :goto_4c
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_69

    .line 177
    invoke-virtual {v8, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 178
    if-eqz v9, :cond_5f

    invoke-static {v9, v4}, Lcom/codearts/xhx/TeleAgentProvider;->one(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 176
    :cond_5f
    add-int/lit8 v7, v7, 0x1

    goto :goto_4c

    .line 181
    :cond_62
    invoke-static {v7, v4}, Lcom/codearts/xhx/TeleAgentProvider;->one(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_69} :catch_6f

    .line 170
    :cond_69
    :goto_69
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 166
    :cond_6c
    :goto_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 185
    :catch_6f
    move-exception p0

    :cond_70
    nop

    .line 186
    return-object v0
.end method

.method public static checkin(Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 114
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 115
    const-string v1, "invalid"

    if-nez v0, :cond_f

    const-string p0, "\u767b\u5f55\u6001\u4e0d\u53ef\u7528\uff08\u8bf7\u91cd\u65b0\u4ece\u684c\u9762\u7aef\u53d6 cookie\uff09"

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :cond_f
    const-string v2, "todayDone"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 117
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4eca\u65e5\u5df2\u7b7e\u5230\uff08\u7d2f\u8ba1 "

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

    const-string v0, "already"

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 118
    :cond_3e
    const-string v4, "/companyStore/checkTask?type=daily_login"

    invoke-static {v4, p0}, Lcom/codearts/xhx/TeleAgentProvider;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;

    move-result-object v4

    .line 119
    const-string v5, "fail"

    if-nez v4, :cond_4f

    const-string p0, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25"

    filled-new-array {v5, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :cond_4f
    iget v6, v4, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v7, 0x191

    if-eq v6, v7, :cond_ad

    iget v6, v4, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v7, 0x193

    if-ne v6, v7, :cond_5c

    goto :goto_ad

    .line 121
    :cond_5c
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 122
    const-string v1, "points"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 123
    if-eqz p0, :cond_8d

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_8d

    .line 124
    if-lez v0, :cond_84

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b7e\u5230\u6210\u529f\uff0c+"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_86

    :cond_84
    const-string p0, "\u7b7e\u5230\u6210\u529f"

    :goto_86
    const-string v0, "success"

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :cond_8d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u7b7e\u5230\u672a\u751f\u6548\uff08\u7ad9\u70b9\u8fd4\u56de "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v4, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v5, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :cond_ad
    :goto_ad
    const-string p0, "\u767b\u5f55\u6001\u5df2\u5931\u6548"

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    .line 96
    const-string v0, "/companyStore/v2/checkDayTask"

    invoke-static {v0, p0}, Lcom/codearts/xhx/TeleAgentProvider;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;

    move-result-object p0

    .line 97
    const/4 v0, 0x0

    if-eqz p0, :cond_58

    iget v1, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_58

    iget-object v1, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_14

    goto :goto_58

    .line 99
    :cond_14
    :try_start_14
    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 100
    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 101
    if-nez p0, :cond_25

    move-object p0, v0

    goto :goto_2b

    :cond_25
    const-string v1, "daily_task"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 102
    :goto_2b
    if-nez p0, :cond_2e

    return-object v0

    .line 103
    :cond_2e
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 104
    const-string v2, "todayDone"

    const-string v3, "claimed_today"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 105
    const-string v2, "streak"

    const-string v3, "total_claim_days"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 106
    const-string v2, "points"

    const-string v3, "daily_claimable_points"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_55} :catch_56

    .line 107
    return-object v1

    .line 108
    :catch_56
    move-exception p0

    .line 109
    return-object v0

    .line 97
    :cond_58
    :goto_58
    return-object v0
.end method

.method public static fetchDetail(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 150
    const-string v0, "/points/detail"

    invoke-static {v0, p0}, Lcom/codearts/xhx/TeleAgentProvider;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;

    move-result-object p0

    .line 151
    const/4 v0, 0x0

    if-eqz p0, :cond_24

    iget v1, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_24

    iget-object v1, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_14

    goto :goto_24

    .line 153
    :cond_14
    :try_start_14
    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_21} :catch_22

    return-object p0

    .line 154
    :catch_22
    move-exception p0

    .line 155
    return-object v0

    .line 151
    :cond_24
    :goto_24
    return-object v0
.end method

.method private static get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;
    .registers 8

    .line 23
    nop

    .line 24
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 26
    const/4 v0, 0x0

    :try_start_5
    new-instance v1, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://agent.teleai.com.cn/meter/super-agent/user/portal"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_23} :catch_c5
    .catchall {:try_start_5 .. :try_end_23} :catchall_be

    .line 27
    const/16 v1, 0x3a98

    :try_start_25
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 28
    const/16 v1, 0x4e20

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 29
    const-string v1, "Cookie"

    invoke-virtual {p0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const-string v1, "Referer"

    const-string v2, "https://agent.teleai.com.cn/teleagent"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v1, "Origin"

    const-string v2, "https://agent.teleai.com.cn"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131 Safari/537.36"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v1, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-static {p1}, Lcom/codearts/xhx/TeleAgentProvider;->tokenOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5d

    const-string v1, "X-Token"

    invoke-virtual {p0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_5d
    const-string p1, "X-Runtime-Env"

    const-string v1, "web"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    const-string p1, "X-Channel-Id"

    const-string v1, "android"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    const-string p1, "X-OS-Type"

    const-string v1, "Android"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    new-instance p1, Lcom/codearts/xhx/TeleAgentProvider$Resp;

    invoke-direct {p1, v0}, Lcom/codearts/xhx/TeleAgentProvider$Resp;-><init>(Lcom/codearts/xhx/TeleAgentProvider$1;)V

    .line 41
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    iput v1, p1, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    .line 42
    iget v1, p1, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v2, 0x190

    if-lt v1, v2, :cond_88

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_8c

    :cond_88
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 43
    :goto_8c
    if-eqz v1, :cond_b2

    .line 44
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 45
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 47
    :goto_97
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_a2

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_97

    .line 48
    :cond_a2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 49
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v1, p1, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_b2} :catch_bc
    .catchall {:try_start_25 .. :try_end_b2} :catchall_b9

    .line 51
    :cond_b2
    nop

    .line 55
    if-eqz p0, :cond_b8

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 51
    :cond_b8
    return-object p1

    .line 55
    :catchall_b9
    move-exception p1

    move-object v0, p0

    goto :goto_bf

    .line 52
    :catch_bc
    move-exception p1

    goto :goto_c7

    .line 55
    :catchall_be
    move-exception p1

    :goto_bf
    if-eqz v0, :cond_c4

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_c4
    throw p1

    .line 52
    :catch_c5
    move-exception p0

    move-object p0, v0

    .line 53
    :goto_c7
    nop

    .line 55
    if-eqz p0, :cond_cd

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 53
    :cond_cd
    return-object v0
.end method

.method public static hasLogin(Ljava/lang/String;)Z
    .registers 2

    .line 74
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->tokenOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p0, :cond_15

    const-string v0, "operToken="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method private static totalOf(Lorg/json/JSONObject;)I
    .registers 10

    const-wide/16 v0, 0x0

    const-string v2, "totalQuota"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    if-lez v6, :fallback

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    return v2

    :fallback
    const-string v2, "balance"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-string v4, "usedQuota"

    invoke-virtual {p0, v4, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    add-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    return v2
.end method

.method private static one(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 190
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 191
    const-string v1, "typeName"

    const-string v2, "\u79ef\u5206"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "name"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 192
    const-string v2, "effectiveStart"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 193
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0xa

    if-lt v4, v6, :cond_3f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " \u00b7 "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 194
    :cond_3f
    const-string v4, "kind"

    const-string v6, "package"

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->totalOf(Lorg/json/JSONObject;)I

    move-result p1

    const-string v1, "points"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 197
    const-wide/16 v7, 0x0

    const-string p1, "balance"

    invoke-virtual {p0, p1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    long-to-int p1, v9

    const-string v1, "remaining"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 198
    const-string p1, "usedQuota"

    invoke-virtual {p0, p1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int p1, v7

    const-string v1, "used"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 199
    const-string v1, "grant"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 200
    const-string p1, "effectiveEnd"

    invoke-virtual {p0, p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "expire"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    const-string p1, "isExpired"

    invoke-virtual {p0, p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_94

    const-string p0, "\u5df2\u8fc7\u671f"

    goto :goto_9a

    :cond_94
    const-string p1, "statusName"

    invoke-virtual {p0, p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_9a
    const-string p1, "source"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 202
    return-object v0
.end method

.method public static probe(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    move-object v3, p0

    const-string v0, "/companyStore/userCenter"

    invoke-static {v0, p0}, Lcom/codearts/xhx/TeleAgentProvider;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/codearts/xhx/TeleAgentProvider$Resp;

    move-result-object p0

    if-eqz p0, :bad

    iget v0, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->status:I

    const/16 v1, 0xc8

    if-ne v0, v1, :bad

    iget-object v0, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    if-eqz v0, :bad

    invoke-static {v3}, Lcom/codearts/xhx/TeleAgentProvider;->accountIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :have

    :try_start
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/codearts/xhx/TeleAgentProvider$Resp;->body:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :try_end

    const-string v2, "user_id"

    const-string v0, ""

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch

    goto :have

    :catch
    const-string v0, ""

    :have
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :fallback

    goto :ret

    :fallback
    const-string v0, "teleagent"

    :ret
    const-string v1, ""

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :bad
    const/4 p0, 0x0

    return-object p0
.end method

.method public static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 91
    invoke-static {p0}, Lcom/codearts/xhx/TeleAgentProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_9

    const-string p0, "invalid"

    goto :goto_b

    :cond_9
    const-string p0, "ok"

    :goto_b
    return-object p0
.end method

.method public static tokenOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-eqz p0, :end

    const-string v1, "x-token"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :done

    const-string v1, "operationToken"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :done

    const-string v1, "operToken"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :done

    const-string v1, "accessToken"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :done
    return-object v1

    :end
    return-object v0
.end method

.method private static cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, ""

    if-eqz p0, :end

    const-string v1, ";\\s*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :end

    aget-object v3, p0, v2

    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :next

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :next

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    return-object v3

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :end
    return-object v0
.end method

.method private static jwtField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, ""

    if-eqz p0, :end

    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :split

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :split
    :try_start
    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x2

    if-lt v1, v2, :try_end

    const/4 v1, 0x1

    aget-object p0, p0, v1

    const/16 v1, 0xb

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch

    :catch
    :end
    return-object v0
.end method

.method public static accountIdOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    if-eqz p0, :end

    const-string v1, "operationToken"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "userId"

    invoke-static {v1, v2}, Lcom/codearts/xhx/TeleAgentProvider;->jwtField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :done

    const-string v1, "operToken"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "x-aicloud-user-id"

    invoke-static {v1, v2}, Lcom/codearts/xhx/TeleAgentProvider;->jwtField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :done

    const-string v1, "operationToken"

    invoke-static {p0, v1}, Lcom/codearts/xhx/TeleAgentProvider;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "accountId"

    invoke-static {v1, v2}, Lcom/codearts/xhx/TeleAgentProvider;->jwtField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :done
    return-object v1

    :end
    return-object v0
.end method

.method public static windowedBills(Lorg/json/JSONArray;J)Lorg/json/JSONArray;
    .registers 13

    .line 210
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 211
    if-nez p0, :cond_8

    return-object v0

    .line 212
    :cond_8
    const-string v1, "teleagent"

    invoke-static {v1}, Lcom/codearts/xhx/StatsRepository;->spec(Ljava/lang/String;)Lcom/codearts/xhx/StatsRepository$Spec;

    move-result-object v1

    invoke-virtual {v1}, Lcom/codearts/xhx/StatsRepository$Spec;->windowMs()J

    move-result-wide v1

    .line 213
    const/4 v3, 0x0

    :goto_13
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_58

    .line 214
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 215
    if-nez v4, :cond_20

    goto :goto_55

    .line 216
    :cond_20
    const-string v5, "remaining"

    const-wide/16 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 217
    cmp-long v5, v8, v6

    if-gtz v5, :cond_2d

    goto :goto_55

    .line 218
    :cond_2d
    const-string v5, "expire"

    const-string v8, ""

    invoke-virtual {v4, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/codearts/xhx/StatsRepository;->parseTime(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    .line 219
    if-eqz v5, :cond_55

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v8, v8, p1

    if-gtz v8, :cond_44

    goto :goto_55

    .line 220
    :cond_44
    cmp-long v6, v1, v6

    if-lez v6, :cond_52

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v5, p1

    cmp-long v5, v5, v1

    if-lez v5, :cond_52

    goto :goto_55

    .line 221
    :cond_52
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 213
    :cond_55
    :goto_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 223
    :cond_58
    return-object v0
.end method
