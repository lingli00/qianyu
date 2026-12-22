.class public final Lcom/codearts/xhx/StatsRepository$DailyUsage;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DailyUsage"
.end annotation


# instance fields
.field public final date:Ljava/lang/String;

.field public final usage:J


# direct methods
.method private constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 1084
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1085
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$DailyUsage;->date:Ljava/lang/String;

    .line 1086
    iput-wide p2, p0, Lcom/codearts/xhx/StatsRepository$DailyUsage;->usage:J

    .line 1087
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V
    .registers 5

    .line 1080
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/StatsRepository$DailyUsage;-><init>(Ljava/lang/String;J)V

    return-void
.end method
