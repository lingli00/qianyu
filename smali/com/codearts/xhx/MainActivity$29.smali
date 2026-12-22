.class Lcom/codearts/xhx/MainActivity$29;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity;->runCookieCheckin(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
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

.field final synthetic val$providerId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2374
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$29;->this$0:Lcom/codearts/xhx/MainActivity;

    iput-object p2, p0, Lcom/codearts/xhx/MainActivity$29;->val$providerId:Ljava/lang/String;

    iput-object p3, p0, Lcom/codearts/xhx/MainActivity$29;->val$account:[Ljava/lang/String;

    iput p4, p0, Lcom/codearts/xhx/MainActivity$29;->val$generation:I

    iput-object p5, p0, Lcom/codearts/xhx/MainActivity$29;->val$callback:Lcom/codearts/xhx/SignProviders$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2376
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$29;->val$providerId:Ljava/lang/String;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$29;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$29;->val$account:[Ljava/lang/String;

    # invokes: Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/codearts/xhx/MainActivity;->access$2500(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$29$1;

    invoke-direct {v2, p0}, Lcom/codearts/xhx/MainActivity$29$1;-><init>(Lcom/codearts/xhx/MainActivity$29;)V

    invoke-static {v0, v1, v2}, Lcom/codearts/xhx/CheckinGate;->guard(Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;

    .line 2382
    return-void
.end method
