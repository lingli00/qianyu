.class public final synthetic Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/codearts/xhx/AccountDetailActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/codearts/xhx/AccountDetailActivity;ILjava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;->f$0:Lcom/codearts/xhx/AccountDetailActivity;

    iput p2, p0, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;->f$0:Lcom/codearts/xhx/AccountDetailActivity;

    iget v1, p0, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/codearts/xhx/AccountDetailActivity$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Lcom/codearts/xhx/AccountDetailActivity;->lambda$onCreate$0$com-codearts-xhx-AccountDetailActivity(ILjava/util/ArrayList;)V

    return-void
.end method
