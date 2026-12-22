.class public final Lcom/codearts/xhx/CheckinGate;
.super Ljava/lang/Object;
.source "CheckinGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/CheckinGate$Entry;,
        Lcom/codearts/xhx/CheckinGate$Task;
    }
.end annotation


# static fields
.field private static final FAIL_TTL_MS:J = 0xbb8L

.field private static final GATES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Semaphore;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_ENTRIES:I = 0x40

.field private static final RECENT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/CheckinGate$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static final RECENT_TTL_MS:J = 0x1f40L

.field private static final WAIT_MS:J = 0xd6d8L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method private static cached(Ljava/lang/String;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 71
    sget-object v0, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    monitor-enter v0

    .line 72
    :try_start_3
    sget-object v1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codearts/xhx/CheckinGate$Entry;

    .line 73
    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return-object v2

    .line 74
    :cond_10
    invoke-static {}, Lcom/codearts/xhx/CheckinGate;->today()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/codearts/xhx/CheckinGate$Entry;->day:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    sget-object v1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object v2

    .line 75
    :cond_23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/codearts/xhx/CheckinGate$Entry;->at:J

    sub-long/2addr v3, v5

    .line 76
    iget-boolean p0, v1, Lcom/codearts/xhx/CheckinGate$Entry;->ok:Z

    if-eqz p0, :cond_31

    const-wide/16 v5, 0x1f40

    goto :goto_33

    :cond_31
    const-wide/16 v5, 0xbb8

    .line 77
    :goto_33
    cmp-long p0, v3, v5

    if-lez p0, :cond_39

    monitor-exit v0

    return-object v2

    .line 78
    :cond_39
    iget-object p0, v1, Lcom/codearts/xhx/CheckinGate$Entry;->value:Ljava/lang/Object;

    monitor-exit v0

    return-object p0

    .line 79
    :catchall_3d
    move-exception p0

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_3d

    throw p0
.end method

.method public static clearCache()V
    .registers 2

    .line 140
    sget-object v0, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    monitor-exit v0

    .line 141
    return-void

    .line 140
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static gateKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    if-nez p0, :cond_a

    move-object p0, v1

    :cond_a
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_17

    move-object p1, v1

    :cond_17
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static gateOf(Ljava/lang/String;)Ljava/util/concurrent/Semaphore;
    .registers 4

    .line 53
    sget-object v0, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    monitor-enter v0

    .line 54
    :try_start_3
    sget-object v1, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v2, 0x40

    if-lt v1, v2, :cond_3b

    sget-object v1, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 55
    sget-object v1, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 56
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Semaphore;

    .line 57
    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->availablePermits()I

    move-result v2

    if-lez v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 58
    :cond_3a
    goto :goto_1f

    .line 60
    :cond_3b
    sget-object v1, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Semaphore;

    .line 61
    if-nez v1, :cond_50

    .line 62
    new-instance v1, Ljava/util/concurrent/Semaphore;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v2}, Ljava/util/concurrent/Semaphore;-><init>(IZ)V

    .line 63
    sget-object v2, Lcom/codearts/xhx/CheckinGate;->GATES:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    :cond_50
    monitor-exit v0

    return-object v1

    .line 66
    :catchall_52
    move-exception p0

    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_52

    throw p0
.end method

.method public static guard(Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/CheckinGate$Task<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 135
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/codearts/xhx/CheckinGate;->run(Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static isOk(Ljava/lang/Object;)Z
    .registers 3

    .line 83
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 84
    :cond_4
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 85
    const-string v1, "ok"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "success"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "already"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    .line 86
    const-string v1, "ready"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "claimed"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    :cond_30
    const/4 v0, 0x1

    .line 85
    :cond_31
    return v0
.end method

.method private static remember(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 90
    sget-object v0, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    monitor-enter v0

    .line 91
    :try_start_3
    sget-object v1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v2, 0x40

    if-lt v1, v2, :cond_1a

    sget-object v1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    sget-object v1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 92
    :cond_1a
    new-instance v1, Lcom/codearts/xhx/CheckinGate$Entry;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/codearts/xhx/CheckinGate$Entry;-><init>(Lcom/codearts/xhx/CheckinGate$1;)V

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/codearts/xhx/CheckinGate$Entry;->at:J

    .line 94
    invoke-static {}, Lcom/codearts/xhx/CheckinGate;->today()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/codearts/xhx/CheckinGate$Entry;->day:Ljava/lang/String;

    .line 95
    iput-object p1, v1, Lcom/codearts/xhx/CheckinGate$Entry;->value:Ljava/lang/Object;

    .line 96
    invoke-static {p1}, Lcom/codearts/xhx/CheckinGate;->isOk(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, v1, Lcom/codearts/xhx/CheckinGate$Entry;->ok:Z

    .line 97
    sget-object p1, Lcom/codearts/xhx/CheckinGate;->RECENT:Ljava/util/Map;

    invoke-interface {p1, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    monitor-exit v0

    .line 99
    return-void

    .line 98
    :catchall_3b
    move-exception p0

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw p0
.end method

.method public static run(Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/codearts/xhx/CheckinGate$Task<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 107
    invoke-static {p0, p1}, Lcom/codearts/xhx/CheckinGate;->gateKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 108
    invoke-static {p0}, Lcom/codearts/xhx/CheckinGate;->gateOf(Ljava/lang/String;)Ljava/util/concurrent/Semaphore;

    move-result-object p1

    .line 109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xd6d8

    add-long/2addr v0, v2

    .line 110
    nop

    .line 111
    :goto_11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_2f

    .line 113
    :try_start_19
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xc8

    invoke-virtual {p1, v3, v4, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_21} :catch_26

    if-eqz v2, :cond_25

    const/4 v0, 0x1

    goto :goto_30

    .line 117
    :cond_25
    goto :goto_11

    .line 114
    :catch_26
    move-exception v0

    .line 115
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 116
    nop

    .line 119
    :cond_2f
    const/4 v0, 0x0

    :goto_30
    if-nez v0, :cond_34

    const/4 p0, 0x0

    return-object p0

    .line 121
    :cond_34
    if-eqz p2, :cond_40

    .line 122
    :try_start_36
    invoke-static {p0}, Lcom/codearts/xhx/CheckinGate;->cached(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_4e

    .line 123
    if-eqz v0, :cond_40

    .line 129
    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 123
    return-object v0

    .line 125
    :cond_40
    :try_start_40
    invoke-interface {p3}, Lcom/codearts/xhx/CheckinGate$Task;->run()Ljava/lang/Object;

    move-result-object p3

    .line 126
    if-eqz p2, :cond_49

    invoke-static {p0, p3}, Lcom/codearts/xhx/CheckinGate;->remember(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_49
    .catchall {:try_start_40 .. :try_end_49} :catchall_4e

    .line 127
    :cond_49
    nop

    .line 129
    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 127
    return-object p3

    .line 129
    :catchall_4e
    move-exception p0

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 130
    throw p0
.end method

.method private static today()Ljava/lang/String;
    .registers 3

    .line 48
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 49
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 48
    return-object v0
.end method
