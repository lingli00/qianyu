.class public final Lcom/codearts/xhx/SignProviders$Provider;
.super Ljava/lang/Object;
.source "SignProviders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/SignProviders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Provider"
.end annotation


# instance fields
.field public final displayName:Ljava/lang/String;

.field private volatile executor:Lcom/codearts/xhx/SignProviders$Executor;

.field public final id:Ljava/lang/String;

.field public final loginUrl:Ljava/lang/String;

.field public final sourceLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V
    .registers 7

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    if-eqz p1, :cond_36

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_36

    .line 47
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/codearts/xhx/SignProviders$Provider;->id:Ljava/lang/String;

    .line 48
    const-string p1, ""

    if-nez p2, :cond_1a

    move-object p2, p1

    :cond_1a
    iput-object p2, p0, Lcom/codearts/xhx/SignProviders$Provider;->displayName:Ljava/lang/String;

    .line 49
    if-nez p3, :cond_1f

    move-object p3, p1

    :cond_1f
    iput-object p3, p0, Lcom/codearts/xhx/SignProviders$Provider;->loginUrl:Ljava/lang/String;

    .line 50
    if-eqz p4, :cond_2f

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_2e

    goto :goto_2f

    .line 51
    :cond_2e
    goto :goto_31

    :cond_2f
    :goto_2f
    const-string p4, "\u5b98\u7f51\u767b\u5f55"

    :goto_31
    iput-object p4, p0, Lcom/codearts/xhx/SignProviders$Provider;->sourceLabel:Ljava/lang/String;

    .line 52
    iput-object p5, p0, Lcom/codearts/xhx/SignProviders$Provider;->executor:Lcom/codearts/xhx/SignProviders$Executor;

    .line 53
    return-void

    .line 45
    :cond_36
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Provider id must not be empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$002(Lcom/codearts/xhx/SignProviders$Provider;Lcom/codearts/xhx/SignProviders$Executor;)Lcom/codearts/xhx/SignProviders$Executor;
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/codearts/xhx/SignProviders$Provider;->executor:Lcom/codearts/xhx/SignProviders$Executor;

    return-object p1
.end method


# virtual methods
.method public getExecutor()Lcom/codearts/xhx/SignProviders$Executor;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/codearts/xhx/SignProviders$Provider;->executor:Lcom/codearts/xhx/SignProviders$Executor;

    return-object v0
.end method
