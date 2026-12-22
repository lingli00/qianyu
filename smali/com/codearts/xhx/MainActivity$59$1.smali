.class Lcom/codearts/xhx/MainActivity$59$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/CheckinGate$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$59;->run()V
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
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$59;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$59;)V
    .registers 2

    .line 3631
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$59$1;->this$1:Lcom/codearts/xhx/MainActivity$59;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic run()Ljava/lang/Object;
    .registers 2

    .line 3631
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity$59$1;->run()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public run()Ljava/lang/Void;
    .registers 10

    .line 3633
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$59$1;->this$1:Lcom/codearts/xhx/MainActivity$59;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$59;->val$tok:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/WorkBuddyProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 3634
    const/4 v1, 0x0

    aget-object v2, v0, v1

    const-string v3, "invalid"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "fail"

    goto :goto_18

    :cond_16
    aget-object v2, v0, v1

    :goto_18
    move-object v5, v2

    .line 3635
    nop

    .line 3636
    const-string v2, "success"

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "already"

    aget-object v1, v0, v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    goto :goto_31

    :cond_2f
    const/4 v1, -0x1

    goto :goto_39

    :cond_31
    :goto_31
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$59$1;->this$1:Lcom/codearts/xhx/MainActivity$59;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$59;->val$tok:Ljava/lang/String;

    invoke-static {v1}, Lcom/codearts/xhx/WorkBuddyProvider;->balance(Ljava/lang/String;)I

    move-result v1

    :goto_39
    move v7, v1

    .line 3637
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$59$1;->this$1:Lcom/codearts/xhx/MainActivity$59;

    iget-object v3, v1, Lcom/codearts/xhx/MainActivity$59;->val$callback:Lcom/codearts/xhx/SignProviders$Callback;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$59$1;->this$1:Lcom/codearts/xhx/MainActivity$59;

    iget v4, v1, Lcom/codearts/xhx/MainActivity$59;->val$generation:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WorkBuddy\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v6, -0x1

    invoke-interface/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Callback;->complete(ILjava/lang/String;IILjava/lang/String;)V

    .line 3638
    const/4 v0, 0x0

    return-object v0
.end method
