.class Lcom/codearts/xhx/MainActivity$UiBridge$7;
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

.field final synthetic val$keyWb:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1169
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$7;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$7;->val$keyWb:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1171
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$7;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$7;->val$keyWb:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1172
    if-nez v0, :cond_d

    return-void

    .line 1173
    :cond_d
    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/codearts/xhx/WorkBuddyProvider;->growthClaimAll(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1174
    aget-object v0, v0, v1

    .line 1175
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$7;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WorkBuddy \u6210\u957f\u503c\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1176
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$7;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$UiBridge$7$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$UiBridge$7$1;-><init>(Lcom/codearts/xhx/MainActivity$UiBridge$7;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1177
    return-void
.end method
