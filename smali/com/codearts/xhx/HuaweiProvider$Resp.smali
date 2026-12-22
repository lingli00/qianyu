.class final Lcom/codearts/xhx/HuaweiProvider$Resp;
.super Ljava/lang/Object;
.source "HuaweiProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/HuaweiProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Resp"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field network:Z

.field status:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    const-string v0, ""

    iput-object v0, p0, Lcom/codearts/xhx/HuaweiProvider$Resp;->body:Ljava/lang/String;

    return-void
.end method
