.class Lcom/codearts/xhx/MainActivity$UiBridge$22;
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

.field final synthetic val$bad:Z

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1325
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$22;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$22;->val$key:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/codearts/xhx/MainActivity$UiBridge$22;->val$bad:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1325
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$22;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$22;->val$key:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/codearts/xhx/MainActivity$UiBridge$22;->val$bad:Z

    # invokes: Lcom/codearts/xhx/MainActivity;->markBad(Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$4400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method
