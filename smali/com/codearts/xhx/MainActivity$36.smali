.class Lcom/codearts/xhx/MainActivity$36;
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


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;)V
    .registers 2

    .line 2712
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$36;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2713
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$36;->this$0:Lcom/codearts/xhx/MainActivity;

    const-string v1, "\u672a\u68c0\u6d4b\u5230\u767b\u5f55\u72b6\u6001\uff1b\u82e5\u5df2\u767b\u5f55\uff0c\u70b9\u300c\u6211\u5df2\u767b\u5f55 \u00b7 \u7acb\u5373\u63d0\u53d6\u300d"

    # invokes: Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    return-void
.end method
