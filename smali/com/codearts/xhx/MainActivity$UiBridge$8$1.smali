.class Lcom/codearts/xhx/MainActivity$UiBridge$8$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$UiBridge$8;

.field final synthetic val$json:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge$8;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1196
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$8$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$8;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$8$1;->val$json:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1197
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$8$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$8;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge$8;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.XHXUI&&XHXUI.onWbTasks&&XHXUI.onWbTasks("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$8$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$8;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$UiBridge$8;->val$keyWt:Ljava/lang/String;

    .line 1198
    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$8$1;->val$json:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1197
    # invokes: Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$3000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1199
    return-void
.end method
