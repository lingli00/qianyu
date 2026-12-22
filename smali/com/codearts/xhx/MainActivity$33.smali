.class Lcom/codearts/xhx/MainActivity$33;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2

    .line 2594
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$33;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2595
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$33;->this$0:Lcom/codearts/xhx/MainActivity;

    const/4 v1, 0x0

    # invokes: Lcom/codearts/xhx/MainActivity;->pollLogin(I)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$7900(Lcom/codearts/xhx/MainActivity;I)V

    return-void
.end method
