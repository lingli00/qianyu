.class Lcom/codearts/xhx/MainActivity$30$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/CheckinGate$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$30;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/codearts/xhx/CheckinGate$Task<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$30;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$30;)V
    .registers 2

    .line 2467
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$30$1;->this$1:Lcom/codearts/xhx/MainActivity$30;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic run()Ljava/lang/Object;
    .registers 2

    .line 2467
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity$30$1;->run()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public run()Ljava/lang/Void;
    .registers 9

    .line 2469
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$30$1;->this$1:Lcom/codearts/xhx/MainActivity$30;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$30;->val$cred:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/MiniMaxProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2470
    const/4 v1, 0x0

    aget-object v2, v0, v1

    const-string v3, "invalid"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v1, "fail"

    goto :goto_18

    :cond_16
    aget-object v1, v0, v1

    :goto_18
    move-object v4, v1

    .line 2471
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$30$1;->this$1:Lcom/codearts/xhx/MainActivity$30;

    iget-object v2, v1, Lcom/codearts/xhx/MainActivity$30;->val$callback:Lcom/codearts/xhx/SignProviders$Callback;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$30$1;->this$1:Lcom/codearts/xhx/MainActivity$30;

    iget v3, v1, Lcom/codearts/xhx/MainActivity$30;->val$generation:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiniMax Code\uff1a"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x1

    aget-object v0, v0, v5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v5, -0x1

    const/4 v6, -0x1

    invoke-interface/range {v2 .. v7}, Lcom/codearts/xhx/SignProviders$Callback;->complete(ILjava/lang/String;IILjava/lang/String;)V

    .line 2472
    const/4 v0, 0x0

    return-object v0
.end method
