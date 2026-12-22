.class Lcom/codearts/xhx/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/codearts/xhx/SignProviders$Executor;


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

    .line 216
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$3;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 5

    .line 218
    # invokes: Lcom/codearts/xhx/MainActivity;->loadCurrent(ILcom/codearts/xhx/SignProviders$Callback;)V
    invoke-static {p1, p3, p4}, Lcom/codearts/xhx/MainActivity;->access$500(Lcom/codearts/xhx/MainActivity;ILcom/codearts/xhx/SignProviders$Callback;)V

    .line 219
    return-void
.end method
