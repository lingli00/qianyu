.class public Lcom/codearts/xhx/QyBackCompat;
.super Ljava/lang/Object;

# 低版本安全入口：只有 API 33+ 才去加载真正实现，避免旧系统类加载失败。
.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static install(Lcom/codearts/xhx/MainActivity;)V
    .registers 3

    invoke-static {}, Landroid/os/Build$VERSION;->SDK_INT()I

    move-result v0

    const/16 v1, 0x21

    if-lt v0, v1, :done

    invoke-static {p0}, Lcom/codearts/xhx/QyBack33;->install(Lcom/codearts/xhx/MainActivity;)V

    :done
    return-void
.end method
