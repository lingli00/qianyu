.class Lcom/codearts/xhx/MainActivity$28$2$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$28$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$3:Lcom/codearts/xhx/MainActivity$28$2$1;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$28$2$1;)V
    .registers 2

    .line 2332
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .registers 2

    .line 2332
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/codearts/xhx/MainActivity$28$2$1$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .registers 8

    .line 2334
    if-nez p1, :cond_4

    const-string p1, ""

    .line 2335
    :cond_4
    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_25

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_25

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 2336
    :cond_25
    const-string v0, "\\\""

    const-string v2, "\""

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 2337
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u767e\u5ea6\u7f51\u9875\u7b7e\u5230\u54cd\u5e94: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0xa0

    const/4 v5, 0x0

    if-le v3, v4, :cond_4e

    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_4f

    :cond_4e
    move-object v3, p1

    :goto_4f
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 2338
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    .line 2339
    :try_start_63
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    aget-object v2, v2, v5

    if-eqz v2, :cond_81

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    aget-object v2, v2, v5

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_81

    monitor-exit v0

    return-void

    .line 2340
    :cond_81
    invoke-static {p1}, Lcom/codearts/xhx/LoginFailure;->byText(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a0

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "invalid"

    aput-object v2, p1, v5

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "\u7f51\u9875\u7aef\u767b\u5f55\u5df2\u5931\u6548"

    aput-object v2, p1, v1

    goto :goto_103

    .line 2341
    :cond_a0
    const-string v2, "\"success\":true"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c1

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "success"

    aput-object v2, p1, v5

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "\u7f51\u9875\u7b7e\u5230\u6210\u529f"

    aput-object v2, p1, v1

    goto :goto_103

    .line 2342
    :cond_c1
    const-string v2, "\u5df2\u9886\u53d6"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_eb

    const-string v2, "\u5df2\u7b7e\u5230"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d2

    goto :goto_eb

    .line 2343
    :cond_d2
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "fail"

    aput-object v2, p1, v5

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "\u7f51\u9875\u7b7e\u5230\u672a\u6210\u529f"

    aput-object v2, p1, v1

    goto :goto_103

    .line 2342
    :cond_eb
    :goto_eb
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "already"

    aput-object v2, p1, v5

    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$out:[Ljava/lang/String;

    const-string v2, "\u4eca\u65e5\u5df2\u7b7e\u5230"

    aput-object v2, p1, v1

    .line 2344
    :goto_103
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$28$2$1$1;->this$3:Lcom/codearts/xhx/MainActivity$28$2$1;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2$1;->this$2:Lcom/codearts/xhx/MainActivity$28$2;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28$2;->this$1:Lcom/codearts/xhx/MainActivity$28;

    iget-object p1, p1, Lcom/codearts/xhx/MainActivity$28;->val$lock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 2345
    monitor-exit v0

    .line 2346
    return-void

    .line 2345
    :catchall_110
    move-exception p1

    monitor-exit v0
    :try_end_112
    .catchall {:try_start_63 .. :try_end_112} :catchall_110

    throw p1
.end method
