.class Lcom/codearts/xhx/MainActivity$UiBridge$13$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$UiBridge$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/codearts/xhx/MainActivity$UiBridge$13;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$UiBridge$13;)V
    .registers 2

    .line 1267
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$UiBridge$13$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1268
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$13$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$13;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge$13;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u6587\u4ef6\u4e0d\u5b58\u5728\uff1a\u8bf7\u628a xhx_desktop_cookie.txt \u653e\u5230 Download \u76ee\u5f55"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    .line 1269
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$UiBridge$13$1;->this$2:Lcom/codearts/xhx/MainActivity$UiBridge$13;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge$13;->this$1:Lcom/codearts/xhx/MainActivity$UiBridge;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$UiBridge;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->pushState()V
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$1700(Lcom/codearts/xhx/MainActivity;)V

    .line 1270
    return-void
.end method
