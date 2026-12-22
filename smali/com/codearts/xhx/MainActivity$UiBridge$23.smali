.class Lcom/codearts/xhx/MainActivity$UiBridge$23;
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

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1330
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-boolean p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1332
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-boolean v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->val$on:Z

    # setter for: Lcom/codearts/xhx/MainActivity;->autoOn:Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$4502(Lcom/codearts/xhx/MainActivity;Z)Z

    .line 1333
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$2000(Lcom/codearts/xhx/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "autoon"

    iget-boolean v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->val$on:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1334
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-boolean v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->val$on:Z

    if-eqz v1, :cond_2b

    const-string v1, "\u81ea\u52a8\u7b7e\u5230\u5df2\u5f00\u542f"

    goto :goto_2d

    :cond_2b
    const-string v1, "\u81ea\u52a8\u7b7e\u5230\u5df2\u5173\u95ed"

    :goto_2d
    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1335
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 1336
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->val$on:Z

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$23;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$UiBridge$23$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$UiBridge$23$1;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge$23;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1337
    :cond_4d
    return-void
.end method
