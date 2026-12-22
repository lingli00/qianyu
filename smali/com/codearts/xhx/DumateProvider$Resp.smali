.class final Lcom/codearts/xhx/DumateProvider$Resp;
.super Ljava/lang/Object;
.source "DumateProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/DumateProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Resp"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field status:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    const-string v0, ""

    iput-object v0, p0, Lcom/codearts/xhx/DumateProvider$Resp;->body:Ljava/lang/String;

    return-void
.end method
