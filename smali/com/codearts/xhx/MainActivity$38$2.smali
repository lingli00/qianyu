.class Lcom/codearts/xhx/MainActivity$38$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$38;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$38;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$38;)V
    .registers 2

    .line 2734
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$38$2;->this$1:Lcom/codearts/xhx/MainActivity$38;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2735
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$38$2;->this$1:Lcom/codearts/xhx/MainActivity$38;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$38;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$38$2;->this$1:Lcom/codearts/xhx/MainActivity$38;

    iget v1, v1, Lcom/codearts/xhx/MainActivity$38;->val$n:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$38$2;->this$1:Lcom/codearts/xhx/MainActivity$38;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$38;->val$providerId:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$8000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    return-void
.end method
