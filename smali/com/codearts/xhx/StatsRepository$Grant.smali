.class final Lcom/codearts/xhx/StatsRepository$Grant;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Grant"
.end annotation


# instance fields
.field createdAt:J

.field expireAt:Ljava/lang/Long;

.field expireRaw:Ljava/lang/String;

.field left:J

.field name:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1072
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/codearts/xhx/StatsRepository$1;)V
    .registers 2

    .line 1072
    invoke-direct {p0}, Lcom/codearts/xhx/StatsRepository$Grant;-><init>()V

    return-void
.end method
