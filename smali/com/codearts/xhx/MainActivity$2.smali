.class Lcom/codearts/xhx/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 207
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$2;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 208
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity$2;->this$0:Lcom/codearts/xhx/MainActivity;

    # invokes: Lcom/codearts/xhx/MainActivity;->endLogin()V
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->access$400(Lcom/codearts/xhx/MainActivity;)V

    return-void
.end method
