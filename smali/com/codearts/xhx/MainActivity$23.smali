.class Lcom/codearts/xhx/MainActivity$23;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->startOAuth(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2118
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$23;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2120
    invoke-static {}, Lcom/codearts/xhx/WorkBuddyProvider;->oauthStart()Lorg/json/JSONObject;

    move-result-object v0

    .line 2121
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$23;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$23$1;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$23$1;-><init>(Lcom/codearts/xhx/MainActivity$23;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2141
    return-void
.end method
