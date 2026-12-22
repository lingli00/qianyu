.class Lcom/codearts/xhx/MainActivity$55;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->scheduleCaptcha(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$generation:I


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3473
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$55;->this$0:Lcom/codearts/xhx/MainActivity;

    iput p2, p0, Lcom/codearts/xhx/MainActivity$55;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3474
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$55;->this$0:Lcom/codearts/xhx/MainActivity;

    iget v1, p0, Lcom/codearts/xhx/MainActivity$55;->val$generation:I

    # invokes: Lcom/codearts/xhx/MainActivity;->validRun(I)Z
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$9100(Lcom/codearts/xhx/MainActivity;I)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$55;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$55;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$55;->this$0:Lcom/codearts/xhx/MainActivity;

    # getter for: Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v1}, Lcom/codearts/xhx/MainActivity;->access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    # invokes: Lcom/codearts/xhx/MainActivity;->tapCaptcha(Landroid/webkit/WebView;)V
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$10700(Lcom/codearts/xhx/MainActivity;Landroid/webkit/WebView;)V

    :cond_1d
    return-void
.end method
