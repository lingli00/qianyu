.class Lcom/codearts/xhx/MainActivity$49;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->fillBefore([Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$before:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$provider:Ljava/lang/String;

.field final synthetic val$seq:I

.field final synthetic val$tok:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3341
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$49;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$49;->val$provider:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$49;->val$tok:Ljava/lang/String;

    iput p4, p0, Lcom/codearts/xhx/MainActivity$49;->val$before:I

    iput-object p5, p0, Lcom/codearts/xhx/MainActivity$49;->val$key:Ljava/lang/String;

    iput p6, p0, Lcom/codearts/xhx/MainActivity$49;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 3343
    nop

    .line 3344
    :try_start_1
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$49;->val$provider:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$49;->val$tok:Ljava/lang/String;

    iget v2, p0, Lcom/codearts/xhx/MainActivity$49;->val$before:I

    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/StatsRepository;->balanceBefore(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_c

    goto :goto_e

    :catch_c
    move-exception v0

    const/4 v0, -0x1

    .line 3345
    :goto_e
    nop

    .line 3346
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$49;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->prevBefore:Ljava/util/concurrent/ConcurrentMap;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$9700(Lcom/codearts/xhx/MainActivity;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$49;->val$key:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3347
    if-ltz v0, :cond_44

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$49;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7b7e\u5230\u524d\u4f59\u989d\u56de\u63a8 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$49;->val$provider:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 3348
    :cond_44
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$49;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$49$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$49$1;-><init>(Lcom/codearts/xhx/MainActivity$49;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3349
    return-void
.end method
