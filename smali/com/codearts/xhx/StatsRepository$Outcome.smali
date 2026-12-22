.class public final Lcom/codearts/xhx/StatsRepository$Outcome;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Outcome"
.end annotation


# instance fields
.field public final fresh:I

.field public final hit:I

.field public final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;II)V"
        }
    .end annotation

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$Outcome;->list:Ljava/util/List;

    .line 184
    iput p2, p0, Lcom/codearts/xhx/StatsRepository$Outcome;->fresh:I

    .line 185
    iput p3, p0, Lcom/codearts/xhx/StatsRepository$Outcome;->hit:I

    .line 186
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;IILcom/codearts/xhx/StatsRepository$1;)V
    .registers 5

    .line 177
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/StatsRepository$Outcome;-><init>(Ljava/util/List;II)V

    return-void
.end method
