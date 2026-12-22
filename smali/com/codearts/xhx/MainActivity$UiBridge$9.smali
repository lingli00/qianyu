.class Lcom/codearts/xhx/MainActivity$UiBridge$9;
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

.field final synthetic val$pvTok:Ljava/lang/String;

.field final synthetic val$tokVal:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1207
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$9;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$9;->val$pvTok:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$UiBridge$9;->val$tokVal:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1207
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$9;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$9;->val$pvTok:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$9;->val$tokVal:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->addTokenAccount(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$3100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
