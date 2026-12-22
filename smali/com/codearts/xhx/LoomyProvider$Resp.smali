.class Lcom/codearts/xhx/LoomyProvider$Resp;
.super Ljava/lang/Object;
.source "LoomyProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/LoomyProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Resp"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field network:Z

.field status:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/codearts/xhx/LoomyProvider$1;)V
    .registers 2

    .line 91
    invoke-direct {p0}, Lcom/codearts/xhx/LoomyProvider$Resp;-><init>()V

    return-void
.end method
