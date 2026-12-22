.class Lcom/codearts/xhx/MainActivity$24;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->pollOAuth(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$gen:I

.field final synthetic val$n:I

.field final synthetic val$st:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2156
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$24;->val$st:Ljava/lang/String;

    iput p3, p0, Lcom/codearts/xhx/MainActivity$24;->val$gen:I

    iput p4, p0, Lcom/codearts/xhx/MainActivity$24;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2158
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$24;->val$st:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/WorkBuddyProvider;->oauthPoll(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2159
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$24;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$24$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$24$1;-><init>(Lcom/codearts/xhx/MainActivity$24;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2170
    return-void
.end method
