.class final Lcom/codearts/xhx/MainActivity$RunResult;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/codearts/xhx/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RunResult"
.end annotation


# instance fields
.field final alias:Ljava/lang/String;

.field final loginExpired:Z

.field final ms:J

.field final reason:Ljava/lang/String;

.field final status:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJ)V
    .registers 7

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$RunResult;->alias:Ljava/lang/String;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$RunResult;->status:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$RunResult;->reason:Ljava/lang/String;

    .line 127
    iput-boolean p4, p0, Lcom/codearts/xhx/MainActivity$RunResult;->loginExpired:Z

    iput-wide p5, p0, Lcom/codearts/xhx/MainActivity$RunResult;->ms:J

    .line 128
    return-void
.end method
