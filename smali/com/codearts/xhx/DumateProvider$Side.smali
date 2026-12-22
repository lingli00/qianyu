.class final Lcom/codearts/xhx/DumateProvider$Side;
.super Ljava/lang/Object;
.source "DumateProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/DumateProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Side"
.end annotation


# instance fields
.field credit:I

.field message:Ljava/lang/String;

.field name:Ljava/lang/String;

.field outcome:Ljava/lang/String;

.field streak:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 451
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 456
    const-string v0, ""

    iput-object v0, p0, Lcom/codearts/xhx/DumateProvider$Side;->message:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/codearts/xhx/DumateProvider$1;)V
    .registers 2

    .line 451
    invoke-direct {p0}, Lcom/codearts/xhx/DumateProvider$Side;-><init>()V

    return-void
.end method
