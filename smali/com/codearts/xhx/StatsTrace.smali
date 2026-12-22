.class public final Lcom/codearts/xhx/StatsTrace;
.super Ljava/lang/Object;
.source "StatsTrace.java"


# static fields
.field private static final HTTP:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final PARSE_NS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final TAG:Ljava/lang/String; = "XHXSTAT"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/codearts/xhx/StatsTrace;->HTTP:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/codearts/xhx/StatsTrace;->PARSE_NS:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addParse(J)V
    .registers 3

    .line 33
    sget-object v0, Lcom/codearts/xhx/StatsTrace;->PARSE_NS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 34
    return-void
.end method

.method public static hit()V
    .registers 1

    .line 25
    sget-object v0, Lcom/codearts/xhx/StatsTrace;->HTTP:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 26
    return-void
.end method

.method public static httpCount()I
    .registers 1

    .line 29
    sget-object v0, Lcom/codearts/xhx/StatsTrace;->HTTP:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public static log(Ljava/lang/String;)V
    .registers 2

    .line 41
    const-string v0, "XHXSTAT"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    return-void
.end method

.method public static parseMs()J
    .registers 4

    .line 37
    sget-object v0, Lcom/codearts/xhx/StatsTrace;->PARSE_NS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static reset()V
    .registers 3

    .line 20
    sget-object v0, Lcom/codearts/xhx/StatsTrace;->HTTP:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 21
    sget-object v0, Lcom/codearts/xhx/StatsTrace;->PARSE_NS:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 22
    return-void
.end method
