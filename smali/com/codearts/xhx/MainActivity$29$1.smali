.class Lcom/codearts/xhx/MainActivity$29$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/CheckinGate$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/MainActivity$29;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/codearts/xhx/CheckinGate$Task<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/codearts/xhx/MainActivity$29;


# direct methods
.method constructor <init>(Lcom/codearts/xhx/MainActivity$29;)V
    .registers 2

    .line 2376
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$29$1;->this$1:Lcom/codearts/xhx/MainActivity$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic run()Ljava/lang/Object;
    .registers 2

    .line 2376
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity$29$1;->run()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public run()Ljava/lang/Void;
    .registers 6

    .line 2378
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity$29$1;->this$1:Lcom/codearts/xhx/MainActivity$29;

    iget-object v0, v0, Lcom/codearts/xhx/MainActivity$29;->this$0:Lcom/codearts/xhx/MainActivity;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity$29$1;->this$1:Lcom/codearts/xhx/MainActivity$29;

    iget-object v1, v1, Lcom/codearts/xhx/MainActivity$29;->val$providerId:Ljava/lang/String;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity$29$1;->this$1:Lcom/codearts/xhx/MainActivity$29;

    iget-object v2, v2, Lcom/codearts/xhx/MainActivity$29;->val$account:[Ljava/lang/String;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity$29$1;->this$1:Lcom/codearts/xhx/MainActivity$29;

    iget v3, v3, Lcom/codearts/xhx/MainActivity$29;->val$generation:I

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity$29$1;->this$1:Lcom/codearts/xhx/MainActivity$29;

    iget-object v4, v4, Lcom/codearts/xhx/MainActivity$29;->val$callback:Lcom/codearts/xhx/SignProviders$Callback;

    # invokes: Lcom/codearts/xhx/MainActivity;->runCookieCheckinInline(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    invoke-static {v0, v1, v2, v3, v4}, Lcom/codearts/xhx/MainActivity;->access$7300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    .line 2379
    const/4 v0, 0x0

    return-object v0
.end method
