.class Lcom/codearts/xhx/MainActivity$27;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->webDumateCheckin()[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$finalUrl:[Ljava/lang/String;

.field final synthetic val$lock:Ljava/lang/Object;

.field final synthetic val$out:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/Object;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2290
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$27;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$27;->val$lock:Ljava/lang/Object;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$27;->val$out:[Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$27;->val$finalUrl:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 2292
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$27;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    .line 2293
    :try_start_3
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$27;->val$out:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$27;->val$out:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    monitor-exit v0

    return-void

    .line 2294
    :cond_16
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$27;->val$finalUrl:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-static {v1}, Lcom/codearts/xhx/LoginFailure;->byUrl(Ljava/lang/String;)Z

    move-result v1

    .line 2295
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$27;->val$out:[Ljava/lang/String;

    if-eqz v1, :cond_25

    const-string v4, "invalid"

    goto :goto_27

    :cond_25
    const-string v4, "fail"

    :goto_27
    aput-object v4, v3, v2

    .line 2296
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$27;->val$out:[Ljava/lang/String;

    if-eqz v1, :cond_30

    const-string v1, "\u767e\u5ea6\u7f51\u9875\u7b7e\u5230\u88ab\u91cd\u5b9a\u5411\u5230\u767b\u5f55\u9875\uff0c\u767b\u5f55\u5df2\u5931\u6548"

    goto :goto_32

    :cond_30
    const-string v1, "\u7f51\u9875\u7b7e\u5230\u8d85\u65f6\uff08\u672a\u62ff\u5230\u7ed3\u679c\uff09"

    :goto_32
    const/4 v3, 0x1

    aput-object v1, v2, v3

    .line 2297
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$27;->val$lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 2298
    monitor-exit v0

    .line 2299
    return-void

    .line 2298
    :catchall_3c
    move-exception v1

    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_3c

    throw v1
.end method
