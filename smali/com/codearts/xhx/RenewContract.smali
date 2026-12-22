.class public final Lcom/codearts/xhx/RenewContract;
.super Ljava/lang/Object;
.source "RenewContract.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/RenewContract$RenewListener;
    }
.end annotation


# static fields
.field private static volatile listener:Lcom/codearts/xhx/RenewContract$RenewListener;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static notifyRenewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 30
    sget-object v0, Lcom/codearts/xhx/RenewContract;->listener:Lcom/codearts/xhx/RenewContract$RenewListener;

    .line 31
    if-eqz v0, :cond_16

    if-eqz p1, :cond_16

    if-nez p2, :cond_9

    goto :goto_16

    .line 32
    :cond_9
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    .line 34
    :cond_10
    :try_start_10
    invoke-interface {v0, p0, p1, p2}, Lcom/codearts/xhx/RenewContract$RenewListener;->onRenewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_13} :catch_14

    .line 36
    goto :goto_15

    .line 35
    :catch_14
    move-exception p0

    .line 37
    :goto_15
    return-void

    .line 31
    :cond_16
    :goto_16
    return-void
.end method

.method public static setListener(Lcom/codearts/xhx/RenewContract$RenewListener;)V
    .registers 1

    .line 26
    sput-object p0, Lcom/codearts/xhx/RenewContract;->listener:Lcom/codearts/xhx/RenewContract$RenewListener;

    .line 27
    return-void
.end method
