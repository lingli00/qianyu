.class Lcom/codearts/xhx/MainActivity$59;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->runWorkBuddyCheckin([Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/codearts/xhx/MainActivity;

.field final synthetic val$account:[Ljava/lang/String;

.field final synthetic val$callback:Lcom/codearts/xhx/SignProviders$Callback;

.field final synthetic val$generation:I

.field final synthetic val$tok:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Callback;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3629
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$59;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$59;->val$account:[Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$59;->val$tok:Ljava/lang/String;

    iput-object p4, p0, Lcom/codearts/xhx/MainActivity$59;->val$callback:Lcom/codearts/xhx/SignProviders$Callback;

    iput p5, p0, Lcom/codearts/xhx/MainActivity$59;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3631
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$59;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$59;->val$account:[Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/codearts/xhx/MainActivity;->access$2500(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/codearts/xhx/MainActivity$59$1;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$59$1;-><init>(Lcom/codearts/xhx/MainActivity$59;)V

    const-string v2, "workbuddy"

    invoke-static {v2, v0, v1}, Lcom/codearts/xhx/CheckinGate;->guard(Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;

    .line 3641
    return-void
.end method
