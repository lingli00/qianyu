.class final Lcom/codearts/xhx/HuaweiProvider$Doc;
.super Ljava/lang/Object;
.source "HuaweiProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/HuaweiProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Doc"
.end annotation


# instance fields
.field authFailed:Z

.field err:Ljava/lang/String;

.field json:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lcom/codearts/xhx/HuaweiProvider$Doc;->err:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/codearts/xhx/HuaweiProvider$1;)V
    .registers 2

    .line 72
    invoke-direct {p0}, Lcom/codearts/xhx/HuaweiProvider$Doc;-><init>()V

    return-void
.end method
