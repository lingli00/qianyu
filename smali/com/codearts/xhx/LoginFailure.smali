.class public final Lcom/codearts/xhx/LoginFailure;
.super Ljava/lang/Object;
.source "LoginFailure.java"


# static fields
.field private static final LOGIN_PAGE:Ljava/util/regex/Pattern;

.field private static final LOGIN_URL:Ljava/util/regex/Pattern;

.field private static final TEXT:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 15
    const-string v0, "\u767b\u5f55\u5df2\u8fc7\u671f|\u767b\u5f55\u5df2\u5931\u6548|\u767b\u5f55\u6001\u5df2\u5931\u6548|\u767b\u5f55\u6001\u5931\u6548|\u767b\u5f55\u72b6\u6001\u5931\u6548|\u4f1a\u8bdd\u5df2\u8fc7\u671f|\u4f1a\u8bdd\u5931\u6548|\u51ed\u8bc1\u5df2\u8fc7\u671f|\u767b\u5f55\u51ed\u8bc1\u5df2\u8fc7\u671f|\u8bf7\u91cd\u65b0\u767b\u5f55|\u8bf7\u5148\u767b\u5f55|\u672a\u767b\u5f55|\u5c1a\u672a\u767b\u5f55|\u91cd\u65b0\u767b\u5f55|\u9700\u8981\u767b\u5f55|not logged in|login required|unauthorized|invalid token|token expired|session expired|AUTH_AUTHORIZATION_VERIFY_FAILED"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/LoginFailure;->TEXT:Ljava/util/regex/Pattern;

    .line 22
    const-string v0, "\u8d26\u53f7\u767b\u5f55|\u626b\u7801\u767b\u5f55|\u77ed\u4fe1\u767b\u5f55|\u767b\u5f55/\u6ce8\u518c|\u767b\u5f55\u6ce8\u518c|\u7528\u6237\u534f\u8bae|\u9690\u79c1\u653f\u7b56|\u5bc6\u7801\u767b\u5f55|\u767b\u5f55\\s*<|>\\s*\u767b\u5f55<|sign\\s*in|log\\s*in|passport|cas\\.|sso|oauth2?/authorize"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/LoginFailure;->LOGIN_PAGE:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "^https?://([a-z0-9.-]+\\.)?(cas\\.baidu\\.com|wappass\\.baidu\\.com|passport\\.baidu\\.com|login\\.huaweicloud\\.com|auth\\.huaweicloud\\.com|id\\.huaweicloud\\.com|login\\.zhipuai\\.cn|login\\.xfyun\\.cn|open\\.weixin\\.qq\\.com|graph\\.qq\\.com|passport\\.trae\\.cn|login\\.trae\\.cn|xiaohuanxiong\\.com/login)(/|\\?|$|#)|/login|/signin|/sign-in|/passport|/oauth/authorize|\\?redirect="

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/codearts/xhx/LoginFailure;->LOGIN_URL:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byLoginPage(Ljava/lang/String;)Z
    .registers 2

    .line 45
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    sget-object v0, Lcom/codearts/xhx/LoginFailure;->LOGIN_PAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method public static byText(Ljava/lang/String;)Z
    .registers 2

    .line 40
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    sget-object v0, Lcom/codearts/xhx/LoginFailure;->TEXT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method public static byUrl(Ljava/lang/String;)Z
    .registers 2

    .line 50
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    sget-object v0, Lcom/codearts/xhx/LoginFailure;->LOGIN_URL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method public static isLoginFailure(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 60
    const-string v0, "invalid"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_a

    return v0

    .line 61
    :cond_a
    invoke-static {p1}, Lcom/codearts/xhx/LoginFailure;->byText(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    return v0

    .line 62
    :cond_11
    invoke-static {p2}, Lcom/codearts/xhx/LoginFailure;->byUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static reason(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 67
    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_32

    .line 68
    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_31

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 70
    :cond_31
    return-object p0

    .line 67
    :cond_32
    :goto_32
    const-string p0, "\u767b\u5f55\u5df2\u5931\u6548"

    return-object p0
.end method
