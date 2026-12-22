.class Lcom/codearts/xhx/MainActivity$13;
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

    .line 306
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity$13;->this$0:Lcom/codearts/xhx/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 5

    .line 308
    # invokes: Lcom/codearts/xhx/MainActivity;->runMiniMaxCheckin([Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    invoke-static {p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->access$700(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    .line 309
    return-void
.end method
