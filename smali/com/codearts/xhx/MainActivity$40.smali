.class Lcom/codearts/xhx/MainActivity$40;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$ck:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$providerId:Ljava/lang/String;

.field final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2768
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$40;->val$name:Ljava/lang/String;

    iput-object p5, p0, Lcom/codearts/xhx/MainActivity$40;->val$ck:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 2770
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$name:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$7600(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2772
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->logLoginOk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v3, v2}, Lcom/codearts/xhx/MainActivity;->access$7000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2773
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u767b\u5f55\u6210\u529f\uff1auid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6a21\u5757 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 cookie\u952e="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$ck:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->cookieKeys(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$8400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2774
    const-string v0, "dumate"

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 2775
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4fdd\u5b58\u767b\u5f55\u6001 \u00b7 \u767e\u5ea6\u642d\u5b50\u51ed\u636e\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$ck:Ljava/lang/String;

    invoke-static {v2}, Lcom/codearts/xhx/DumateProvider;->credentialSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2777
    :cond_71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    if-eqz v1, :cond_92

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8f

    goto :goto_92

    :cond_8f
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    goto :goto_93

    :cond_92
    :goto_92
    move-object v1, v3

    :goto_93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2780
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/codearts/xhx/MainActivity;->access$8500(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2781
    move-object v4, v3

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$40;->val$ck:Ljava/lang/String;

    iget-object v6, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    iget-object v7, p0, Lcom/codearts/xhx/MainActivity$40;->val$name:Ljava/lang/String;

    iget-object v8, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->sourceOf(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$8600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    # invokes: Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static/range {v3 .. v9}, Lcom/codearts/xhx/MainActivity;->access$7100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2782
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    move-object v3, v4

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$40;->val$ck:Ljava/lang/String;

    iget-object v5, p0, Lcom/codearts/xhx/MainActivity$40;->val$uid:Ljava/lang/String;

    iget-object v6, p0, Lcom/codearts/xhx/MainActivity$40;->val$name:Ljava/lang/String;

    iget-object v7, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->val$providerId:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->sourceOf(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$8600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    # invokes: Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$2500(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2783
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V
    invoke-static {v2, v1}, Lcom/codearts/xhx/MainActivity;->access$8500(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2785
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_de

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->purgeAccountCache(Ljava/lang/String;)V
    invoke-static {v2, v0}, Lcom/codearts/xhx/MainActivity;->access$8700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2786
    :cond_de
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->purgeAccountStats(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$8800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2787
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->endLogin()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$400(Lcom/codearts/xhx/MainActivity;)V

    .line 2788
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8d26\u53f7\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2789
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$40;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 2791
    nop

    .line 2792
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$40$1;

    invoke-direct {v2, p0, v1}, Lcom/codearts/xhx/MainActivity$40$1;-><init>(Lcom/codearts/xhx/MainActivity$40;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2804
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2805
    return-void
.end method
