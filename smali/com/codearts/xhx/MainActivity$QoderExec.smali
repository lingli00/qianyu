.class public final Lcom/codearts/xhx/MainActivity$QoderExec;
.super Ljava/lang/Object;
.implements Lcom/codearts/xhx/SignProviders$Executor;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public execute(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 6

    const-string v0, "qoder"

    invoke-static {p1, v0, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->access$600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    return-void
.end method
