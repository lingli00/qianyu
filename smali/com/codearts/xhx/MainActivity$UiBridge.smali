.class Lcom/codearts/xhx/MainActivity$UiBridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "UiBridge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2

    .line 1125
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public api(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1129
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    if-nez p2, :cond_7

    const-string v1, "{}"

    goto :goto_8

    :cond_7
    move-object v1, p2

    :goto_8
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    # 设置项写入（诊断开关 / 模块停用列表），不经过 UI 线程，直接落盘
    const-string v1, "flags"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_flags_pass

    const-string v1, "diag"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v3, "qy_probe"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "diag_on"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v1, "modoff"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v3, "xhx"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "modoff"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_flags_pass
    .line 1130
    const-string v1, "data"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->dataJson()Ljava/lang/String;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$2100(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1131
    :cond_1a
    const-string v1, "refresh"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$1;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$1;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1132
    :cond_35
    const-string v1, "probe"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    .line 1133
    const-string p1, "provider"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1134
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$2;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$2;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1141
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1142
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1144
    :cond_57
    const-string v1, "probeOne"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 1145
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1146
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$3;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$3;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1153
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1154
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1156
    :cond_79
    const-string v1, "checkinAll"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_94

    const-string v1, "provider"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$4;

    invoke-direct {p2, p0, v1}, Lcom/codearts/xhx/MainActivity$UiBridge$4;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1157
    :cond_94
    const-string v1, "checkin"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b5

    .line 1158
    const-string p1, "key"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1159
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$5;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$5;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1160
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1162
    :cond_b5
    const-string v1, "openUrl"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_de

    .line 1163
    const-string p1, "url"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1164
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_d9

    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$6;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$6;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1165
    :cond_d9
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1167
    :cond_de
    const-string v1, "wbGrowth"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_100

    .line 1168
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1169
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$7;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$7;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1178
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1179
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1181
    :cond_100
    const-string v1, "wbTasks"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_122

    .line 1182
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1183
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$8;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$8;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1201
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1202
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1204
    :cond_122
    const-string v1, "addToken"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_151

    .line 1205
    const-string p1, "provider"

    const-string p2, "qoder"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1206
    const-string p2, "token"

    const-string v1, ""

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1207
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$UiBridge$9;

    invoke-direct {v1, p0, p1, p2}, Lcom/codearts/xhx/MainActivity$UiBridge$9;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1208
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1210
    :cond_151
    const-string v1, "pullCookie"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_174

    .line 1211
    const-string p1, "provider"

    const-string p2, "xhx"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1212
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$10;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$10;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1213
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1215
    :cond_174
    const-string v1, "login"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_197

    .line 1216
    const-string p1, "provider"

    const-string p2, "xhx"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1217
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$11;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$11;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1218
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1222
    :cond_197
    const-string v1, "relogin"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1ba

    .line 1223
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1224
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$12;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$12;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1234
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1238
    :cond_1ba
    const-string v1, "importDesktopLogin"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_200

    .line 1239
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1240
    const-string p2, "text"

    const-string v1, ""

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1243
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0
    :try_end_1da
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1da} :catch_597

    :try_start_1da
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v1, p1}, Lcom/codearts/xhx/MainActivity;->access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    monitor-exit v0
    :try_end_1e1
    .catchall {:try_start_1da .. :try_end_1e1} :catchall_1fd

    .line 1244
    if-nez v1, :cond_1ef

    :try_start_1e3
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string p2, "\u8d26\u53f7\u4e0d\u5b58\u5728"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1245
    :cond_1ef
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    aget-object v1, v1, v2

    const-string v2, "\u7c98\u8d34"

    # invokes: Lcom/codearts/xhx/MainActivity;->applyDesktopImport(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, p1, v1, p2, v2}, Lcom/codearts/xhx/MainActivity;->access$3400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1246
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1
    :try_end_1fc
    .catch Ljava/lang/Exception; {:try_start_1e3 .. :try_end_1fc} :catch_597

    return-object p1

    .line 1243
    :catchall_1fd
    move-exception p1

    :try_start_1fe
    monitor-exit v0
    :try_end_1ff
    .catchall {:try_start_1fe .. :try_end_1ff} :catchall_1fd

    :try_start_1ff
    throw p1

    .line 1250
    :cond_200
    const-string v1, "importDesktopFromFile"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_243

    .line 1251
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1253
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object p2

    monitor-enter p2
    :try_end_217
    .catch Ljava/lang/Exception; {:try_start_1ff .. :try_end_217} :catch_597

    :try_start_217
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/codearts/xhx/MainActivity;->access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    monitor-exit p2
    :try_end_21e
    .catchall {:try_start_217 .. :try_end_21e} :catchall_240

    .line 1254
    if-nez v0, :cond_22c

    :try_start_220
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string p2, "\u8d26\u53f7\u4e0d\u5b58\u5728"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1255
    :cond_22c
    aget-object p2, v0, v2

    .line 1256
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$UiBridge$13;

    invoke-direct {v1, p0, p2, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$13;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1276
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1277
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1
    :try_end_23f
    .catch Ljava/lang/Exception; {:try_start_220 .. :try_end_23f} :catch_597

    return-object p1

    .line 1253
    :catchall_240
    move-exception p1

    :try_start_241
    monitor-exit p2
    :try_end_242
    .catchall {:try_start_241 .. :try_end_242} :catchall_240

    :try_start_242
    throw p1

    .line 1279
    :cond_243
    const-string v1, "clearDesktopLogin"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2be

    .line 1280
    const-string p1, "key"

    const-string p2, ""

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1282
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;

    move-result-object p2

    monitor-enter p2
    :try_end_25a
    .catch Ljava/lang/Exception; {:try_start_242 .. :try_end_25a} :catch_597

    :try_start_25a
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/codearts/xhx/MainActivity;->access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    monitor-exit p2
    :try_end_261
    .catchall {:try_start_25a .. :try_end_261} :catchall_2bb

    .line 1283
    :try_start_261
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$2000(Lcom/codearts/xhx/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "desktopCookie_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1284
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[\u684c\u9762\u767b\u5f55] "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v0, :cond_295

    goto :goto_297

    :cond_295
    aget-object p1, v0, v2

    :goto_297
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00b7 \u5df2\u6e05\u9664"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {p2, p1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1285
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$14;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$14;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1286
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1
    :try_end_2ba
    .catch Ljava/lang/Exception; {:try_start_261 .. :try_end_2ba} :catch_597

    return-object p1

    .line 1282
    :catchall_2bb
    move-exception p1

    :try_start_2bc
    monitor-exit p2
    :try_end_2bd
    .catchall {:try_start_2bc .. :try_end_2bd} :catchall_2bb

    :try_start_2bd
    throw p1

    .line 1288
    :cond_2be
    const-string v1, "oauthStart"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e1

    .line 1289
    const-string p1, "provider"

    const-string p2, "workbuddy"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1290
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$15;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$15;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1291
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1293
    :cond_2e1
    const-string v1, "oauthCancel"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2fc

    .line 1294
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$16;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$16;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1295
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1297
    :cond_2fc
    const-string v1, "oauthOpen"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_317

    .line 1298
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$17;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$17;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1299
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1301
    :cond_317
    const-string v1, "oauthCopy"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_332

    .line 1302
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$18;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$18;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1309
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1311
    :cond_332
    const-string v1, "cancelLogin"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34d

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$19;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$19;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1312
    :cond_34d
    const-string v1, "delete"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36e

    .line 1313
    const-string p1, "key"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1314
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$20;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$20;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1315
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1317
    :cond_36e
    const-string v1, "pause"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38f

    .line 1318
    const-string p1, "key"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1319
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$21;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$21;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1320
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1322
    :cond_38f
    const-string v1, "markBad"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b6

    .line 1323
    const-string p1, "key"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1324
    const-string p2, "bad"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    .line 1325
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$UiBridge$22;

    invoke-direct {v1, p0, p1, p2}, Lcom/codearts/xhx/MainActivity$UiBridge$22;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1326
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1328
    :cond_3b6
    const-string v1, "setAuto"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d7

    .line 1329
    const-string p1, "on"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 1330
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$23;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$23;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1339
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1341
    :cond_3d7
    const-string v1, "bills"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f7

    .line 1342
    const-string p1, "key"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1343
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$24;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$24;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1348
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1349
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1351
    :cond_3f7
    const-string v1, "stats"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45c

    .line 1354
    const-string p1, "force"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_413

    const-string p1, "force"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v1, :cond_411

    goto :goto_413

    :cond_411
    move p1, v2

    goto :goto_414

    :cond_413
    :goto_413
    move p1, v1

    .line 1355
    :goto_414
    const-string v3, "manual"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_424

    const-string v3, "manual"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_425

    :cond_424
    move v2, v1

    .line 1356
    :cond_425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "js stats force="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " raw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p2, :cond_43e

    const-string p2, ""

    :cond_43e
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1357
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$25;

    invoke-direct {v0, p0, v2, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$25;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;ZZ)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1363
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1365
    :cond_45c
    const-string p2, "statsPerf"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_499

    .line 1366
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "js "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "kind"

    const-string v1, ""

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ms="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "ms"

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p2, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1367
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1369
    :cond_499
    const-string p2, "copy"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4ba

    .line 1370
    const-string p1, "text"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1371
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$26;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$26;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1380
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1382
    :cond_4ba
    const-string p2, "log"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4d2

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string p2, "text"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1383
    :cond_4d2
    const-string p2, "clearHistory"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4f3

    .line 1384
    const-string p1, "key"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1385
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$27;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$27;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1403
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1405
    :cond_4f3
    const-string p2, "haptic"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_516

    .line 1406
    const-string p1, "ms"

    const/16 p2, 0x8

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 1407
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/codearts/xhx/MainActivity$UiBridge$28;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$UiBridge$28;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1408
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1410
    :cond_516
    const-string p2, "clearLogs"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_531

    .line 1411
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$29;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$29;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1414
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1416
    :cond_531
    const-string p2, "exportLogs"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_540

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->exportLogs()Ljava/lang/String;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$5200(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1417
    :cond_540
    const-string p2, "exportAccounts"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_55b

    .line 1418
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$30;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$30;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1419
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1421
    :cond_55b
    const-string p2, "importAccounts"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_576

    .line 1422
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$31;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$31;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1423
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1425
    :cond_576
    const-string p2, "exitApp"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_591

    .line 1426
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/codearts/xhx/MainActivity$UiBridge$32;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$32;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1427
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1
    :try_end_590
    .catch Ljava/lang/Exception; {:try_start_2bd .. :try_end_590} :catch_597

    return-object p1

    .line 1431
    :cond_591
    nop

    .line 1432
    # invokes: Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->access$2300()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1429
    :catch_597
    move-exception p1

    .line 1430
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "{\"error\":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
