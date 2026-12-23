.class public Lcom/codearts/xhx/QyProbe$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;

.field private final prev:Ljava/lang/Thread$UncaughtExceptionHandler;

.method public constructor <init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/codearts/xhx/QyProbe$1;->prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 6

    :try_start_0
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/codearts/xhx/QyProbe;->clip(Ljava/lang/String;)V

    const-string v1, "qianyu-crash.txt"

    invoke-static {v0, v1}, Lcom/codearts/xhx/QyProbe;->dump(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v0

    :done
    iget-object v0, p0, Lcom/codearts/xhx/QyProbe$1;->prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :ret

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :ret
    return-void
.end method
