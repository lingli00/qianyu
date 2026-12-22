.class public final Lcom/codearts/xhx/SignProviders;
.super Ljava/lang/Object;
.source "SignProviders.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/SignProviders$Provider;,
        Lcom/codearts/xhx/SignProviders$Executor;,
        Lcom/codearts/xhx/SignProviders$Callback;
    }
.end annotation


# static fields
.field public static final DEFAULT_PROVIDER:Ljava/lang/String; = "xhx"

.field public static final DEFAULT_SOURCE:Ljava/lang/String; = "\u5b98\u7f51\u767b\u5f55"

.field private static final REGISTRY:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/SignProviders$Provider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 15
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/codearts/xhx/SignProviders;->REGISTRY:Ljava/util/concurrent/ConcurrentMap;

    .line 20
    new-instance v1, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v5, "\u5b98\u7f51\u767b\u5f55"

    const/4 v6, 0x0

    const-string v2, "xhx"

    const-string v3, "\u5c0f\u6d63\u718a"

    const-string v4, "https://xiaohuanxiong.com/"

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v1}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    .line 22
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method public static accountKey([Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 102
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/codearts/xhx/SignProviders;->field([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/codearts/xhx/SignProviders;->field([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 104
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/codearts/xhx/SignProviders;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static all()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/SignProviders$Provider;",
            ">;"
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/codearts/xhx/SignProviders;->REGISTRY:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 78
    new-instance v1, Lcom/codearts/xhx/SignProviders$1;

    invoke-direct {v1}, Lcom/codearts/xhx/SignProviders$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 84
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z
    .registers 2

    .line 92
    invoke-static {p0}, Lcom/codearts/xhx/SignProviders;->byId(Ljava/lang/String;)Lcom/codearts/xhx/SignProviders$Provider;

    move-result-object p0

    .line 93
    if-eqz p0, :cond_e

    if-nez p1, :cond_9

    goto :goto_e

    .line 96
    :cond_9
    # setter for: Lcom/codearts/xhx/SignProviders$Provider;->executor:Lcom/codearts/xhx/SignProviders$Executor;
    invoke-static {p0, p1}, Lcom/codearts/xhx/SignProviders$Provider;->access$002(Lcom/codearts/xhx/SignProviders$Provider;Lcom/codearts/xhx/SignProviders$Executor;)Lcom/codearts/xhx/SignProviders$Executor;

    .line 97
    const/4 p0, 0x1

    return p0

    .line 94
    :cond_e
    :goto_e
    const/4 p0, 0x0

    return p0
.end method

.method public static byId(Ljava/lang/String;)Lcom/codearts/xhx/SignProviders$Provider;
    .registers 2

    .line 72
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    :cond_4
    sget-object v0, Lcom/codearts/xhx/SignProviders;->REGISTRY:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/codearts/xhx/SignProviders$Provider;

    :goto_c
    return-object p0
.end method

.method public static execute(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 11

    .line 123
    if-nez p3, :cond_3

    .line 124
    return-void

    .line 126
    :cond_3
    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v0}, Lcom/codearts/xhx/SignProviders;->byId(Ljava/lang/String;)Lcom/codearts/xhx/SignProviders$Provider;

    move-result-object v1

    .line 128
    if-nez v1, :cond_2a

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u672a\u6ce8\u518c\u5e73\u53f0\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v3, "fail"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v2, p2

    move-object v1, p3

    invoke-interface/range {v1 .. v6}, Lcom/codearts/xhx/SignProviders$Callback;->complete(ILjava/lang/String;IILjava/lang/String;)V

    .line 131
    return-void

    .line 133
    :cond_2a
    invoke-virtual {v1}, Lcom/codearts/xhx/SignProviders$Provider;->getExecutor()Lcom/codearts/xhx/SignProviders$Executor;

    move-result-object v1

    .line 134
    if-nez v1, :cond_4d

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5e73\u53f0\u672a\u7ed1\u5b9a\u6267\u884c\u5668\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v3, "fail"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v2, p2

    move-object v1, p3

    invoke-interface/range {v1 .. v6}, Lcom/codearts/xhx/SignProviders$Callback;->complete(ILjava/lang/String;IILjava/lang/String;)V

    .line 137
    return-void

    .line 140
    :cond_4d
    :try_start_4d
    invoke-interface {v1, p0, p1, p2, p3}, Lcom/codearts/xhx/SignProviders$Executor;->execute(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_50} :catch_51

    .line 144
    goto :goto_72

    .line 141
    :catch_51
    move-exception v0

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5e73\u53f0\u6267\u884c\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 143
    invoke-static {v0}, Lcom/codearts/xhx/SignProviders;->safeMessage(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 142
    const-string v3, "fail"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v2, p2

    move-object v1, p3

    invoke-interface/range {v1 .. v6}, Lcom/codearts/xhx/SignProviders$Callback;->complete(ILjava/lang/String;IILjava/lang/String;)V

    .line 145
    :goto_72
    return-void
.end method

.method private static field([Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 154
    if-eqz p0, :cond_11

    array-length v0, p0

    if-ge p1, v0, :cond_11

    aget-object v0, p0, p1

    if-nez v0, :cond_a

    goto :goto_11

    .line 157
    :cond_a
    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 155
    :cond_11
    :goto_11
    const-string p0, ""

    return-object p0
.end method

.method public static isRegistered(Ljava/lang/String;)Z
    .registers 2

    .line 88
    if-eqz p0, :cond_c

    sget-object v0, Lcom/codearts/xhx/SignProviders;->REGISTRY:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public static providerOf([Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 108
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/codearts/xhx/SignProviders;->field([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    const-string p0, "xhx"

    :cond_d
    return-object p0
.end method

.method public static register(Lcom/codearts/xhx/SignProviders$Provider;)V
    .registers 4

    .line 62
    if-eqz p0, :cond_2a

    .line 65
    sget-object v0, Lcom/codearts/xhx/SignProviders;->REGISTRY:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p0, Lcom/codearts/xhx/SignProviders$Provider;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/codearts/xhx/SignProviders$Provider;

    .line 66
    if-nez v0, :cond_f

    .line 69
    return-void

    .line 67
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Duplicate provider id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/codearts/xhx/SignProviders$Provider;->id:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Provider must not be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static safeMessage(Ljava/lang/Exception;)Ljava/lang/String;
    .registers 3

    .line 148
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 149
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    goto :goto_16

    .line 150
    :cond_11
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_1e

    :cond_16
    :goto_16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    .line 149
    :goto_1e
    return-object p0
.end method

.method public static sourceOf([Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 113
    const/4 v0, 0x5

    invoke-static {p0, v0}, Lcom/codearts/xhx/SignProviders;->field([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 114
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    const-string p0, "\u5b98\u7f51\u767b\u5f55"

    :cond_d
    return-object p0
.end method
