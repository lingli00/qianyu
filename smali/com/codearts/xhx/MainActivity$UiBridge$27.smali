.class Lcom/codearts/xhx/MainActivity$UiBridge$27;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1385
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 1387
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->val$key:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1388
    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u8d26\u53f7\u4e0d\u5b58\u5728"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void

    .line 1389
    :cond_16
    const/4 v1, 0x3

    aget-object v2, v0, v1

    const/4 v3, 0x0

    if-eqz v2, :cond_28

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_25

    goto :goto_28

    :cond_25
    aget-object v1, v0, v1

    goto :goto_2a

    :cond_28
    :goto_28
    aget-object v1, v0, v3

    .line 1390
    :goto_2a
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v2}, Lcom/codearts/xhx/MainActivity;->access$2000(Lcom/codearts/xhx/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, ""

    const-string v5, "hist"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1391
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1392
    const-string v6, "\n"

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v6, v2

    move v7, v3

    :goto_47
    if-ge v7, v6, :cond_74

    aget-object v8, v2, v7

    .line 1393
    if-eqz v8, :cond_71

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_54

    goto :goto_71

    .line 1394
    :cond_54
    const-string v9, "\\|"

    const/4 v10, -0x1

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    .line 1395
    array-length v10, v9

    const/4 v11, 0x1

    if-le v10, v11, :cond_68

    aget-object v9, v9, v11

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_68

    goto :goto_71

    .line 1396
    :cond_68
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0xa

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1392
    :cond_71
    :goto_71
    add-int/lit8 v7, v7, 0x1

    goto :goto_47

    .line 1398
    :cond_74
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$2000(Lcom/codearts/xhx/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1399
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u6e05\u7a7a "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u7684\u7b7e\u5230\u5386\u53f2"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1400
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$27;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 1401
    return-void
.end method
