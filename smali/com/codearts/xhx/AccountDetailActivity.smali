.class public Lcom/codearts/xhx/AccountDetailActivity;
.super Landroid/app/Activity;
.source "AccountDetailActivity.java"


# instance fields
.field private balanceText:Landroid/widget/TextView;

.field private listBox:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 120
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/codearts/xhx/AccountDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private fmt(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 119
    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_2f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/16 v3, 0xa

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xb

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_31

    :cond_2f
    const-string p1, ""

    :goto_31
    return-object p1
.end method

.method private grad()Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 122
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x839310

    const v3, -0xa4b42a

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private http(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 98
    const-string v0, ""

    .line 99
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 101
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11} :catch_94
    .catchall {:try_start_6 .. :try_end_11} :catchall_8d

    .line 102
    const/16 v1, 0x3a98

    :try_start_13
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 103
    const-string v1, "Authorization"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    const-string p2, "X-Client-Platform"

    const-string v1, "web"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    const-string p2, "X-Raccoon-Language"

    const-string v1, "zh"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const-string p2, "Accept"

    const-string v1, "application/json, text/plain, */*"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    const/16 v1, 0x190

    if-ge p2, v1, :cond_53

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_57

    :cond_53
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_57} :catch_8a
    .catchall {:try_start_13 .. :try_end_57} :catchall_87

    .line 108
    :goto_57
    if-nez p2, :cond_5f

    .line 115
    if-eqz p1, :cond_5e

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 108
    :cond_5e
    return-object v0

    .line 109
    :cond_5f
    :try_start_5f
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 110
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 111
    :goto_68
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_73

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_68

    .line 112
    :cond_73
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 113
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {p2, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_81} :catch_8a
    .catchall {:try_start_5f .. :try_end_81} :catchall_87

    .line 115
    if-eqz p1, :cond_86

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 113
    :cond_86
    return-object p2

    .line 115
    :catchall_87
    move-exception p2

    move-object v1, p1

    goto :goto_8e

    .line 114
    :catch_8a
    move-exception p2

    move-object v1, p1

    goto :goto_95

    .line 115
    :catchall_8d
    move-exception p2

    :goto_8e
    if-eqz v1, :cond_93

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_93
    throw p2

    .line 114
    :catch_94
    move-exception p1

    .line 115
    :goto_95
    if-eqz v1, :cond_9a

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 114
    :cond_9a
    return-object v0
.end method

.method private parseInt(Ljava/lang/String;)I
    .registers 2

    .line 118
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return p1

    :catch_5
    move-exception p1

    const/4 p1, 0x0

    return p1
.end method

.method private render(ILjava/util/ArrayList;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/codearts/xhx/AccountDetailActivity;->balanceText:Landroid/widget/TextView;

    if-ltz p1, :cond_18

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4f59\u989d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1a

    :cond_18
    const-string p1, "\u4f59\u989d \u2014"

    :goto_1a
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object p1, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 75
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const v0, -0x757267

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-eqz p1, :cond_3a

    iget-object p1, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    const-string p2, "\u6682\u65e0\u660e\u7ec6"

    invoke-direct {p0, p2, v1, v0, v2}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 76
    :cond_3a
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_fa

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 77
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 80
    invoke-direct {p0, v1}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, -0x1

    invoke-direct {p0, v6, v5}, Lcom/codearts/xhx/AccountDetailActivity;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 81
    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xa

    invoke-direct {p0, v8}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v7, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 82
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    aget-object v8, p2, v2

    invoke-direct {p0, v8}, Lcom/codearts/xhx/AccountDetailActivity;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xd

    const v10, -0xe1e0dc

    invoke-direct {p0, v8, v9, v10, v7}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    aget-object v8, p2, v7

    const/16 v9, 0xb

    invoke-direct {p0, v8, v9, v0, v2}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v8, v2, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    const/4 v5, 0x2

    aget-object p2, p2, v5

    invoke-direct {p0, p2}, Lcom/codearts/xhx/AccountDetailActivity;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 88
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-lez p2, :cond_bd

    const-string v8, "+"

    goto :goto_bf

    :cond_bd
    const-string v8, ""

    :goto_bf
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-gez p2, :cond_d1

    const p2, -0x18b3c4

    goto :goto_d4

    :cond_d1
    const p2, -0xd1338f

    :goto_d4
    invoke-direct {p0, v5, v4, p2, v7}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 89
    const v4, 0x800005

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 90
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 92
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v4

    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 93
    iget-object v4, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    goto/16 :goto_3e

    .line 95
    :cond_fa
    return-void
.end method

.method private round(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 123
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private statusBarH()I
    .registers 5

    .line 121
    invoke-virtual {p0}, Lcom/codearts/xhx/AccountDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_19

    invoke-virtual {p0}, Lcom/codearts/xhx/AccountDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1f

    :cond_19
    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v0

    :goto_1f
    return v0
.end method

.method private tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 6

    .line 124
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_17

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_17
    return-object v0
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-codearts-xhx-AccountDetailActivity(ILjava/util/ArrayList;)V
    .registers 4

    .line 68
    invoke-virtual {p0}, Lcom/codearts/xhx/AccountDetailActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/AccountDetailActivity;->render(ILjava/util/ArrayList;)V

    :cond_9
    return-void
.end method

.method synthetic lambda$onCreate$1$com-codearts-xhx-AccountDetailActivity(Ljava/lang/String;)V
    .registers 8

    .line 61
    const-string v0, "https://xiaohuanxiong.com/api/web/office/v3/setting_info"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/AccountDetailActivity;->http(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    const-string v1, "\\\"available_points\\\"\\s*:\\s*(\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_20

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_21

    :cond_20
    const/4 v0, -0x1

    .line 64
    :goto_21
    const-string v1, "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=50&type=all"

    invoke-direct {p0, v1, p1}, Lcom/codearts/xhx/AccountDetailActivity;->http(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 65
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 66
    const-string v3, "\\\"event_name\\\":\\\"([^\\\"]*)\\\"[^}]*?\\\"points\\\":(-?\\d+)[^}]*?\\\"created_at\\\":\\\"([^\\\"]*)\\\""

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 67
    :goto_36
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_52

    const/4 v3, 0x3

    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {p1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 68
    :cond_52
    new-instance p1, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v0, v1}, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;-><init>(Lcom/codearts/xhx/AccountDetailActivity;ILjava/util/ArrayList;)V

    invoke-virtual {p0, p1}, Lcom/codearts/xhx/AccountDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 69
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 11

    .line 28
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 29
    invoke-virtual {p0}, Lcom/codearts/xhx/AccountDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "token"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 30
    invoke-virtual {p0}, Lcom/codearts/xhx/AccountDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 31
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 32
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 33
    const v3, -0xc0b08

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 34
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v4

    invoke-direct {p0}, Lcom/codearts/xhx/AccountDetailActivity;->statusBarH()I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {p0, v6}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v6

    add-int/2addr v5, v6

    invoke-direct {p0, v3}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 35
    invoke-virtual {p0, v1}, Lcom/codearts/xhx/AccountDetailActivity;->setContentView(Landroid/view/View;)V

    .line 37
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 39
    invoke-direct {p0}, Lcom/codearts/xhx/AccountDetailActivity;->grad()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 40
    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v6, v7, v8, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 41
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    if-nez v0, :cond_76

    const-string v0, "-"

    :cond_76
    const/16 v5, 0x14

    invoke-direct {p0, v0, v5, v6, v2}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    const-string v0, "\u4f59\u989d \u8bfb\u53d6\u4e2d..."

    const/16 v5, 0xe

    invoke-direct {p0, v0, v5, v6, v2}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/codearts/xhx/AccountDetailActivity;->balanceText:Landroid/widget/TextView;

    .line 44
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 45
    const/16 v8, 0xa

    invoke-direct {p0, v8}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v8

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 46
    iget-object v8, p0, Lcom/codearts/xhx/AccountDetailActivity;->balanceText:Landroid/widget/TextView;

    invoke-virtual {v4, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    const-string v0, "\u79ef\u5206\u660e\u7ec6\uff08\u6536\u5165 / \u6d88\u8017\uff09"

    const v4, -0xe1e0dc

    invoke-direct {p0, v0, v5, v4, v2}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 49
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 50
    invoke-direct {p0, v3}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 51
    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 53
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v3, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    .line 55
    iget-object v1, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 56
    iget-object v1, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/codearts/xhx/AccountDetailActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v5, v3, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 57
    iget-object v1, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    iget-object v0, p0, Lcom/codearts/xhx/AccountDetailActivity;->listBox:Landroid/widget/LinearLayout;

    const/16 v1, 0xc

    const v2, -0x757267

    const-string v3, "\u52a0\u8f7d\u4e2d..."

    invoke-direct {p0, v3, v1, v2, v5}, Lcom/codearts/xhx/AccountDetailActivity;->tv(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda1;-><init>(Lcom/codearts/xhx/AccountDetailActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 69
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 70
    return-void
.end method
