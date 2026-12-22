.class Lcom/codearts/xhx/SignProviders$1;
.super Ljava/lang/Object;
.source "SignProviders.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/codearts/xhx/SignProviders;->all()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/codearts/xhx/SignProviders$Provider;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/codearts/xhx/SignProviders$Provider;Lcom/codearts/xhx/SignProviders$Provider;)I
    .registers 3

    .line 81
    iget-object p1, p1, Lcom/codearts/xhx/SignProviders$Provider;->id:Ljava/lang/String;

    iget-object p2, p2, Lcom/codearts/xhx/SignProviders$Provider;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 78
    check-cast p1, Lcom/codearts/xhx/SignProviders$Provider;

    check-cast p2, Lcom/codearts/xhx/SignProviders$Provider;

    invoke-virtual {p0, p1, p2}, Lcom/codearts/xhx/SignProviders$1;->compare(Lcom/codearts/xhx/SignProviders$Provider;Lcom/codearts/xhx/SignProviders$Provider;)I

    move-result p1

    return p1
.end method
