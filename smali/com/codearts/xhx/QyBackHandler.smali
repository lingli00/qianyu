.class public Lcom/codearts/xhx/QyBackHandler;
.super Ljava/lang/Object;
.implements Ljava/lang/reflect/InvocationHandler;

.field private final act:Lcom/codearts/xhx/MainActivity;

.method public constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/codearts/xhx/QyBackHandler;->act:Lcom/codearts/xhx/MainActivity;
    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onBackInvoked"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :done

    iget-object v0, p0, Lcom/codearts/xhx/QyBackHandler;->act:Lcom/codearts/xhx/MainActivity;

    if-eqz v0, :done

    invoke-virtual {v0}, Lcom/codearts/xhx/MainActivity;->onBackPressed()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v0

    :done
    const/4 v0, 0x0
    return-object v0
.end method
