.class Lcom/codearts/xhx/MainActivity$37;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$n:I

.field final synthetic val$providerId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2717
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$37;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$37;->val$n:I

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$37;->val$providerId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2718
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$37;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$37;->val$n:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$37;->val$providerId:Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/MainActivity;->access$8000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    return-void
.end method
