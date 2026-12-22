.class public final Lcom/codearts/xhx/StatsRepository$Spec;
.super Ljava/lang/Object;
.source "StatsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/StatsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Spec"
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final paged:Z

.field public final totalField:Ljava/lang/String;

.field public final validityDays:I

.field public final windowDays:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;Z)V
    .registers 6

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/codearts/xhx/StatsRepository$Spec;->id:Ljava/lang/String;

    .line 68
    iput p2, p0, Lcom/codearts/xhx/StatsRepository$Spec;->validityDays:I

    .line 69
    iput p3, p0, Lcom/codearts/xhx/StatsRepository$Spec;->windowDays:I

    .line 70
    iput-object p4, p0, Lcom/codearts/xhx/StatsRepository$Spec;->totalField:Ljava/lang/String;

    .line 71
    iput-boolean p5, p0, Lcom/codearts/xhx/StatsRepository$Spec;->paged:Z

    .line 72
    return-void
.end method


# virtual methods
.method public windowMs()J
    .registers 3

    .line 74
    iget v0, p0, Lcom/codearts/xhx/StatsRepository$Spec;->windowDays:I

    # invokes: Lcom/codearts/xhx/StatsRepository;->windowMs(I)J
    invoke-static {v0}, Lcom/codearts/xhx/StatsRepository;->access$000(I)J

    move-result-wide v0

    return-wide v0
.end method
