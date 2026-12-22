.class final Lcom/codearts/xhx/CheckinGate$Entry;
.super Ljava/lang/Object;
.source "CheckinGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/CheckinGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field at:J

.field day:Ljava/lang/String;

.field ok:Z

.field value:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/codearts/xhx/CheckinGate$1;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Lcom/codearts/xhx/CheckinGate$Entry;-><init>()V

    return-void
.end method
