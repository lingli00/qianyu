.class public final Lcom/codearts/xhx/StatsRepository$ExpiryItem;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExpiryItem"
.end annotation


# instance fields
.field public final account:Ljava/lang/String;

.field public final alias:Ljava/lang/String;

.field public final eventName:Ljava/lang/String;

.field public final expireAt:Ljava/lang/String;

.field public final expireAtMillis:J

.field public final quantity:J


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;J)V
    .registers 9

    .line 1099
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1100
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->account:Ljava/lang/String;

    .line 1101
    iput-object p2, p0, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->alias:Ljava/lang/String;

    .line 1102
    iput-wide p3, p0, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    .line 1103
    iput-object p5, p0, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAt:Ljava/lang/String;

    .line 1104
    iput-object p6, p0, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->eventName:Ljava/lang/String;

    .line 1105
    iput-wide p7, p0, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAtMillis:J

    .line 1106
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JLcom/codearts/xhx/StatsRepository$1;)V
    .registers 10

    .line 1090
    invoke-direct/range {p0 .. p8}, Lcom/codearts/xhx/StatsRepository$ExpiryItem;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;J)V

    return-void
.end method
