.class final Lcom/codearts/xhx/StatsRepository$Fetch;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Fetch"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 836
    nop

    .line 837
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 839
    const/4 v0, 0x0

    :try_start_5
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_8d
    .catchall {:try_start_5 .. :try_end_10} :catchall_86

    .line 840
    :try_start_10
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 841
    const/16 v1, 0x3a98

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 842
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 843
    if-eqz p1, :cond_3d

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3d

    const-string v1, "Authorization"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 844
    :cond_3d
    const-string p1, "X-Client-Platform"

    const-string v1, "web"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 845
    const-string p1, "X-Raccoon-Language"

    const-string v1, "zh"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    const-string p1, "Accept"

    const-string v1, "application/json, text/plain, */*"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 848
    const/16 v1, 0xc8

    if-eq p1, v1, :cond_73

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_6d} :catch_84
    .catchall {:try_start_10 .. :try_end_6d} :catchall_81

    .line 853
    if-eqz p0, :cond_72

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 848
    :cond_72
    return-object p1

    .line 849
    :cond_73
    :try_start_73
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    # invokes: Lcom/codearts/xhx/StatsRepository;->readBody(Ljava/io/InputStream;)Ljava/lang/String;
    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->access$800(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_7b} :catch_84
    .catchall {:try_start_73 .. :try_end_7b} :catchall_81

    .line 853
    if-eqz p0, :cond_80

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 849
    :cond_80
    return-object p1

    .line 853
    :catchall_81
    move-exception p1

    move-object v0, p0

    goto :goto_87

    .line 850
    :catch_84
    move-exception p1

    goto :goto_8f

    .line 853
    :catchall_86
    move-exception p1

    :goto_87
    if-eqz v0, :cond_8c

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 854
    :cond_8c
    throw p1

    .line 850
    :catch_8d
    move-exception p0

    move-object p0, v0

    .line 851
    :goto_8f
    nop

    .line 853
    if-eqz p0, :cond_95

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 851
    :cond_95
    return-object v0
.end method
