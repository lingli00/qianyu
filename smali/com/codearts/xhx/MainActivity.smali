.class public Lcom/codearts/xhx/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codearts/xhx/MainActivity$UiBridge;,
        Lcom/codearts/xhx/MainActivity$Bridge;,
        Lcom/codearts/xhx/MainActivity$RunResult;
    }
.end annotation


# static fields
.field private static final ACC:Ljava/lang/String; = "accts"

.field private static final ACCOUNT_TIMEOUT_MS:J = 0xea60L

.field private static final AUTO_RETRY_SKIP_MS:J = 0x1b7740L

.field private static final CHECKIN_FAILED:Ljava/lang/String; = "\u7b7e\u5230\u5931\u8d25"

.field private static final DESKTOP_PREFIX:Ljava/lang/String; = "desktopCookie_"

.field private static final HIS:Ljava/lang/String; = "hist"

.field private static final LOGINFAIL_TTL_MS:J = 0x927c0L

.field private static final LOGIN_EXPIRED:Ljava/lang/String; = "\u767b\u5f55\u5df2\u5931\u6548"

.field private static final LOGIN_SKIPPED_HINT:Ljava/lang/String; = "\u9700\u8865\u767b\u5f55"

.field private static final MAX_ATTEMPTS:I = 0x2

.field private static final MOBILE_UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

.field private static final REQ_BACKUP_EXPORT:I = 0x1c85

.field private static final REQ_BACKUP_IMPORT:I = 0x1c86

.field private static final STATS_ACCOUNTS:Ljava/lang/String; = "stats_accounts"

.field private static final STATS_AT:Ljava/lang/String; = "stats_at"

.field private static final STATS_CACHE_LOCK:Ljava/lang/Object;

.field private static final STATS_TTL_MS:J = 0x927c0L

.field private static final TAG:Ljava/lang/String; = "XHXAPP"


# instance fields
.field private accountCompleted:Z

.field private accountStartedAt:J

.field private final accts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private attempt:I

.field private autoOn:Z

.field private beforeSeq:I

.field private busy:Z

.field private cur:I

.field private curBefore:I

.field private curName:Ljava/lang/String;

.field private curTok:Ljava/lang/String;

.field private curUid:Ljava/lang/String;

.field private destroyed:Z

.field private dumateSeedStep:I

.field private finishing:Z

.field private lastLoginCaptureAt:J

.field private final logBuf:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private loginCancel:Landroid/widget/TextView;

.field private final loginFinalUrl:[Ljava/lang/String;

.field private loginMode:Z

.field private loginProvider:Ljava/lang/String;

.field private oauthBusy:Z

.field private oauthGeneration:I

.field private oauthStateValue:Ljava/lang/String;

.field private oauthUrlValue:Ljava/lang/String;

.field private pendingExportJson:Ljava/lang/String;

.field private final prevBefore:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final queue:Ljava/util/ArrayList;
.field private runProvider:Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private root:Landroid/widget/FrameLayout;

.field private runGeneration:I

.field private final runResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/codearts/xhx/MainActivity$RunResult;",
            ">;"
        }
    .end annotation
.end field

.field private final signStats:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation
.end field

.field private startedRun:I

.field private statsGeneration:I

.field private statsLoading:Z

.field private statsSnapshot:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation
.end field

.field private statusBarH:I

.field private final ui:Landroid/os/Handler;

.field private uiWeb:Landroid/webkit/WebView;

.field private volatile userActed:Z

.field private web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1442
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/codearts/xhx/MainActivity;->STATS_CACHE_LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    .line 67
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 74
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    .line 80
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    .line 82
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    .line 87
    const/4 v0, 0x0

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    .line 89
    const/4 v1, -0x1

    iput v1, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    iput v1, p0, Lcom/codearts/xhx/MainActivity;->startedRun:I

    iput v1, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    .line 90
    iput v0, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->attempt:I

    .line 91
    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    .line 92
    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->accountCompleted:Z

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    .line 93
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    .line 94
    const-string v1, ""

    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->curTok:Ljava/lang/String;

    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->curUid:Ljava/lang/String;

    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->curName:Ljava/lang/String;

    .line 95
    const-string v2, "xhx"

    iput-object v2, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    .line 98
    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    .line 99
    iput v0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    .line 100
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;

    .line 101
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    .line 103
    iput v0, p0, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    .line 104
    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->statsLoading:Z

    .line 108
    iput v0, p0, Lcom/codearts/xhx/MainActivity;->beforeSeq:I

    .line 130
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/codearts/xhx/MainActivity;->runResults:Ljava/util/List;

    .line 131
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/codearts/xhx/MainActivity;->accountStartedAt:J

    .line 133
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v4, p0, Lcom/codearts/xhx/MainActivity;->prevBefore:Ljava/util/concurrent/ConcurrentMap;

    .line 136
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v4, p0, Lcom/codearts/xhx/MainActivity;->signStats:Ljava/util/concurrent/ConcurrentMap;

    .line 139
    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->userActed:Z

    .line 143
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->loginFinalUrl:[Ljava/lang/String;

    .line 145
    iput-wide v2, p0, Lcom/codearts/xhx/MainActivity;->lastLoginCaptureAt:J

    .line 147
    iput v0, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    return-void
.end method

.method private L(Ljava/lang/String;)V
    .registers 4

    .line 367
    const-string v0, "XHXAPP"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    if-eqz p1, :cond_30

    const-string v0, ">>>"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "\u4f59\u989d="

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "\u8f6e\u8be2#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 370
    const-string v0, "\u8bca\u65ad"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "MiniMax \u62ff\u5230 token"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    :cond_2f
    return-void

    .line 371
    :cond_30
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 372
    :goto_35
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0xf0

    if-le v0, v1, :cond_45

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_35

    .line 373
    :cond_45
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->pushLog(Ljava/lang/String;)V

    .line 374
    return-void
.end method

.method private Lx(Ljava/lang/String;)V
    .registers 3

    .line 378
    if-nez p1, :cond_4

    const-string p1, ""

    :cond_4
    const-string v0, "XHXAPP"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    return-void
.end method

.method static synthetic access$000(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Lcom/codearts/xhx/MainActivity;Z)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->startAll(Z)V

    return-void
.end method

.method static synthetic access$10000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;IILjava/lang/String;)V
    .registers 6

    .line 67
    invoke-direct/range {p0 .. p5}, Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$10100(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$10200(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->startedRun:I

    return p0
.end method

.method static synthetic access$10202(Lcom/codearts/xhx/MainActivity;I)I
    .registers 2

    .line 67
    iput p1, p0, Lcom/codearts/xhx/MainActivity;->startedRun:I

    return p1
.end method

.method static synthetic access$10302(Lcom/codearts/xhx/MainActivity;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    return p1
.end method

.method static synthetic access$10400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->claimJs(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$10500(Lcom/codearts/xhx/MainActivity;IJ)V
    .registers 4

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/MainActivity;->scheduleCaptcha(IJ)V

    return-void
.end method

.method static synthetic access$10600(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->recreateWebView()V

    return-void
.end method

.method static synthetic access$10700(Lcom/codearts/xhx/MainActivity;Landroid/webkit/WebView;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->tapCaptcha(Landroid/webkit/WebView;)V

    return-void
.end method

.method static synthetic access$10800(Lcom/codearts/xhx/MainActivity;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lcom/codearts/xhx/MainActivity;->accountCompleted:Z

    return p0
.end method

.method static synthetic access$10900(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    return p0
.end method

.method static synthetic access$1100(Lcom/codearts/xhx/MainActivity;)Landroid/os/Handler;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$11000(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->next()V

    return-void
.end method

.method static synthetic access$11100(Lcom/codearts/xhx/MainActivity;)Ljava/util/concurrent/ConcurrentMap;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->signStats:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static synthetic access$11200(Lcom/codearts/xhx/MainActivity;Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->persistStatsEntry(Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    return-void
.end method

.method static synthetic access$11300(Lcom/codearts/xhx/MainActivity;Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->adoptIntoSnapshot(Lcom/codearts/xhx/StatsRepository$AccountStats;)V

    return-void
.end method

.method static synthetic access$11400(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;II)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;II)V

    return-void
.end method

.method static synthetic access$11500(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->onBridgeResult(ILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->startLogin()V

    return-void
.end method

.method static synthetic access$1300(Lcom/codearts/xhx/MainActivity;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/codearts/xhx/MainActivity;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/codearts/xhx/MainActivity;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->autoCheckIn()V

    return-void
.end method

.method static synthetic access$1600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    return-void
.end method

.method static synthetic access$1800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Lcom/codearts/xhx/MainActivity;->shortReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    return-void
.end method

.method static synthetic access$2000(Lcom/codearts/xhx/MainActivity;)Landroid/content/SharedPreferences;
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->dataJson()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->probeAll()V

    return-void
.end method

.method static synthetic access$2300()Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {}, Lcom/codearts/xhx/MainActivity;->ok()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->probeOneSync([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->startAll()V

    return-void
.end method

.method static synthetic access$2700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->startOne(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->openExternal(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->addTokenAccount(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->pullCookieNow(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->startLogin(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->applyDesktopImport(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3500(Lcom/codearts/xhx/MainActivity;)[Ljava/lang/String;
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->desktopCookieFilePaths()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Lcom/codearts/xhx/MainActivity;->readSmallFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->startOAuth(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3800(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->cancelOAuth()V

    return-void
.end method

.method static synthetic access$3900(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->openOAuthUrl()V

    return-void
.end method

.method static synthetic access$400(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->endLogin()V

    return-void
.end method

.method static synthetic access$4000(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4002(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->copyText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->deleteAccount(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->togglePause(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Z)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->markBad(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$4502(Lcom/codearts/xhx/MainActivity;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    return p1
.end method

.method static synthetic access$4600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->billsJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->pushBills(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4802(Lcom/codearts/xhx/MainActivity;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->userActed:Z

    return p1
.end method

.method static synthetic access$4900(Lcom/codearts/xhx/MainActivity;ZZ)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->loadStats(ZZ)V

    return-void
.end method

.method static synthetic access$500(Lcom/codearts/xhx/MainActivity;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->loadCurrent(ILcom/codearts/xhx/SignProviders$Callback;)V

    return-void
.end method

.method static synthetic access$5000(Lcom/codearts/xhx/MainActivity;I)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->haptic(I)V

    return-void
.end method

.method static synthetic access$5100(Lcom/codearts/xhx/MainActivity;)Ljava/util/LinkedList;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->exportLogs()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5300(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->startBackupExport()V

    return-void
.end method

.method static synthetic access$5400(Lcom/codearts/xhx/MainActivity;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->startBackupImport()V

    return-void
.end method

.method static synthetic access$5500(Lcom/codearts/xhx/MainActivity;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$5600(Lcom/codearts/xhx/MainActivity;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lcom/codearts/xhx/MainActivity;->statsLoading:Z

    return p0
.end method

.method static synthetic access$5602(Lcom/codearts/xhx/MainActivity;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->statsLoading:Z

    return p1
.end method

.method static synthetic access$5700(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    return p0
.end method

.method static synthetic access$5800(Lcom/codearts/xhx/MainActivity;)Ljava/util/List;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$5802(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 67
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$5900(Lcom/codearts/xhx/MainActivity;Ljava/util/List;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->statsJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->runCookieCheckin(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    return-void
.end method

.method static synthetic access$6000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->pushStats(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6100(Lcom/codearts/xhx/MainActivity;Ljava/util/List;I)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->saveStatsSnapshot(Ljava/util/List;I)V

    return-void
.end method

.method static synthetic access$6200(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->billsJsonCore(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6300(Lcom/codearts/xhx/MainActivity;)Landroid/webkit/WebView;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$6400(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->onLoginPageFinished(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6500(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    return p0
.end method

.method static synthetic access$6600(Lcom/codearts/xhx/MainActivity;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    return p0
.end method

.method static synthetic access$6602(Lcom/codearts/xhx/MainActivity;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    return p1
.end method

.method static synthetic access$6700(Lcom/codearts/xhx/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$6702(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$6800(Lcom/codearts/xhx/MainActivity;II)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->pollOAuth(II)V

    return-void
.end method

.method static synthetic access$6900(Lcom/codearts/xhx/MainActivity;Lorg/json/JSONObject;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->finishOAuth(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$700(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 4

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/MainActivity;->runMiniMaxCheckin([Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    return-void
.end method

.method static synthetic access$7000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/MainActivity;->logLoginOk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7100(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 67
    invoke-direct/range {p0 .. p6}, Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7200(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->probeOne([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->runCookieCheckinInline(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    return-void
.end method

.method static synthetic access$7400(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Lcom/codearts/xhx/MainActivity;->brief(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$7500(Lcom/codearts/xhx/MainActivity;Lorg/json/JSONObject;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->showMiniMaxCode(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$7600(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 67
    invoke-static {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$7700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->upsertMiniMax(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7900(Lcom/codearts/xhx/MainActivity;I)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->pollLogin(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->getInfo(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8000(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$8100(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 67
    invoke-static {p0, p1}, Lcom/codearts/xhx/MainActivity;->probeOf(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-static {p0, p1}, Lcom/codearts/xhx/MainActivity;->statusOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8300(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8400(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Lcom/codearts/xhx/MainActivity;->cookieKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8500(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8600(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Lcom/codearts/xhx/MainActivity;->sourceOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8700(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->purgeAccountCache(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8800(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->purgeAccountStats(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8900(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->probeOneSyncCore([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9000(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)I
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->fetchBalance(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$9100(Lcom/codearts/xhx/MainActivity;I)Z
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->validRun(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$9200(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    return p0
.end method

.method static synthetic access$9202(Lcom/codearts/xhx/MainActivity;I)I
    .registers 2

    .line 67
    iput p1, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    return p1
.end method

.method static synthetic access$9300(Lcom/codearts/xhx/MainActivity;I)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->dispatchCurrent(I)V

    return-void
.end method

.method static synthetic access$9400(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    return p0
.end method

.method static synthetic access$9500(Lcom/codearts/xhx/MainActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$9600(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;I)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->fillBefore([Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$9700(Lcom/codearts/xhx/MainActivity;)Ljava/util/concurrent/ConcurrentMap;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/codearts/xhx/MainActivity;->prevBefore:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static synthetic access$9800(Lcom/codearts/xhx/MainActivity;)I
    .registers 1

    .line 67
    iget p0, p0, Lcom/codearts/xhx/MainActivity;->beforeSeq:I

    return p0
.end method

.method static synthetic access$9900(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;I)I
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->beforeFor(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 690
    const-string v5, "xhx"

    const-string v6, "\u5b98\u7f51\u767b\u5f55"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    return-void
.end method

.method private addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 27

    .line 695
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    const-string v5, "teleagent"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :after_tg

    if-eqz v3, :need_tg_id

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :need_tg_id

    const-string v5, "teleagent"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :after_tg

    :need_tg_id
    invoke-static {v2}, Lcom/codearts/xhx/TeleAgentProvider;->accountIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 p3, v3

    :after_tg
    filled-new-array/range {p1 .. p6}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 696
    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 697
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "status_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "ready"

    invoke-interface {v6, v7, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 698
    iget-object v6, v0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v10, "\uff09"

    const-string v11, "\u66f4\u65b0\u8d26\u53f7\uff1a"

    const/4 v14, 0x3

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x5

    const-string v12, "\uff08"

    if-eqz v7, :cond_d3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    .line 699
    const/16 v19, 0x4

    aget-object v13, v7, v17

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d1

    invoke-direct {v0, v7}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d1

    .line 700
    invoke-direct {v0, v7}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 701
    aput-object v1, v7, v16

    aput-object v3, v7, v15

    aput-object p4, v7, v14

    .line 702
    aput-object v4, v7, v19

    aput-object p6, v7, v18

    .line 703
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 704
    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 705
    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 706
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8d

    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->purgeAccountCache(Ljava/lang/String;)V

    .line 707
    :cond_8d
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 708
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 709
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 710
    return-void

    .line 712
    :cond_d1
    goto/16 :goto_3f

    .line 713
    :cond_d3
    const/16 v19, 0x4

    iget-object v6, v0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_db
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_161

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    .line 714
    invoke-direct {v0, v7}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_15f

    if-eqz v3, :cond_15f

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_15f

    aget-object v13, v7, v15

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_15f

    .line 715
    invoke-direct {v0, v7}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 716
    aput-object v1, v7, v16

    aput-object v2, v7, v17

    aput-object p4, v7, v14

    aput-object v4, v7, v19

    aput-object p6, v7, v18

    .line 717
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 718
    invoke-direct {v0, v6}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 719
    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 721
    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->purgeAccountStats(Ljava/lang/String;)V

    .line 722
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 723
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 724
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 725
    return-void

    .line 727
    :cond_15f
    goto/16 :goto_db

    .line 729
    :cond_161
    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->purgeAccountCache(Ljava/lang/String;)V

    .line 730
    iget-object v6, v0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    filled-new-array/range {p1 .. p6}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 731
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 732
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 733
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 734
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u65b0\u589e\u8d26\u53f7\uff1a"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\u00b7 \u6a21\u5757 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 735
    return-void
.end method

.method private addTokenAccount(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 2746
    if-eqz p2, :cond_17

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_17

    .line 2750
    :cond_9
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$39;

    invoke-direct {v1, p0, p2, p1}, Lcom/codearts/xhx/MainActivity$39;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2763
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2764
    return-void

    .line 2747
    :cond_17
    :goto_17
    const-string p1, "\u8bf7\u5148\u7c98\u8d34\u51ed\u636e\uff08drt- \u6216 dt- \u5f00\u5934\uff09"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2748
    return-void
.end method

.method private adoptIntoSnapshot(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 7

    .line 3600
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 3601
    if-nez v0, :cond_5

    return-void

    .line 3602
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3603
    nop

    .line 3604
    const/4 v0, 0x0

    move v2, v0

    :goto_d
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    .line 3605
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 3606
    if-eqz v3, :cond_2a

    iget-object v4, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    iget-object v3, v3, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v1, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    goto :goto_2d

    .line 3604
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 3608
    :cond_2d
    :goto_2d
    if-nez v0, :cond_32

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3609
    :cond_32
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 3610
    return-void
.end method

.method private static aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-static {p2, p1}, Lcom/codearts/xhx/MainActivity;->meaningfulName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :not_name

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :not_name
    const-string v0, "minimax"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_minimax

    const-string p0, "MiniMax Code"

    goto :build

    :not_minimax
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_teleagent

    const-string p0, "TeleAgent"

    goto :build

    :not_teleagent
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_trae

    const-string p0, "Trae"

    goto :build

    :not_trae
    const-string v0, "workbuddy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_wb

    const-string p0, "WorkBuddy"

    goto :build

    :not_wb
    const-string v0, "dumate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_dumate

    const-string p0, "\u767e\u5ea6"

    goto :build

    :not_dumate
    const-string p0, "\u8d26\u53f7"

    :build
    if-nez p1, :p1_ok

    const-string p1, ""

    :p1_ok
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :tail_ok

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :tail_ok
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :not_empty

    const-string p1, "\u672a\u77e5"

    :not_empty
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private applyDesktopImport(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 499
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$18;

    move-object v2, p0

    move-object v6, p1

    move-object v4, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity$18;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 526
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 527
    return-void
.end method

.method private applyLoginWebSettings(Ljava/lang/String;)V
    .registers 5

    .line 2062
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 2063
    :cond_5
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 2064
    const-string v1, "workbuddy"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    const-string v1, "dumate"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_1f

    :cond_1d
    move p1, v2

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p1, 0x1

    .line 2065
    :goto_20
    if-eqz p1, :cond_25

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36"

    goto :goto_27

    :cond_25
    const-string v1, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    :goto_27
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 2066
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 2067
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 2068
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 2069
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 2070
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 2071
    return-void
.end method

.method private autoCheckIn()V
    .registers 2

    .line 3281
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_1f

    .line 3282
    :cond_15
    const-string v0, "\u542f\u52a8\u81ea\u52a8\u7b7e\u5230"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3283
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->startAll(Z)V

    .line 3284
    return-void

    .line 3281
    :cond_1f
    :goto_1f
    return-void
.end method

.method private backupJson()Ljava/lang/String;
    .registers 10

    .line 3873
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 3874
    const-string v1, "app"

    const-string v2, "qianyu-assistant"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3875
    const-string v1, "schema"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 3876
    const-string v1, "exportedAt"

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd HH:mm"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3877
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 3878
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_34
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_7a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 3879
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 3880
    const-string v7, "provider"

    invoke-direct {p0, v4}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3881
    const-string v7, "source"

    invoke-direct {p0, v4}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3882
    const-string v7, "alias"

    const/4 v8, 0x0

    aget-object v8, v4, v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3883
    const-string v7, "token"

    aget-object v8, v4, v2

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3884
    const-string v7, "uid"

    aget-object v5, v4, v5

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3885
    const-string v5, "name"

    const/4 v7, 0x3

    aget-object v4, v4, v7

    invoke-virtual {v6, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3886
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 3887
    goto :goto_34

    .line 3888
    :cond_7a
    const-string v2, "accounts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3889
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 3890
    const-string v2, "auto"

    iget-boolean v3, p0, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 3891
    const-string v2, "settings"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3892
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_94} :catch_95

    return-object v0

    .line 3893
    :catch_95
    move-exception v0

    .line 3894
    const/4 v0, 0x0

    return-object v0
.end method

.method private baseForRefresh(Z)Ljava/util/HashMap;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 1580
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    const-string v1, "snap"

    invoke-direct {p0, p1, v0, v1}, Lcom/codearts/xhx/MainActivity;->fromSnapshot(ZLjava/util/List;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    .line 1582
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_33

    if-nez p1, :cond_33

    .line 1583
    nop

    .line 1585
    :try_start_11
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "stats_accounts"

    const-string v2, ""

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->readCache(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_21} :catch_22

    .line 1586
    goto :goto_24

    :catch_22
    move-exception p1

    const/4 p1, 0x0

    .line 1587
    :goto_24
    if-eqz p1, :cond_33

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_33

    .line 1588
    const/4 v0, 0x0

    const-string v1, "disk"

    invoke-direct {p0, v0, p1, v1}, Lcom/codearts/xhx/MainActivity;->fromSnapshot(ZLjava/util/List;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    .line 1591
    :cond_33
    return-object v0
.end method

.method private beforeFor(Ljava/lang/String;I)I
    .registers 4

    .line 3355
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    if-ltz v0, :cond_7

    iget p1, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    return p1

    .line 3356
    :cond_7
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->prevBefore:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 3357
    if-nez p1, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_16
    return p2
.end method

.method private beginRun()V
    .registers 3

    .line 3273
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->startedRun:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->accountCompleted:Z

    .line 3274
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->runResults:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3275
    const-string v0, "window.XHXUI&&XHXUI.onBusy&&XHXUI.onBusy(true)"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 3276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "=== \u5f00\u59cb\u7b7e\u5230\uff0c\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u8d26\u53f7 ==="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3277
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->next()V

    .line 3278
    return-void
.end method

.method private billsJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1792
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1793
    if-nez v0, :cond_9

    const-string p1, "{\"error\":\"\u8d26\u53f7\u4e0d\u5b58\u5728\"}"

    return-object p1

    .line 1794
    :cond_9
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/codearts/xhx/MainActivity$20;

    invoke-direct {v2, p0, p1}, Lcom/codearts/xhx/MainActivity$20;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {v1, v0, p1, v2}, Lcom/codearts/xhx/CheckinGate;->run(Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1797
    if-nez p1, :cond_21

    const-string p1, "{\"error\":\"\u540c\u8d26\u53f7\u4e0a\u4e00\u6b21\u64cd\u4f5c\u8fd8\u5728\u8fdb\u884c\uff0c\u7a0d\u540e\u518d\u8bd5\"}"

    :cond_21
    return-object p1
.end method

.method private billsJsonCore(Ljava/lang/String;)Ljava/lang/String;
    .registers 22

    .line 1801
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "total"

    const-string v3, "error"

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1803
    :try_start_d
    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1804
    if-nez v5, :cond_1d

    const-string v0, "\u8d26\u53f7\u4e0d\u5b58\u5728"

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1805
    :cond_1d
    const-string v6, "key"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1806
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 1807
    const-string v7, "minimax"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_31} :catch_40e

    const-string v8, "hint"

    const/4 v9, -0x1

    const-string v10, "bal_"

    const-string v11, "balance"

    const/4 v12, 0x1

    const-string v13, "items"

    if-eqz v7, :cond_72

    .line 1808
    :try_start_3d
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/MiniMaxProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1809
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1810
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1811
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_6d

    const-string v0, "MiniMax \u7684\u79ef\u5206\u5728 console \u5957\u9910\u7a97\u53e3\u91cc\uff0c\u8fd9\u91cc\u53ea\u5217\u7b7e\u5230\u8bb0\u5f55"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1812
    :cond_6d
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1814
    :cond_72
    const-string v7, "teleagent"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b3

    .line 1815
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/TeleAgentProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1816
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1817
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1818
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_ae

    const-string v0, "TeleAgent \u79ef\u5206\u6279\u6b21\u6765\u81ea portal /points/detail"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1819
    :cond_ae
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1821
    :cond_b3
    const-string v7, "trae-cn"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f4

    .line 1822
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/TraeProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1823
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1824
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1825
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_ef

    const-string v0, "Trae CN \u53ea\u63d0\u4f9b\u79ef\u5206\u603b\u989d\uff0c\u6ca1\u6709\u6279\u6b21\u6d41\u6c34"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1826
    :cond_ef
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1828
    :cond_f4
    const-string v7, "huawei"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_135

    .line 1829
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/HuaweiProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1830
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1831
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1832
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_130

    const-string v0, "\u534e\u4e3a\u7801\u9053\u53ea\u63d0\u4f9b\u79ef\u5206\u6c60\u603b\u989d\uff0c\u6ca1\u6709\u9010\u7b14\u6d41\u6c34"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1833
    :cond_130
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1835
    :cond_135
    const-string v7, "loomy"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_176

    .line 1836
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/LoomyProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1837
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1838
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1839
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_171

    const-string v0, "Loomy \u6682\u65e0\u53ef\u5c55\u793a\u7684\u79ef\u5206\u8bb0\u5f55"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1840
    :cond_171
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1842
    :cond_176
    const-string v7, "astudio"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1b7

    .line 1843
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/AStudioProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1844
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1845
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1846
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_1b2

    const-string v0, "AStudio \u6682\u65e0\u53ef\u5c55\u793a\u7684\u79ef\u5206\u8bb0\u5f55"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1847
    :cond_1b2
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1849
    :cond_1b7
    const-string v7, "qoder"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1f8

    .line 1850
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/QoderProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1851
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1852
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1853
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_1f3

    const-string v0, "Qoder \u53ea\u63d0\u4f9b\u989d\u5ea6\u6c47\u603b\uff0c\u6ca1\u6709\u9010\u7b14\u6d41\u6c34"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1854
    :cond_1f3
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1856
    :cond_1f8
    const-string v7, "zhipu"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_239

    .line 1857
    aget-object v2, v5, v12

    invoke-static {v2}, Lcom/codearts/xhx/ZhipuProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1858
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1859
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1860
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_234

    const-string v0, "\u667a\u8c31\u6e05\u8a00\u53ea\u63d0\u4f9b\u79ef\u5206\u4f59\u989d\uff0c\u6ca1\u6709\u9010\u7b14\u6d41\u6c34"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1861
    :cond_234
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1863
    :cond_239
    const-string v7, "dumate"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_243
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_243} :catch_40e

    const-string v15, "expire"

    move/from16 v16, v12

    const-string v12, "name"

    const-string v14, "points"

    move-object/from16 v18, v10

    const-string v9, ""

    if-eqz v7, :cond_2f5

    .line 1864
    :try_start_251
    aget-object v5, v5, v16

    invoke-static {v5}, Lcom/codearts/xhx/DumateProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 1865
    invoke-virtual {v4, v13, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1866
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, v18

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, -0x1

    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1868
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1869
    nop

    .line 1870
    const/4 v6, 0x0

    const-wide/16 v10, 0x0

    :goto_282
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_2d5

    .line 1871
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 1872
    if-nez v7, :cond_295

    move-object/from16 v16, v5

    move/from16 p1, v6

    move-object/from16 v19, v14

    goto :goto_2ce

    .line 1873
    :cond_295
    move-object/from16 v16, v5

    move v13, v6

    move-wide/from16 v17, v10

    const-wide/16 v5, 0x0

    invoke-virtual {v7, v14, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 1874
    add-long v5, v17, v10

    .line 1875
    move-wide/from16 v17, v5

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1876
    const-string v6, "\u79ef\u5206\u5305"

    invoke-virtual {v7, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v12, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1877
    invoke-virtual {v5, v14, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1878
    move/from16 p1, v13

    move-object/from16 v19, v14

    const-wide/16 v10, 0x0

    invoke-virtual {v7, v2, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    invoke-virtual {v5, v2, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1879
    invoke-virtual {v7, v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v15, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1880
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-wide/from16 v10, v17

    .line 1870
    :goto_2ce
    add-int/lit8 v6, p1, 0x1

    move-object/from16 v5, v16

    move-object/from16 v14, v19

    goto :goto_282

    .line 1882
    :cond_2d5
    move-object/from16 v16, v5

    move-wide/from16 v17, v10

    const-string v2, "packs"

    invoke-virtual {v4, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1883
    const-string v0, "packsTotal"

    move-wide/from16 v10, v17

    invoke-virtual {v4, v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1884
    invoke-virtual/range {v16 .. v16}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_2f0

    const-string v0, "\u5f53\u524d\u6ca1\u6709\u751f\u6548\u4e2d\u7684\u79ef\u5206\u5305"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1885
    :cond_2f0
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1887
    :cond_2f5
    move-object/from16 v19, v14

    move-object/from16 v10, v18

    const-string v2, "workbuddy"

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33b

    .line 1888
    aget-object v2, v5, v16

    invoke-static {v2}, Lcom/codearts/xhx/WorkBuddyProvider;->bills(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1889
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1890
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, -0x1

    invoke-interface {v5, v0, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v4, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1891
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_336

    const-string v0, "\u8be5\u8d26\u53f7\u6682\u65e0\u79ef\u5206\u5957\u9910\uff08\u989d\u5ea6\u5df2\u7528\u5c3d\u6216\u5c1a\u672a\u53d1\u653e\uff09"

    invoke-virtual {v4, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1892
    :cond_336
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1894
    :cond_33b
    aget-object v2, v5, v16

    invoke-direct {v1, v2}, Lcom/codearts/xhx/MainActivity;->fetchBillsWithRetry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1895
    if-eqz v2, :cond_401

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_34f

    goto/16 :goto_401

    .line 1900
    :cond_34f
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1901
    const-string v2, "data"

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1902
    if-nez v2, :cond_35e

    const/4 v2, 0x0

    goto :goto_362

    :cond_35e
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1903
    :goto_362
    if-nez v2, :cond_371

    const-string v0, "\u54cd\u5e94\u7f3a\u5c11 data.items"

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4, v13, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1904
    :cond_371
    const/4 v14, 0x0

    :goto_372
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v14, v5, :cond_3d8

    .line 1905
    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 1906
    if-nez v5, :cond_389

    move-object/from16 v16, v2

    move-object/from16 v18, v11

    move-object/from16 v17, v12

    move-object/from16 v8, v19

    const-wide/16 v1, 0x0

    goto :goto_3cb

    .line 1907
    :cond_389
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 1908
    const-string v8, "event_name"

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1909
    move-object/from16 v16, v2

    move-object/from16 v18, v11

    move-object/from16 v17, v12

    move-object/from16 v8, v19

    const-wide/16 v1, 0x0

    invoke-virtual {v5, v8, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-virtual {v7, v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1910
    const-string v11, "created_at"

    invoke-virtual {v5, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1911
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_3ba

    const-string v11, "grant_at"

    invoke-virtual {v5, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1912
    :cond_3ba
    const-string v12, "time"

    invoke-virtual {v7, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1913
    const-string v11, "expire_at"

    invoke-virtual {v5, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v15, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1914
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1904
    :goto_3cb
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-object/from16 v19, v8

    move-object/from16 v2, v16

    move-object/from16 v12, v17

    move-object/from16 v11, v18

    goto :goto_372

    .line 1916
    :cond_3d8
    move-object/from16 v18, v11

    invoke-virtual {v4, v13, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1917
    invoke-direct/range {p0 .. p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, -0x1

    invoke-interface {v1, v0, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    move-object/from16 v1, v18

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1918
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1896
    :cond_401
    :goto_401
    const-string v0, "\u8d26\u5355\u63a5\u53e3\u65e0\u8fd4\u56de\uff08\u7ad9\u70b9\u6309 IP \u9650\u6d41\uff0c\u7a0d\u540e\u91cd\u8bd5\uff09"

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1897
    invoke-virtual {v4, v13, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1898
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_40d
    .catch Ljava/lang/Exception; {:try_start_251 .. :try_end_40d} :catch_40e

    return-object v0

    .line 1919
    :catch_40e
    move-exception v0

    .line 1920
    :try_start_40f
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_416
    .catch Ljava/lang/Exception; {:try_start_40f .. :try_end_416} :catch_417

    goto :goto_418

    :catch_417
    move-exception v0

    .line 1921
    :goto_418
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static brief(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 2481
    if-eqz p0, :cond_38

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_38

    .line 2482
    :cond_9
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 2483
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb4

    if-le v0, v1, :cond_37

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_37
    return-object p0

    .line 2481
    :cond_38
    :goto_38
    const-string p0, "no-response"

    return-object p0
.end method

.method private byKey(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 746
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v1

    .line 747
    :cond_1d
    const/4 p1, 0x0

    return-object p1
.end method

.method private cancelOAuth()V
    .registers 2

    .line 2214
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    if-nez v0, :cond_5

    return-void

    .line 2215
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    .line 2216
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    .line 2217
    const-string v0, "OAuth\uff1a\u5df2\u53d6\u6d88\u7b49\u5f85"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2218
    const-string v0, "window.XHXUI&&XHXUI.onOAuth&&XHXUI.onOAuth(\'idle\',\'\',\'\')"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 2219
    return-void
.end method

.method private captureLoginNow(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 2877
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->hostsOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->cookieFor([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2878
    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->cookieKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2879
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u767b\u5f55\u6293\u53d6\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09\u00b7 cookie\u952e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2880
    const-string v1, "dumate"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 2881
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u767e\u5ea6\u642d\u5b50\u51ed\u636e\u6838\u5bf9\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->credentialSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2883
    :cond_4e
    invoke-static {p1, v0}, Lcom/codearts/xhx/MainActivity;->readyOf(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 2884
    const-string p1, "\u767b\u5f55\u6293\u53d6\uff1a\u8fd8\u6ca1\u8bfb\u5230\u5173\u952e cookie\uff0c\u7ee7\u7eed\u7b49\u9875\u9762\u8df3\u8f6c/\u8f6e\u8be2"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2885
    return-void

    .line 2887
    :cond_5a
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$43;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/codearts/xhx/MainActivity$43;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2900
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2901
    return-void
.end method

.method private claimJs(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 3661
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "var H={\'Authorization\':\'Bearer "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\',\'Content-Type\':\'application/json\',\'X-Client-Platform\':\'web\',\'X-Raccoon-Language\':\'zh\',\'Accept\':\'application/json, text/plain, */*\'};"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3662
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(function(){try{if(window._cs)return;window._cs=true;function r2(k,s,b){try{XHX.r(k,s,b,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ");}catch(e){}}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "fetch(\'https://xiaohuanxiong.com/api/web/points/v2/daily-claim/prepare\',{method:\'POST\',headers:H,body:\'{}\',credentials:\'include\'}).then(function(r){return r.text().then(function(t){r2(\'prepare\',r.status,t.slice(0,200));var j=null;try{j=JSON.parse(t);}catch(e){}var ct=j&&j.data&&j.data.claim_token;if(!ct){r2(\'nocap\',0,\'no claim_token\');return;}start(ct);});}).catch(function(e){r2(\'prepareErr\',0,String(e));});function start(ct){var d=document.createElement(\'div\');d.id=\'captcha-element\';d.style.cssText=\'position:fixed;left:0;top:0;width:360px;height:40px;z-index:2147483000;\';document.body.appendChild(d);var b=document.createElement(\'button\');b.id=\'sendCodeButton\';b.style.cssText=\'position:fixed;left:0;top:60px;z-index:2147483000;\';b.textContent=\'v\';document.body.appendChild(b);function claim(param){if(window._pd)return;window._pd=true;fetch(\'https://xiaohuanxiong.com/api/web/points/v2/daily-claim\',{method:\'POST\',headers:H,body:JSON.stringify({claim_token:ct,captcha_param:param}),credentials:\'include\'}).then(function(r){return r.text().then(function(t){r2(\'claim\',r.status,t.slice(0,300));});}).catch(function(e){r2(\'claimErr\',0,String(e));});}function run(){window.initAliyunCaptcha({SceneId:\'1pkmy0x3\',prefix:\'hk1r5l\',mode:\'embed\',element:\'#captcha-element\',button:\'#sendCodeButton\',language:\'cn\',slideStyle:{width:360,height:40},getInstance:function(){return null;},onBizResultCallback:function(){return null;},captchaVerifyCallback:function(param){try{claim(param);}catch(e){}return {captchaResult:true,bizResult:true};}});setTimeout(function(){try{b.tabIndex=0;b.focus();}catch(e){}},400);}if(window.initAliyunCaptcha){run();}else{var s=document.createElement(\'script\');s.src=\'https://o.alicdn.com/captcha-frontend/aliyunCaptcha/AliyunCaptcha.js\';s.onload=run;s.onerror=function(){r2(\'sdkErr\',0,\'loadfail\');};document.head.appendChild(s);}setTimeout(function(){window._capDone=true;},30000);}}catch(e){r2(\'err\',0,String(e));}})();"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private clearLoginExpired(Ljava/lang/String;)V
    .registers 5

    .line 943
    if-eqz p1, :cond_6f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_6f

    .line 944
    :cond_9
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginfail_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginfailmsg_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginfailset_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 945
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 946
    return-void

    .line 943
    :cond_6f
    :goto_6f
    return-void
.end method

.method private completeCurrent(ILjava/lang/String;II)V
    .registers 11

    .line 3497
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V

    .line 3498
    return-void
.end method

.method private completeCurrent(ILjava/lang/String;IILjava/lang/String;)V
    .registers 20

    .line 3505
    move-object/from16 v2, p2

    move/from16 v7, p4

    move-object/from16 v8, p5

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->validRun(I)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 3506
    :cond_d
    const/4 v9, 0x1

    iput-boolean v9, p0, Lcom/codearts/xhx/MainActivity;->accountCompleted:Z

    .line 3507
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    .line 3508
    iget-wide v3, p0, Lcom/codearts/xhx/MainActivity;->accountStartedAt:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_23

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/codearts/xhx/MainActivity;->accountStartedAt:J

    sub-long v5, v3, v5

    .line 3509
    :cond_23
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v3, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, [Ljava/lang/String;

    .line 3510
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ">>> "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u4f59\u989d="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3513
    const-string v1, "success"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v11, "fail"

    if-eqz v1, :cond_5b

    const-string v1, "ok"

    goto :goto_65

    :cond_5b
    const-string v1, "already"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_64

    goto :goto_65

    :cond_64
    move-object v1, v11

    .line 3514
    :goto_65
    const-string v12, ""

    if-eqz v8, :cond_75

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_70

    goto :goto_75

    :cond_70
    invoke-static {v8}, Lcom/codearts/xhx/MainActivity;->shortReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_76

    :cond_75
    :goto_75
    move-object v3, v12

    .line 3515
    :goto_76
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[\u7ed3\u679c] "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v13, v10, v0

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, " \u00b7 "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "ms"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3517
    if-eqz v8, :cond_bb

    const-string v1, "\u767b\u5f55\u5df2\u5931\u6548"

    invoke-virtual {v8, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_bb

    const-string v1, "invalid"

    goto :goto_bc

    :cond_bb
    move-object v1, v2

    .line 3516
    :goto_bc
    const/4 v3, 0x0

    invoke-static {v1, v8, v3}, Lcom/codearts/xhx/LoginFailure;->isLoginFailure(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 3518
    iget-object v13, p0, Lcom/codearts/xhx/MainActivity;->runResults:Ljava/util/List;

    move v1, v0

    new-instance v0, Lcom/codearts/xhx/MainActivity$RunResult;

    aget-object v1, v10, v1

    if-nez v8, :cond_cc

    move-object v3, v12

    goto :goto_cd

    :cond_cc
    move-object v3, v8

    :goto_cd
    invoke-direct/range {v0 .. v6}, Lcom/codearts/xhx/MainActivity$RunResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJ)V

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3519
    move/from16 v0, p3

    invoke-direct {p0, v2, v0, v7}, Lcom/codearts/xhx/MainActivity;->record(Ljava/lang/String;II)V

    .line 3520
    invoke-direct {p0, v10}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3521
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_112

    .line 3522
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "done_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3524
    :cond_112
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "status_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_136

    const-string v5, "pending"

    goto :goto_138

    :cond_136
    const-string v5, "claimed"

    :goto_138
    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3525
    if-eqz v4, :cond_149

    .line 3526
    if-nez v8, :cond_144

    goto :goto_145

    :cond_144
    move-object v12, v8

    :goto_145
    invoke-direct {p0, v0, v12}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_152

    .line 3528
    :cond_149
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_152

    .line 3529
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 3531
    :cond_152
    :goto_152
    if-ltz v7, :cond_18d

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bal_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "prevbal_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3532
    :cond_18d
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_196

    invoke-direct {p0, v10, v7}, Lcom/codearts/xhx/MainActivity;->feedStats([Ljava/lang/String;I)V

    .line 3533
    :cond_196
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 3534
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$57;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$57;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3539
    return-void
.end method

.method private cookieFor([Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 786
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 787
    :try_start_4
    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v1

    .line 788
    :goto_9
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 789
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_11
    const/16 v5, 0x3d

    if-ge v4, v2, :cond_63

    aget-object v6, p1, v4

    .line 790
    nop

    .line 791
    :try_start_18
    invoke-virtual {v0, v6}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1c} :catch_1d

    goto :goto_1f

    :catch_1d
    move-exception v6

    const/4 v6, 0x0

    .line 792
    :goto_1f
    if-eqz v6, :cond_60

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_28

    goto :goto_60

    .line 793
    :cond_28
    const-string v7, ";\\s*"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v8, v3

    :goto_30
    if-ge v8, v7, :cond_60

    aget-object v9, v6, v8

    .line 794
    invoke-virtual {v9, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    .line 795
    if-gtz v10, :cond_3b

    goto :goto_5d

    .line 796
    :cond_3b
    invoke-virtual {v9, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 797
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5d

    invoke-virtual {v1, v11}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_50

    goto :goto_5d

    .line 798
    :cond_50
    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 793
    :cond_5d
    :goto_5d
    add-int/lit8 v8, v8, 0x1

    goto :goto_30

    .line 789
    :cond_60
    :goto_60
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 801
    :cond_63
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 802
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_70
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 803
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_87

    const-string v2, "; "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 804
    :cond_87
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 805
    goto :goto_70

    .line 806
    :cond_9f
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private cookieHostSummary(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 821
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 822
    :try_start_4
    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v1

    .line 823
    :goto_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 824
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->hostsOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v2, :cond_64

    aget-object v4, p1, v3

    .line 825
    nop

    .line 826
    :try_start_19
    invoke-virtual {v0, v4}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1d} :catch_1e

    goto :goto_20

    :catch_1e
    move-exception v5

    const/4 v5, 0x0

    .line 827
    :goto_20
    const-string v6, "https://"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 828
    const-string v6, " | "

    if-eqz v5, :cond_4e

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_33

    goto :goto_4e

    .line 833
    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_3c

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 834
    :cond_3c
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x3a

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v5}, Lcom/codearts/xhx/MainActivity;->cookieKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_61

    .line 829
    :cond_4e
    :goto_4e
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_57

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 830
    :cond_57
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":\u65e0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 831
    nop

    .line 824
    :goto_61
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 836
    :cond_64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static cookieKeys(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 841
    if-eqz p0, :cond_4b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_4b

    .line 842
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 843
    const-string v1, ";\\s*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_17
    if-ge v3, v1, :cond_46

    aget-object v4, p0, v3

    .line 844
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 845
    if-lez v5, :cond_27

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 846
    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_32

    const/16 v5, 0x2c

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 847
    :cond_32
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 848
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0xdc

    if-le v4, v5, :cond_43

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 843
    :cond_43
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 850
    :cond_46
    :goto_46
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 841
    :cond_4b
    :goto_4b
    const-string p0, "(\u7a7a)"

    return-object p0
.end method

.method private copyText(Ljava/lang/String;)V
    .registers 4

    .line 2227
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$26;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$26;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2235
    return-void
.end method

.method private createWebView()V
    .registers 5

    .line 1959
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-nez v0, :cond_6d

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    goto :goto_6d

    .line 1960
    :cond_9
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    .line 1961
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 1962
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 1963
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 1964
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 1965
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 1966
    const-string v2, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 1967
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 1968
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 1969
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Lcom/codearts/xhx/MainActivity$21;

    invoke-direct {v2, p0}, Lcom/codearts/xhx/MainActivity$21;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1995
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Lcom/codearts/xhx/MainActivity$Bridge;

    invoke-direct {v2, p0}, Lcom/codearts/xhx/MainActivity$Bridge;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-string v3, "XHX"

    invoke-virtual {v0, v2, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1996
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Lcom/codearts/xhx/MainActivity$22;

    invoke-direct {v2, p0}, Lcom/codearts/xhx/MainActivity$22;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 2043
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2044
    const v1, 0x800033

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2045
    iget v1, p0, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2046
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2047
    return-void

    .line 1959
    :cond_6d
    :goto_6d
    return-void
.end method

.method private dataJson()Ljava/lang/String;
    .registers 31

    .line 1016
    move-object/from16 v1, p0

    const-string v0, "invalid"

    const-string v2, "earned"

    const-string v3, "source"

    const-string v4, "accounts"

    :try_start_a
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1017
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v6

    .line 1018
    const-string v7, "today"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1019
    const-string v7, "auto"

    iget-boolean v8, v1, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1020
    const-string v7, "statusBar"

    iget v8, v1, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1021
    const-string v7, "busy"

    iget-boolean v8, v1, Lcom/codearts/xhx/MainActivity;->busy:Z

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1022
    const-string v7, "login"

    iget-boolean v8, v1, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1024
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1025
    nop

    .line 1026
    iget-object v8, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_43
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v13
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_47} :catch_3c2

    const-string v14, "_"

    const-string v15, "bal_"

    const/16 v16, 0x0

    const-string v9, "balance"

    move-object/from16 v17, v8

    const-string v8, "status"

    move/from16 v18, v13

    const-string v13, ""

    const/16 v21, 0x1

    if-eqz v18, :cond_1ca

    :try_start_5b
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move/from16 v22, v12

    move-object/from16 v12, v18

    check-cast v12, [Ljava/lang/String;

    .line 1027
    move/from16 v18, v11

    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1028
    move-object/from16 v23, v2

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1029
    move/from16 v24, v10

    const-string v10, "key"

    invoke-virtual {v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1030
    const-string v10, "alias"

    move-object/from16 v25, v4

    aget-object v4, v12, v16

    invoke-virtual {v2, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1031
    const-string v4, "uid"

    array-length v10, v12

    move-object/from16 v26, v5

    const/4 v5, 0x2

    if-le v10, v5, :cond_8d

    aget-object v5, v12, v5

    goto :goto_8e

    :cond_8d
    move-object v5, v13

    :goto_8e
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1032
    const-string v4, "nickname"

    array-length v5, v12

    const/4 v10, 0x3

    if-le v5, v10, :cond_9a

    aget-object v5, v12, v10

    goto :goto_9b

    :cond_9a
    move-object v5, v13

    :goto_9b
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1033
    const-string v4, "provider"

    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1034
    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1035
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "status_"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1036
    invoke-virtual {v2, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1037
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d5

    add-int/lit8 v10, v24, 0x1

    goto :goto_d7

    :cond_d5
    move/from16 v10, v24

    .line 1038
    :goto_d7
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v10

    const-string v10, "pause_"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move/from16 v10, v16

    invoke-interface {v5, v8, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 1039
    const-string v8, "paused"

    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1040
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, -0x1

    invoke-interface {v5, v8, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 1041
    invoke-virtual {v2, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1042
    if-lez v5, :cond_11e

    add-int v5, v18, v5

    move/from16 v18, v5

    .line 1043
    :cond_11e
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "done_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    invoke-interface {v5, v8, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_14f

    const-string v5, "claimed"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14d

    goto :goto_14f

    :cond_14d
    const/4 v5, 0x0

    goto :goto_151

    :cond_14f
    :goto_14f
    move/from16 v5, v21

    .line 1044
    :goto_151
    if-eqz v5, :cond_157

    add-int/lit8 v8, v22, 0x1

    move/from16 v22, v8

    .line 1045
    :cond_157
    const-string v8, "doneToday"

    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1048
    invoke-direct {v1, v11}, Lcom/codearts/xhx/MainActivity;->isLoginExpiredFresh(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_16b

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_169

    goto :goto_16b

    :cond_169
    const/4 v4, 0x0

    goto :goto_16d

    :cond_16b
    :goto_16b
    move/from16 v4, v21

    .line 1049
    :goto_16d
    const-string v5, "loginExpired"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1050
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "loginfailmsg_"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1051
    const-string v5, "loginReason"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1052
    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1054
    const-string v4, "dumate"

    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ae

    const-string v4, "desktopLogin"

    invoke-direct {v1, v11}, Lcom/codearts/xhx/MainActivity;->hasDesktopCookie(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1055
    :cond_1ae
    const-string v4, "manualBad"

    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->isManualAbnormal([Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1056
    invoke-virtual {v7, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1057
    move-object/from16 v8, v17

    move/from16 v11, v18

    move/from16 v10, v19

    move/from16 v12, v22

    move-object/from16 v2, v23

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    goto/16 :goto_43

    .line 1058
    :cond_1ca
    move-object/from16 v23, v2

    move-object/from16 v25, v4

    move-object/from16 v26, v5

    move/from16 v24, v10

    move/from16 v18, v11

    move/from16 v22, v12

    move-object/from16 v2, v25

    move-object/from16 v0, v26

    invoke-virtual {v0, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1060
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 1061
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "hist"

    invoke-interface {v4, v5, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1062
    nop

    .line 1063
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 1064
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10
    :try_end_1fb
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_1fb} :catch_3c2

    const-string v11, "already"

    if-nez v10, :cond_2bd

    .line 1065
    :try_start_1ff
    const-string v10, "\n"

    invoke-virtual {v4, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v10, v4

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    :goto_20a
    if-ge v12, v10, :cond_2ba

    move-object/from16 v25, v4

    aget-object v4, v25, v12

    .line 1066
    move/from16 v26, v10

    const-string v10, "\\|"

    move/from16 v27, v12

    const/4 v12, -0x1

    invoke-virtual {v4, v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 1067
    array-length v10, v4

    const/4 v12, 0x5

    if-ge v10, v12, :cond_225

    const/16 v19, 0x3

    const/16 v20, 0x2

    goto/16 :goto_2b2

    .line 1068
    :cond_225
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 1069
    const-string v12, "date"

    move-object/from16 v28, v4

    const/16 v16, 0x0

    aget-object v4, v28, v16

    invoke-virtual {v10, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1070
    const-string v4, "name"

    aget-object v12, v28, v21

    invoke-virtual {v10, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1071
    const/16 v20, 0x2

    aget-object v4, v28, v20

    invoke-virtual {v10, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1072
    const-string v4, "before"

    const/16 v19, 0x3

    aget-object v12, v28, v19

    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v10, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1073
    const-string v4, "after"

    const/16 v29, 0x4

    aget-object v12, v28, v29

    invoke-direct {v1, v12}, Lcom/codearts/xhx/MainActivity;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v10, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1074
    move-object/from16 v4, v28

    array-length v4, v4

    const/4 v12, 0x6

    if-ge v4, v12, :no_history_key

    const/4 v12, 0x5

    aget-object v4, v28, v12

    const-string v12, "key"

    invoke-virtual {v10, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :no_history_key
    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1075
    const/16 v16, 0x0

    aget-object v4, v28, v16

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2ae

    .line 1076
    const-string v4, "success"

    const/16 v20, 0x2

    aget-object v10, v28, v20

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_297

    .line 1077
    aget-object v4, v28, v21

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_292

    .line 1078
    add-int/lit8 v13, v13, 0x1

    .line 1079
    const/16 v19, 0x3

    aget-object v4, v28, v19

    invoke-direct {v1, v4}, Lcom/codearts/xhx/MainActivity;->parseInt(Ljava/lang/String;)I

    move-result v4

    aget-object v10, v28, v29

    invoke-direct {v1, v10}, Lcom/codearts/xhx/MainActivity;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 1080
    nop

    .line 1081
    const/16 v20, 0x2

    goto :goto_2b2

    .line 1077
    :cond_292
    const/16 v19, 0x3

    const/16 v20, 0x2

    goto :goto_2b2

    .line 1082
    :cond_297
    const/16 v19, 0x3

    const/16 v20, 0x2

    aget-object v4, v28, v20

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b2

    .line 1083
    aget-object v4, v28, v21

    invoke-interface {v7, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b2

    add-int/lit8 v17, v17, 0x1

    goto :goto_2b2

    .line 1075
    :cond_2ae
    const/16 v19, 0x3

    const/16 v20, 0x2

    .line 1065
    :cond_2b2
    :goto_2b2
    add-int/lit8 v12, v27, 0x1

    move-object/from16 v4, v25

    move/from16 v10, v26

    goto/16 :goto_20a

    :cond_2ba
    move/from16 v4, v17

    goto :goto_2bf

    .line 1064
    :cond_2bd
    const/4 v4, 0x0

    const/4 v13, 0x0

    .line 1088
    :goto_2bf
    const-string v5, "history"

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1090
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1091
    const-string v5, "ok"

    invoke-virtual {v3, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1092
    invoke-virtual {v3, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1093
    const-string v4, "fail"

    move/from16 v5, v24

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1094
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object/from16 v5, v23

    const/4 v10, 0x0

    invoke-interface {v4, v5, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1095
    nop

    .line 1096
    nop

    .line 1097
    iget-object v4, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    :goto_2f1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_373

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 1098
    invoke-direct {v1, v8}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1099
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "spentA_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    invoke-interface {v11, v12, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    add-int/2addr v7, v11

    .line 1100
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, -0x1

    invoke-interface {v11, v12, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 1101
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v4

    const-string v4, "dayBal_"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v13, -0x1

    invoke-interface {v12, v4, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 1102
    if-ltz v11, :cond_36f

    if-gez v4, :cond_363

    goto :goto_36f

    .line 1103
    :cond_363
    if-le v11, v4, :cond_368

    sub-int/2addr v11, v4

    add-int/2addr v10, v11

    goto :goto_36c

    .line 1104
    :cond_368
    if-le v4, v11, :cond_36c

    sub-int/2addr v4, v11

    add-int/2addr v5, v4

    .line 1105
    :cond_36c
    :goto_36c
    move-object/from16 v4, v17

    goto :goto_2f1

    .line 1097
    :cond_36f
    :goto_36f
    move-object/from16 v4, v17

    goto/16 :goto_2f1

    .line 1106
    :cond_373
    const-string v4, "todayEarn"

    invoke-virtual {v3, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1107
    nop

    .line 1108
    const-string v4, "spentAll"

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1109
    const-string v4, "spentToday"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1110
    move/from16 v4, v18

    invoke-virtual {v3, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1111
    iget-object v4, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1112
    const-string v2, "done"

    move/from16 v9, v22

    invoke-virtual {v3, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1113
    const-string v2, "summary"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1115
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 1116
    iget-object v3, v1, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3a8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3b8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_3a8

    .line 1117
    :cond_3b8
    const-string v3, "logs"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1118
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3c1
    .catch Ljava/lang/Exception; {:try_start_1ff .. :try_end_3c1} :catch_3c2

    return-object v0

    .line 1119
    :catch_3c2
    move-exception v0

    .line 1120
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"error\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private dedupeAccounts()V
    .registers 10

    .line 637
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 638
    nop

    .line 639
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_91

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 640
    invoke-direct {p0, v4}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :registered

    const/4 v3, 0x1

    goto/16 :goto_e

    :registered
    .line 641
    const/4 v6, 0x2

    aget-object v7, v4, v6

    if-nez v7, :cond_26

    const-string v6, ""

    goto :goto_28

    :cond_26
    aget-object v6, v4, v6

    .line 642
    :goto_28
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4d

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "|?"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x1

    aget-object v6, v4, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 643
    :cond_4d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "|"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 644
    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 645
    if-nez v6, :cond_70

    invoke-virtual {v0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 646
    :cond_70
    const/4 v3, 0x1

    aget-object v7, v4, v3

    if-nez v7, :cond_77

    move v7, v2

    goto :goto_7d

    :cond_77
    aget-object v7, v4, v3

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    :goto_7d
    aget-object v8, v6, v3

    if-nez v8, :cond_83

    move v6, v2

    goto :goto_89

    :cond_83
    aget-object v6, v6, v3

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    :goto_89
    if-lt v7, v6, :cond_8e

    invoke-virtual {v0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    :cond_8e
    nop

    .line 648
    goto/16 :goto_e

    .line 649
    :cond_91
    if-eqz v3, :cond_a9

    .line 650
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 651
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 652
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 653
    const-string v0, "\u5df2\u5408\u5e76\u91cd\u590d\u8d26\u53f7"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 655
    :cond_a9
    return-void
.end method

.method private deleteAccount(Ljava/lang/String;)V
    .registers 4

    .line 1927
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1928
    if-nez v0, :cond_7

    return-void

    .line 1931
    :cond_7
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->purgeAccountCache(Ljava/lang/String;)V

    .line 1932
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1933
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 1934
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5220\u9664\u8d26\u53f7\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 1935
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 1936
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 1937
    return-void
.end method

.method private desktopCookieFilePaths()[Ljava/lang/String;
    .registers 6

    .line 452
    const-string v0, "xhx_desktop_cookie.json"

    const-string v1, "xhx_desktop_cookie.txt"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 454
    :try_start_9
    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 455
    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 456
    if-eqz v3, :cond_2b

    .line 457
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 458
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_29} :catch_2a

    goto :goto_2b

    .line 460
    :catch_2a
    move-exception v3

    :cond_2b
    :goto_2b
    nop

    .line 461
    const-string v3, "/sdcard/Download/xhx_desktop_cookie.txt"

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 462
    const-string v3, "/sdcard/Download/xhx_desktop_cookie.json"

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 464
    const/4 v3, 0x0

    :try_start_37
    invoke-virtual {p0, v3}, Lcom/codearts/xhx/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 465
    if-eqz v3, :cond_57

    .line 466
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 467
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_55} :catch_56

    goto :goto_57

    .line 469
    :catch_56
    move-exception v3

    :cond_57
    :goto_57
    nop

    .line 470
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 471
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 472
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private desktopCookieOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 441
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "desktopCookie_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 442
    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_2b

    .line 443
    :cond_26
    invoke-static {p1}, Lcom/codearts/xhx/CredVault;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 442
    :cond_2b
    :goto_2b
    return-object v1
.end method

.method private dispatchCurrent(I)V
    .registers 12

    .line 3361
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->validRun(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 3362
    :cond_7
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v1, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    # 执行前最后检查：其他入口/探活已完成时，不再发领取请求。
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "done_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :dispatch_claim

    # 参数放进连续的 v0..v5 再 range 调用，避免 p 寄存器越界触发 VerifyError
    move-object v0, p0

    move v1, p1

    const-string v2, "already"

    iget v3, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    const/4 v4, -0x1

    const-string v5, "\u4eca\u65e5\u5df2\u7b7e\u5230\uff0c\u65e0\u9700\u91cd\u590d\u9886\u53d6"

    invoke-direct/range {v0 .. v5}, Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V

    return-void

    :dispatch_claim
    new-instance v1, Lcom/codearts/xhx/MainActivity$50;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$50;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p0, v0, p1, v1}, Lcom/codearts/xhx/SignProviders;->execute(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    .line 3377
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 354
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private dumateConsoleCookie()Ljava/lang/String;
    .registers 2

    .line 812
    const-string v0, "https://console.bce.baidu.com"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->cookieFor([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private dumateWebCookie()Ljava/lang/String;
    .registers 3

    .line 817
    const-string v0, "https://dumate.baidu.com"

    const-string v1, "https://www.dumate.cn"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->cookieFor([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private endLogin()V
    .registers 4

    .line 2936
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    .line 2937
    :try_start_3
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const-string v2, "Mozilla/5.0 (Linux; Android 16; MEIZU 21 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    move-exception v1

    .line 2938
    :cond_14
    :goto_14
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_21

    :try_start_18
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1f} :catch_20

    goto :goto_21

    :catch_20
    move-exception v1

    .line 2939
    :cond_21
    :goto_21
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->showLoginLayer(Z)V

    .line 2940
    const-string v0, "window.XHXUI&&XHXUI.onLogin&&XHXUI.onLogin(false)"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 2941
    return-void
.end method

.method private ensureDayStart()V
    .registers 11

    .line 562
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v0

    .line 563
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 564
    nop

    .line 565
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 566
    invoke-direct {p0, v4}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 567
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "bal_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, -0x1

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 568
    if-gez v5, :cond_43

    goto :goto_14

    .line 569
    :cond_43
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dayBal_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 570
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6b

    goto :goto_14

    .line 571
    :cond_6b
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "prevbal_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 572
    if-ltz v3, :cond_89

    move v5, v3

    :cond_89
    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 573
    nop

    .line 574
    const/4 v3, 0x1

    goto :goto_14

    .line 575
    :cond_8f
    if-eqz v3, :cond_94

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 576
    :cond_94
    return-void
.end method

.method private ensureStatsLoaded(Z)V
    .registers 4

    .line 1553
    const-string p1, ""

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    if-eqz v0, :cond_7

    return-void

    .line 1555
    :cond_7
    :try_start_7
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "stats_accounts"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1556
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 1557
    invoke-static {v0}, Lcom/codearts/xhx/StatsRepository;->readCache(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1558
    if-eqz v0, :cond_3a

    .line 1559
    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 1560
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "restore accountsCache "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1561
    return-void

    .line 1564
    :cond_3a
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "stats_cache"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1565
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6e

    .line 1566
    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->fromJson(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 1567
    if-eqz p1, :cond_6e

    .line 1568
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 1569
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "restore legacy stats_cache "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_6c} :catch_6d

    goto :goto_6e

    .line 1572
    :catch_6d
    move-exception p1

    :cond_6e
    :goto_6e
    nop

    .line 1573
    return-void
.end method

.method private exportLogs()Ljava/lang/String;
    .registers 12

    .line 3819
    const-string v0, "}"

    const-string v1, ""

    const-string v2, "\n"

    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 3820
    const-string v4, "\u5c0f\u6d63\u718a\u52a9\u624b \u00b7 \u65e5\u5fd7\u5bfc\u51fa"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3821
    const-string v4, "\u65f6\u95f4\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyy-MM-dd HH:mm:ss"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_33} :catch_1a9

    .line 3822
    nop

    .line 3823
    const/4 v4, 0x0

    :try_start_35
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_43} :catch_44

    goto :goto_46

    :catch_44
    move-exception v5

    move-object v5, v1

    .line 3824
    :goto_46
    :try_start_46
    const-string v6, "\u7248\u672c\uff1a"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3825
    const-string v5, "\u673a\u578b\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " / Android "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3826
    const-string v5, "\u8d26\u53f7\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u4e2a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3827
    iget-object v5, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 3828
    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3829
    const-string v8, "  - "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v9, v6, v4

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " | "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    array-length v9, v6

    const/4 v10, 0x2

    if-le v9, v10, :cond_b6

    aget-object v6, v6, v10

    goto :goto_b7

    :cond_b6
    move-object v6, v1

    :goto_b7
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " | status="

    .line 3830
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "status_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " | bal="

    .line 3831
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "bal_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, -0x1

    invoke-interface {v8, v7, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3832
    goto :goto_8d

    .line 3833
    :cond_10a
    const-string v1, "--- \u65e5\u5fd7 ---"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3834
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->logBuf:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_119
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_119

    .line 3835
    :cond_12d
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/codearts/xhx/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 3836
    if-nez v1, :cond_138

    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    .line 3837
    :cond_138
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "qianyu-logs-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".txt"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 3838
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 3839
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 3840
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 3841
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e5\u5fd7\u5df2\u5bfc\u51fa\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3842
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":true,\"path\":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1a8
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_1a8} :catch_1a9

    return-object v0

    .line 3843
    :catch_1a9
    move-exception v1

    .line 3844
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"error\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private feedStats([Ljava/lang/String;I)V
    .registers 12

    .line 3571
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3572
    const/4 v1, 0x0

    aget-object v2, p1, v1

    const/4 v1, 0x1

    aget-object v3, p1, v1

    const/4 v1, 0x2

    aget-object v4, p1, v1

    const/4 v1, 0x3

    aget-object v5, p1, v1

    .line 3573
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->isManualAbnormal([Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object p1

    .line 3574
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$58;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/codearts/xhx/MainActivity$58;-><init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;ILjava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3592
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 3593
    return-void
.end method

.method private fetchBalance(Ljava/lang/String;)I
    .registers 3

    .line 3646
    const-string v0, "xhx"

    invoke-static {v0, p1}, Lcom/codearts/xhx/StatsRepository;->balanceOf(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private fetchBillsWithRetry(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 3803
    const-string v0, "https://xiaohuanxiong.com/api/web/points/v2/bills?paging.limit=100&type=all"

    const-string v1, "https://xiaohuanxiong.com/api/web/points/v1/bills?paging.limit=100&type=all"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 3807
    const/4 v1, 0x0

    move v2, v1

    :goto_a
    const/4 v3, 0x2

    if-ge v2, v3, :cond_2e

    aget-object v4, v0, v2

    .line 3808
    move v5, v1

    :goto_10
    if-ge v5, v3, :cond_2b

    .line 3809
    invoke-direct {p0, v4, p1}, Lcom/codearts/xhx/MainActivity;->httpGetBills(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3810
    if-eqz v6, :cond_21

    const-string v7, "\"items\""

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_21

    return-object v6

    .line 3811
    :cond_21
    const-wide/16 v6, 0x384

    :try_start_23
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_26
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception v6

    .line 3808
    :goto_28
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 3807
    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 3814
    :cond_2e
    const-string p1, ""

    return-object p1
.end method

.method private fillBefore([Ljava/lang/String;I)V
    .registers 10

    .line 3334
    if-ltz p2, :cond_5

    iput p2, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    return-void

    .line 3335
    :cond_5
    iput p2, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    .line 3336
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3337
    const/4 v0, 0x1

    aget-object v3, p1, v0

    .line 3338
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3339
    iget p1, p0, Lcom/codearts/xhx/MainActivity;->beforeSeq:I

    add-int/lit8 v6, p1, 0x1

    iput v6, p0, Lcom/codearts/xhx/MainActivity;->beforeSeq:I

    .line 3340
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->prevBefore:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1, v5}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3341
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$49;

    move-object v1, p0

    move v4, p2

    invoke-direct/range {v0 .. v6}, Lcom/codearts/xhx/MainActivity$49;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3350
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 3351
    return-void
.end method

.method private finishOAuth(Lorg/json/JSONObject;)V
    .registers 10

    .line 2175
    const-string v0, "token"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2176
    const-string v0, "uid"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2177
    const-string v0, "nickname"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2178
    iget-object v6, p0, Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;

    .line 2179
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    .line 2180
    const-string p1, "OAuth\uff1a\u767b\u5f55\u6210\u529f\uff0c\u51ed\u636e\u5df2\u56de\u586b"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V

    .line 2181
    new-instance p1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$25;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/codearts/xhx/MainActivity$25;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2210
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 2211
    return-void
.end method

.method private fromSnapshot(ZLjava/util/List;Ljava/lang/String;)Ljava/util/HashMap;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 1596
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1598
    if-nez p1, :cond_ca

    if-nez p2, :cond_b

    goto/16 :goto_ca

    .line 1599
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1600
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1602
    iget-object v3, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    const-string v4, ")"

    const-string v5, "skip "

    if-eqz v3, :cond_54

    iget-object v3, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_54

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p2, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " err("

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    goto :goto_13

    .line 1603
    :cond_54
    iget-wide v6, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    .line 1604
    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-gtz v3, :cond_81

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p2, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " noAt("

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    goto :goto_13

    .line 1605
    :cond_81
    sub-long v6, v1, v6

    .line 1606
    cmp-long v3, v6, v8

    if-ltz v3, :cond_99

    const-wide/32 v8, 0x927c0

    cmp-long v3, v6, v8

    if-lez v3, :cond_8f

    goto :goto_99

    .line 1607
    :cond_8f
    invoke-static {p2, v1, v2}, Lcom/codearts/xhx/StatsRepository;->rebase(Lcom/codearts/xhx/StatsRepository$AccountStats;J)Z

    .line 1608
    iget-object v3, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v0, v3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1609
    goto/16 :goto_13

    .line 1606
    :cond_99
    :goto_99
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p2, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " age="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "("

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    goto/16 :goto_13

    .line 1610
    :cond_c9
    return-object v0

    .line 1598
    :cond_ca
    :goto_ca
    return-object v0
.end method

.method private getInfo(Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    .line 3712
    const-string v0, "https://xiaohuanxiong.com/api/web/auth/v1/user_info"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->httpGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3713
    nop

    .line 3714
    const-string v0, "\"id\"\\s*:\\s*\"?(\\d{3,})\"?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 3715
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, ""

    if-eqz v1, :cond_1f

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    :cond_1f
    move-object v0, v3

    .line 3716
    :goto_20
    const-string v1, "\"name\"\\s*:\\s*\"([^\"]{0,40})\""

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 3717
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 3718
    :cond_34
    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private haptic(I)V
    .registers 6

    .line 3850
    :try_start_0
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Lcom/codearts/xhx/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 3851
    if-nez v0, :cond_b

    return-void

    .line 3852
    :cond_b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x4

    if-lt v1, v2, :cond_21

    .line 3853
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long v1, p1

    const/16 p1, 0x3c

    invoke-static {v1, v2, p1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_2b

    .line 3855
    :cond_21
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_29} :catch_2a

    goto :goto_2b

    .line 3857
    :catch_2a
    move-exception p1

    :goto_2b
    nop

    .line 3858
    return-void
.end method

.method private hasDesktopCookie(Ljava/lang/String;)Z
    .registers 5

    .line 435
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "desktopCookie_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 436
    if-eqz p1, :cond_27

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_27

    const/4 p1, 0x1

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    return p1
.end method

.method private static hostsOf(Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 752
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 753
    const-string p0, "https://api.trae.cn"

    const-string v0, "https://trae.cn"

    const-string v1, "https://www.trae.cn"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 755
    :cond_13
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 756
    const-string v5, "https://id.huaweicloud.com"

    const-string v6, "https://www.huaweicloud.com"

    const-string v1, "https://devcloud.cn-north-4.huaweicloud.com"

    const-string v2, "https://codearts.huaweicloud.com"

    const-string v3, "https://auth.huaweicloud.com"

    const-string v4, "https://login.huaweicloud.com"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 760
    :cond_2c
    const-string v0, "dumate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 764
    const-string v6, "https://dumate.baidu.com"

    const-string v7, "https://www.dumate.cn"

    const-string v1, "https://console.bce.baidu.com"

    const-string v2, "https://login.bce.baidu.com"

    const-string v3, "https://passport.baidu.com"

    const-string v4, "https://bce.baidu.com"

    const-string v5, "https://cas.baidu.com"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 769
    :cond_47
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 770
    const-string p0, "https://loomy.xunfei.cn"

    const-string v0, "https://loomyad.xunfei.cn"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 772
    :cond_58
    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 773
    const-string p0, "https://sso.xfyun.cn"

    const-string v0, "https://xingchen.xfyun.cn"

    const-string v1, "https://agent.xfyun.cn"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 775
    :cond_6b
    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 776
    const-string p0, "https://chatglm.cn"

    const-string v0, "https://bigmodel.cn"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 778
    :cond_7c
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8f

    .line 780
    const-string p0, "https://agent.teleai.com.cn"

    const-string v0, "https://teleai.com.cn"

    const-string v1, "https://ta.teleai.com.cn"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 782
    :cond_8f
    const-string p0, "https://xiaohuanxiong.com"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private httpGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 3722
    const-string v0, ""

    .line 3723
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 3725
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11} :catch_b0
    .catchall {:try_start_6 .. :try_end_11} :catchall_a9

    .line 3726
    const/16 v1, 0x3a98

    :try_start_13
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 3727
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 3728
    if-eqz p2, :cond_62

    .line 3729
    const-string v1, "Authorization"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3730
    const-string p2, "X-Client-Platform"

    const-string v1, "web"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3731
    const-string p2, "X-Raccoon-Language"

    const-string v1, "zh"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3732
    const-string p2, "Accept"

    const-string v1, "application/json, text/plain, */*"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_48} :catch_a6
    .catchall {:try_start_13 .. :try_end_48} :catchall_a3

    .line 3734
    :try_start_48
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p2

    const-string v1, "https://xiaohuanxiong.com"

    invoke-virtual {p2, v1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 3735
    if-eqz p2, :cond_61

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_61

    const-string v1, "Cookie"

    invoke-virtual {p1, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_5f} :catch_60
    .catchall {:try_start_48 .. :try_end_5f} :catchall_a3

    goto :goto_61

    .line 3736
    :catch_60
    move-exception p2

    :cond_61
    :goto_61
    nop

    .line 3738
    :cond_62
    :try_start_62
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 3739
    const/16 v1, 0x190

    if-lt p2, v1, :cond_6f

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_73

    :cond_6f
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_73} :catch_a6
    .catchall {:try_start_62 .. :try_end_73} :catchall_a3

    .line 3740
    :goto_73
    if-nez p2, :cond_7b

    .line 3750
    if-eqz p1, :cond_7a

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3740
    :cond_7a
    return-object v0

    .line 3741
    :cond_7b
    :try_start_7b
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 3742
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 3744
    :goto_84
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_8f

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_84

    .line 3745
    :cond_8f
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 3746
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {p2, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_9d} :catch_a6
    .catchall {:try_start_7b .. :try_end_9d} :catchall_a3

    .line 3750
    if-eqz p1, :cond_a2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3746
    :cond_a2
    return-object p2

    .line 3750
    :catchall_a3
    move-exception p2

    move-object v1, p1

    goto :goto_aa

    .line 3747
    :catch_a6
    move-exception p2

    move-object v1, p1

    goto :goto_b1

    .line 3750
    :catchall_a9
    move-exception p2

    :goto_aa
    if-eqz v1, :cond_af

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3751
    :cond_af
    throw p2

    .line 3747
    :catch_b0
    move-exception p1

    .line 3748
    :goto_b1
    nop

    .line 3750
    if-eqz v1, :cond_b7

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3748
    :cond_b7
    return-object v0
.end method

.method private httpGetBills(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 3755
    const-string v0, ""

    .line 3756
    invoke-static {}, Lcom/codearts/xhx/StatsTrace;->hit()V

    .line 3758
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11} :catch_ae
    .catchall {:try_start_6 .. :try_end_11} :catchall_a7

    .line 3759
    const/16 v1, 0x3a98

    :try_start_13
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 3760
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 3761
    const-string v1, "Authorization"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3762
    const-string p2, "X-Client-Platform"

    const-string v1, "web"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3763
    const-string p2, "X-Raccoon-Language"

    const-string v1, "zh"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3764
    const-string p2, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_46} :catch_a4
    .catchall {:try_start_13 .. :try_end_46} :catchall_a1

    .line 3766
    :try_start_46
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p2

    const-string v1, "https://xiaohuanxiong.com"

    invoke-virtual {p2, v1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 3767
    if-eqz p2, :cond_5f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5f

    const-string v1, "Cookie"

    invoke-virtual {p1, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_5d} :catch_5e
    .catchall {:try_start_46 .. :try_end_5d} :catchall_a1

    goto :goto_5f

    .line 3768
    :catch_5e
    move-exception p2

    :cond_5f
    :goto_5f
    nop

    .line 3769
    :try_start_60
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 3770
    const/16 v1, 0x190

    if-lt p2, v1, :cond_6d

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_71

    :cond_6d
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_71} :catch_a4
    .catchall {:try_start_60 .. :try_end_71} :catchall_a1

    .line 3771
    :goto_71
    if-nez p2, :cond_79

    .line 3781
    if-eqz p1, :cond_78

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3771
    :cond_78
    return-object v0

    .line 3772
    :cond_79
    :try_start_79
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 3773
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 3775
    :goto_82
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_8d

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_82

    .line 3776
    :cond_8d
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 3777
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {p2, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_9b} :catch_a4
    .catchall {:try_start_79 .. :try_end_9b} :catchall_a1

    .line 3781
    if-eqz p1, :cond_a0

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3777
    :cond_a0
    return-object p2

    .line 3781
    :catchall_a1
    move-exception p2

    move-object v1, p1

    goto :goto_a8

    .line 3778
    :catch_a4
    move-exception p2

    move-object v1, p1

    goto :goto_af

    .line 3781
    :catchall_a7
    move-exception p2

    :goto_a8
    if-eqz v1, :cond_ad

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3782
    :cond_ad
    throw p2

    .line 3778
    :catch_ae
    move-exception p1

    .line 3779
    :goto_af
    nop

    .line 3781
    if-eqz v1, :cond_b5

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3779
    :cond_b5
    return-object v0
.end method

.method public importBackup(Ljava/lang/String;)V
    .registers 19

    .line 3959
    move-object/from16 v1, p0

    const-string v0, "auto"

    const-string v8, ""

    :try_start_6
    new-instance v9, Lorg/json/JSONObject;

    move-object/from16 v2, p1

    invoke-direct {v9, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 3960
    const-string v2, "accounts"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 3961
    if-nez v10, :cond_1b

    const-string v0, "\u6587\u4ef6\u683c\u5f0f\u4e0d\u5bf9\uff1a\u7f3a\u5c11 accounts"

    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 3962
    :cond_1b
    nop

    .line 3963
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_20
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v12, v2, :cond_b0

    .line 3964
    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 3965
    if-nez v2, :cond_30

    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_ac

    .line 3966
    :cond_30
    const-string v3, "token"

    invoke-virtual {v2, v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3967
    const-string v4, "provider"

    const-string v5, "xhx"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3968
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_aa

    invoke-static {v6}, Lcom/codearts/xhx/MainActivity;->isKnownProvider(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4b

    goto :goto_aa

    .line 3969
    :cond_4b
    nop

    .line 3970
    iget-object v4, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_52
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_76

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 3971
    const/16 p1, 0x1

    aget-object v7, v5, p1

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_75

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_75

    move/from16 v16, p1

    goto :goto_78

    .line 3972
    :cond_75
    goto :goto_52

    .line 3970
    :cond_76
    const/16 v16, 0x0

    .line 3973
    :goto_78
    const-string v4, "alias"

    const-string v5, "\u8d26\u53f7"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "uid"

    invoke-virtual {v2, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "name"

    .line 3974
    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "source"
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_8e} :catch_13a

    :try_start_8e
    const-string v1, "\u5b98\u7f51\u767b\u5f55"

    .line 3975
    invoke-virtual {v2, v11, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_94} :catch_a5

    .line 3973
    move-object v2, v4

    move-object v4, v5

    move-object v5, v7

    move-object v7, v1

    move-object/from16 v1, p0

    :try_start_9a
    invoke-direct/range {v1 .. v7}, Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3976
    if-eqz v16, :cond_a2

    add-int/lit8 v15, v15, 0x1

    goto :goto_ac

    :cond_a2
    add-int/lit8 v14, v14, 0x1

    goto :goto_ac

    .line 3989
    :catch_a5
    move-exception v0

    move-object/from16 v1, p0

    goto/16 :goto_13b

    .line 3968
    :cond_aa
    :goto_aa
    add-int/lit8 v13, v13, 0x1

    .line 3963
    :goto_ac
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_20

    .line 3978
    :cond_b0
    const-string v2, "settings"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 3979
    if-eqz v2, :cond_d9

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d9

    .line 3980
    iget-boolean v3, v1, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v1, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    .line 3981
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "autoon"

    iget-boolean v3, v1, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3983
    :cond_d9
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 3984
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 3985
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 3986
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->probeAll()V

    .line 3987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u5165\u5907\u4efd\uff1a\u65b0\u589e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u3001\u66f4\u65b0 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u3001\u8df3\u8fc7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3988
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u5165\u5b8c\u6210\uff1a\u65b0\u589e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff0c\u66f4\u65b0 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff0c\u8df3\u8fc7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    :try_end_139
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_139} :catch_13a

    .line 3991
    goto :goto_140

    .line 3989
    :catch_13a
    move-exception v0

    .line 3990
    :goto_13b
    const-string v0, "\u5bfc\u5165\u5931\u8d25\uff1a\u6587\u4ef6\u4e0d\u662f\u6709\u6548 JSON"

    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 3992
    :goto_140
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->pushState()V

    return-void
.end method

.method private static isCookieLoginProvider(Ljava/lang/String;)Z
    .registers 2

    .line 2601
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 2602
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 2603
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    goto :goto_2c

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    .line 2601
    :goto_2c
    return p0
.end method

.method private static isKnownProvider(Ljava/lang/String;)Z
    .registers 2

    .line 3995
    invoke-static {p0}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v0

    return v0

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop
.end method

.method private static isLoggedInLanding(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 2855
    const/4 v0, 0x0

    if-eqz p1, :cond_cb

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_cb

    .line 2856
    :cond_b
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 2857
    const-string v1, "login"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ca

    const-string v1, "passport"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ca

    const-string v1, "/cas"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ca

    const-string v1, "signin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ca

    .line 2858
    const-string v1, "sso"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ca

    const-string v1, "oauth"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_43

    goto/16 :goto_ca

    .line 2859
    :cond_43
    const-string v1, "dumate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_66

    .line 2860
    const-string p0, "dumate.baidu.com"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_64

    const-string p0, "dumate.cn"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_64

    .line 2861
    const-string p0, "console.bce.baidu.com"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_65

    :cond_64
    move v0, v2

    .line 2860
    :cond_65
    return v0

    .line 2863
    :cond_66
    const-string v1, "trae-cn"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_75

    const-string p0, "trae.cn"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    .line 2864
    :cond_75
    const-string v1, "huawei"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_84

    const-string p0, "huaweicloud.com"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    .line 2865
    :cond_84
    const-string v1, "loomy"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "xfyun.cn"

    if-eqz v1, :cond_93

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    .line 2866
    :cond_93
    const-string v1, "astudio"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a0

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    .line 2867
    :cond_a0
    const-string v1, "zhipu"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ba

    const-string p0, "chatglm.cn"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_b8

    const-string p0, "bigmodel.cn"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_b9

    :cond_b8
    move v0, v2

    :cond_b9
    return v0

    .line 2868
    :cond_ba
    const-string v1, "teleagent"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c9

    const-string p0, "teleai.com.cn"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    .line 2869
    :cond_c9
    return v0

    .line 2858
    :cond_ca
    :goto_ca
    return v0

    .line 2855
    :cond_cb
    :goto_cb
    return v0
.end method

.method private isLoginExpiredFresh(Ljava/lang/String;)Z
    .registers 7

    .line 950
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginfail_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1f

    return v2

    .line 951
    :cond_1f
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loginfailset_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v3, 0x0

    invoke-interface {v0, p1, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 952
    cmp-long p1, v0, v3

    if-gtz p1, :cond_41

    return v2

    .line 953
    :cond_41
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    const-wide/32 v0, 0x927c0

    cmp-long p1, v3, v0

    if-gtz p1, :cond_4e

    const/4 v2, 0x1

    :cond_4e
    return v2
.end method

.method private isManualAbnormal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 926
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manual_bad_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private isManualAbnormal([Ljava/lang/String;)Z
    .registers 6

    .line 921
    const/4 v0, 0x2

    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x3

    aget-object v0, p1, v0

    goto :goto_f

    :cond_d
    aget-object v0, p1, v0

    .line 922
    :goto_f
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "manual_bad_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private js(Ljava/lang/String;)V
    .registers 4

    .line 551
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    if-nez v0, :cond_9

    goto :goto_12

    .line 552
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception p1

    .line 553
    :goto_11
    return-void

    .line 551
    :cond_12
    :goto_12
    return-void
.end method

.method private keyOf([Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 738
    const/4 v0, 0x0

    aget-object v0, p1, v0

    .line 739
    array-length v1, p1

    const/4 v2, 0x2

    if-le v1, v2, :cond_16

    aget-object v1, p1, v2

    if-eqz v1, :cond_16

    aget-object v1, p1, v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    aget-object v0, p1, v2

    goto :goto_28

    .line 740
    :cond_16
    array-length v1, p1

    const/4 v2, 0x3

    if-le v1, v2, :cond_28

    aget-object v1, p1, v2

    if-eqz v1, :cond_28

    aget-object v1, p1, v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_28

    aget-object v0, p1, v2

    .line 741
    :cond_28
    :goto_28
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 742
    const-string v1, "xhx"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    goto :goto_4c

    :cond_35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4c
    return-object v0
.end method

.method private static keySummary(Ljava/lang/String;I)Ljava/lang/String;
    .registers 10

    .line 402
    const-string v0, "\u65e0 cookie"

    if-eqz p0, :cond_5d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_5d

    .line 403
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 404
    nop

    .line 405
    const-string v2, ";\\s*"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1b
    if-ge v4, v2, :cond_51

    aget-object v6, p0, v4

    .line 406
    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 407
    if-lez v7, :cond_2b

    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_2b
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 408
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_36

    goto :goto_4e

    .line 409
    :cond_36
    if-lt v5, p1, :cond_3e

    const-string p0, "\u2026"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_51

    .line 410
    :cond_3e
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_49

    const/16 v7, 0x2c

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 411
    :cond_49
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    add-int/lit8 v5, v5, 0x1

    .line 405
    :goto_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 414
    :cond_51
    :goto_51
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_58

    goto :goto_5c

    :cond_58
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5c
    return-object v0

    .line 402
    :cond_5d
    :goto_5d
    return-object v0
.end method

.method private loadAccounts()V
    .registers 25

    .line 594
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 595
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "accts"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 596
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    .line 597
    :cond_1a
    nop

    .line 599
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v4, "["

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v4, "\u5b98\u7f51\u767b\u5f55"

    const-string v5, "xhx"

    const/16 v6, 0x14

    const/4 v7, 0x2

    const/4 v9, 0x5

    const/4 v10, 0x4

    if-eqz v0, :cond_ce

    .line 601
    :try_start_30
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_35} :catch_c6

    .line 602
    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_37
    :try_start_37
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_b3

    .line 603
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v14

    .line 604
    if-eqz v14, :cond_ac

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v15
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_47} :catch_c0

    if-ge v15, v7, :cond_4e

    const/16 v16, 0x0

    const/16 v17, 0x1

    goto :goto_b0

    .line 605
    :cond_4e
    const/4 v15, 0x6

    const/16 v16, 0x0

    :try_start_51
    new-array v8, v15, [Ljava/lang/String;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_53} :catch_aa

    .line 606
    move/from16 v11, v16

    const/16 v17, 0x1

    :goto_57
    if-ge v11, v15, :cond_6b

    :try_start_59
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v11, v15, :cond_64

    invoke-virtual {v14, v11, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_65

    :cond_64
    move-object v15, v3

    :goto_65
    aput-object v15, v8, v11

    add-int/lit8 v11, v11, 0x1

    const/4 v15, 0x6

    goto :goto_57

    .line 607
    :cond_6b
    aget-object v11, v8, v17

    .line 608
    invoke-static {v11}, Lcom/codearts/xhx/CredVault;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v8, v17

    .line 609
    invoke-static {v11}, Lcom/codearts/xhx/CredVault;->isEncrypted(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_7b

    move/from16 v13, v17

    .line 610
    :cond_7b
    aget-object v11, v8, v17

    if-eqz v11, :cond_b0

    aget-object v11, v8, v17

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-gt v11, v6, :cond_88

    goto :goto_b0

    .line 611
    :cond_88
    aget-object v11, v8, v10

    if-eqz v11, :cond_94

    aget-object v11, v8, v10

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_96

    :cond_94
    aput-object v5, v8, v10

    .line 612
    :cond_96
    aget-object v11, v8, v9

    if-eqz v11, :cond_a2

    aget-object v11, v8, v9

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_a4

    :cond_a2
    aput-object v4, v8, v9

    .line 613
    :cond_a4
    iget-object v11, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b0

    .line 617
    :catch_aa
    move-exception v0

    goto :goto_c3

    .line 604
    :cond_ac
    const/16 v16, 0x0

    const/16 v17, 0x1

    .line 602
    :cond_b0
    :goto_b0
    add-int/lit8 v12, v12, 0x1

    goto :goto_37

    .line 615
    :cond_b3
    const/16 v16, 0x0

    const/16 v17, 0x1

    if-eqz v13, :cond_bf

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V
    :try_end_bc
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_bc} :catch_bd

    goto :goto_bf

    .line 617
    :catch_bd
    move-exception v0

    goto :goto_d4

    .line 616
    :cond_bf
    :goto_bf
    return-void

    .line 617
    :catch_c0
    move-exception v0

    const/16 v16, 0x0

    :goto_c3
    const/16 v17, 0x1

    goto :goto_d4

    :catch_c6
    move-exception v0

    const/16 v16, 0x0

    const/16 v17, 0x1

    move/from16 v13, v16

    goto :goto_d4

    .line 599
    :cond_ce
    const/16 v16, 0x0

    const/16 v17, 0x1

    move/from16 v13, v16

    .line 620
    :goto_d4
    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    move/from16 v8, v16

    :goto_dd
    if-ge v8, v2, :cond_14c

    aget-object v11, v0, v8

    .line 621
    const-string v12, "\\|"

    const/4 v14, -0x1

    invoke-virtual {v11, v12, v14}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v11

    .line 622
    array-length v12, v11

    if-lt v12, v7, :cond_149

    aget-object v12, v11, v17

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-gt v12, v6, :cond_f4

    goto :goto_149

    .line 623
    :cond_f4
    nop

    .line 624
    aget-object v18, v11, v16

    aget-object v12, v11, v17

    invoke-static {v12}, Lcom/codearts/xhx/CredVault;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 625
    aget-object v12, v11, v17

    invoke-static {v12}, Lcom/codearts/xhx/CredVault;->isEncrypted(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_107

    move/from16 v13, v17

    .line 626
    :cond_107
    array-length v12, v11

    if-le v12, v7, :cond_10f

    aget-object v12, v11, v7

    move-object/from16 v20, v12

    goto :goto_111

    :cond_10f
    move-object/from16 v20, v3

    .line 627
    :goto_111
    array-length v12, v11

    const/4 v14, 0x3

    if-le v12, v14, :cond_11a

    aget-object v12, v11, v14

    move-object/from16 v21, v12

    goto :goto_11c

    :cond_11a
    move-object/from16 v21, v3

    .line 628
    :goto_11c
    array-length v12, v11

    if-le v12, v10, :cond_12c

    aget-object v12, v11, v10

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_12c

    aget-object v12, v11, v10

    move-object/from16 v22, v12

    goto :goto_12e

    :cond_12c
    move-object/from16 v22, v5

    .line 629
    :goto_12e
    array-length v12, v11

    if-le v12, v9, :cond_13e

    aget-object v12, v11, v9

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_13e

    aget-object v11, v11, v9

    move-object/from16 v23, v11

    goto :goto_140

    :cond_13e
    move-object/from16 v23, v4

    :goto_140
    filled-new-array/range {v18 .. v23}, [Ljava/lang/String;

    move-result-object v11

    .line 630
    iget-object v12, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 620
    :cond_149
    :goto_149
    add-int/lit8 v8, v8, 0x1

    goto :goto_dd

    .line 632
    :cond_14c
    if-eqz v13, :cond_151

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 633
    :cond_151
    return-void
.end method

.method private loadCurrent(ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 7

    .line 3390
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->validRun(I)Z

    move-result p2

    if-nez p2, :cond_7

    return-void

    .line 3391
    :cond_7
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-nez p2, :cond_e

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->createWebView()V

    .line 3392
    :cond_e
    const/4 p2, -0x1

    iput p2, p0, Lcom/codearts/xhx/MainActivity;->startedRun:I

    .line 3393
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity;->curTok:Ljava/lang/String;

    .line 3396
    nop

    .line 3397
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$52;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$52;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    const-wide/16 v2, 0x4650

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3409
    :try_start_20
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_25} :catch_26

    goto :goto_27

    :catch_26
    move-exception v0

    .line 3410
    :goto_27
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/codearts/xhx/MainActivity$53;

    invoke-direct {v1, p0, p1, p2}, Lcom/codearts/xhx/MainActivity$53;-><init>(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 3452
    :try_start_31
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p2

    .line 3453
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 3454
    new-instance v0, Lcom/codearts/xhx/MainActivity$54;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$54;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    invoke-virtual {p2, v0}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_41} :catch_42

    .line 3469
    goto :goto_48

    .line 3467
    :catch_42
    move-exception p2

    .line 3468
    const-string p2, "\u4f1a\u8bdd\u9694\u79bb\u5931\u8d25"

    invoke-direct {p0, p1, p2}, Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V

    .line 3470
    :goto_48
    return-void
.end method

.method private loadStats(Z)V
    .registers 3

    .line 1450
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/codearts/xhx/MainActivity;->loadStats(ZZ)V

    .line 1451
    return-void
.end method

.method private loadStats(ZZ)V
    .registers 20

    .line 1458
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-eqz v0, :cond_7

    return-void

    .line 1459
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 1460
    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->ensureStatsLoaded(Z)V

    .line 1465
    const/4 v0, 0x0

    if-eqz p1, :cond_5d

    iget-boolean v2, v1, Lcom/codearts/xhx/MainActivity;->userActed:Z

    if-nez v2, :cond_5d

    iget-object v2, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    if-eqz v2, :cond_5d

    iget-object v2, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_5d

    iget-object v2, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    .line 1466
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_5d

    iget-object v2, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 1467
    const-string v3, "preheat"

    invoke-direct {v1, v0, v2, v3}, Lcom/codearts/xhx/MainActivity;->fromSnapshot(ZLjava/util/List;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    iget-object v3, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ne v2, v3, :cond_5d

    .line 1468
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "preheat downgrade callerPreheat="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1469
    move v2, v0

    goto :goto_5f

    .line 1471
    :cond_5d
    move/from16 v2, p1

    :goto_5f
    invoke-direct {v1, v2}, Lcom/codearts/xhx/MainActivity;->reuseBase(Z)Ljava/util/HashMap;

    move-result-object v3

    .line 1472
    iget-object v4, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    if-eqz v4, :cond_70

    iget-object v4, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    invoke-direct {v1, v4}, Lcom/codearts/xhx/MainActivity;->statsJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/codearts/xhx/MainActivity;->pushStats(Ljava/lang/String;)V

    .line 1474
    :cond_70
    iget-boolean v4, v1, Lcom/codearts/xhx/MainActivity;->statsLoading:Z

    const-string v5, " cached="

    const-string v8, " accts="

    if-eqz v4, :cond_a9

    .line 1475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "joining inflight force="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1476
    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1475
    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1477
    return-void

    .line 1481
    :cond_a9
    const/4 v4, 0x1

    if-nez v2, :cond_127

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v9

    iget-object v10, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ne v9, v10, :cond_127

    iget-object v9, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-lez v9, :cond_127

    .line 1482
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1484
    iget-object v5, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_cb
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-direct {v1, v8}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/codearts/xhx/StatsRepository$AccountStats;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_cb

    .line 1485
    :cond_e5
    iget v3, v1, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    add-int/2addr v3, v4

    iput v3, v1, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    .line 1486
    iput-object v0, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 1487
    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->statsJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/codearts/xhx/MainActivity;->pushStats(Ljava/lang/String;)V

    .line 1488
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "all cached force="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " accounts="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " totalMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1489
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v6

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1488
    invoke-static {v0}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1490
    return-void

    .line 1492
    :cond_127
    iput-boolean v4, v1, Lcom/codearts/xhx/MainActivity;->statsLoading:Z

    .line 1493
    iget v9, v1, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    add-int/2addr v9, v4

    iput v9, v1, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    .line 1494
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 1495
    invoke-virtual {v3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_13b
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_151

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v13, 0x2c

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_13b

    .line 1496
    :cond_151
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "begin callerForce="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v8, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " snap="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1497
    iget-object v5, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    if-nez v5, :cond_186

    move v5, v0

    goto :goto_18c

    :cond_186
    iget-object v5, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    :goto_18c
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " keys="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1496
    invoke-static {v2}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1498
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1499
    iget-object v5, v1, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1ac
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1db

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 1500
    nop

    .line 1501
    aget-object v10, v8, v0

    aget-object v11, v8, v4

    const/4 v12, 0x2

    aget-object v12, v8, v12

    const/4 v13, 0x3

    aget-object v13, v8, v13

    .line 1502
    invoke-direct {v1, v8}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v1, v8}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1503
    invoke-direct {v1, v8}, Lcom/codearts/xhx/MainActivity;->isManualAbnormal([Ljava/lang/String;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v16

    filled-new-array/range {v10 .. v16}, [Ljava/lang/String;

    move-result-object v8

    .line 1504
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1505
    goto :goto_1ac

    .line 1507
    :cond_1db
    iget-object v4, v1, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 1508
    new-instance v8, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$19;

    move v5, v9

    invoke-direct/range {v0 .. v7}, Lcom/codearts/xhx/MainActivity$19;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/util/ArrayList;Ljava/util/HashMap;Ljava/util/List;IJ)V

    invoke-direct {v8, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1548
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 1549
    return-void
.end method

.method private logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[\u767b\u5f55] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->providerLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p2, :cond_21

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_21
    const-string p2, "\u65b0\u8d26\u53f7"

    :cond_23
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u00b7 \u767b\u5f55\u5931\u8d25\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 426
    if-eqz p3, :cond_3b

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_36

    goto :goto_3b

    :cond_36
    invoke-static {p3}, Lcom/codearts/xhx/MainActivity;->shortReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_3d

    :cond_3b
    :goto_3b
    const-string p2, "\u672a\u77e5\u539f\u56e0"

    :goto_3d
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 425
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 427
    return-void
.end method

.method private logLoginOk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[\u767b\u5f55] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->providerLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p2, :cond_21

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_21
    const-string p2, "\u65b0\u8d26\u53f7"

    :cond_23
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u00b7 \u767b\u5f55\u6210\u529f\uff08"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 420
    const/16 p2, 0x8

    invoke-static {p3, p2}, Lcom/codearts/xhx/MainActivity;->keySummary(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 419
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 421
    return-void
.end method

.method private markBad(Ljava/lang/String;Z)V
    .registers 5

    .line 1949
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1950
    if-nez p1, :cond_7

    return-void

    .line 1951
    :cond_7
    const/4 v0, 0x2

    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x3

    aget-object v0, p1, v0

    goto :goto_16

    :cond_14
    aget-object v0, p1, v0

    .line 1952
    :goto_16
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0, p2}, Lcom/codearts/xhx/MainActivity;->setManualAbnormal(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1953
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_27

    const-string p2, "\u6807\u6ce8\u5f02\u5e38\uff1a"

    goto :goto_29

    :cond_27
    const-string p2, "\u53d6\u6d88\u5f02\u5e38\u6807\u6ce8\uff1a"

    :goto_29
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 1954
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 1955
    return-void
.end method

.method private markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 935
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginfail_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginfailmsg_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 936
    if-nez p2, :cond_37

    const-string p2, ""

    :cond_37
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loginfailset_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 938
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p2, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 939
    return-void
.end method

.method private static meaningfulName(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 855
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 856
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_12

    return v2

    .line 857
    :cond_12
    const-string v0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_37

    const-string v0, "undefined"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_37

    .line 858
    :cond_23
    const-string v0, "\\d+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    return v2

    .line 859
    :cond_2c
    if-eqz p1, :cond_35

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v2

    .line 860
    :cond_35
    const/4 p0, 0x1

    return p0

    .line 857
    :cond_37
    :goto_37
    return v2
.end method

.method private next()V
    .registers 7

    .line 3287
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    .line 3288
    iget v2, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    .line 3289
    const/4 v2, 0x0

    iput v2, p0, Lcom/codearts/xhx/MainActivity;->attempt:I

    .line 3290
    const/4 v3, -0x1

    iput v3, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    .line 3291
    iget v4, p0, Lcom/codearts/xhx/MainActivity;->beforeSeq:I

    add-int/2addr v4, v1

    iput v4, p0, Lcom/codearts/xhx/MainActivity;->beforeSeq:I

    .line 3292
    iget-object v4, p0, Lcom/codearts/xhx/MainActivity;->prevBefore:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v4}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 3293
    iput v3, p0, Lcom/codearts/xhx/MainActivity;->startedRun:I

    .line 3294
    iput-boolean v2, p0, Lcom/codearts/xhx/MainActivity;->accountCompleted:Z

    .line 3295
    iput-boolean v2, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    .line 3296
    iget v3, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    iget-object v4, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v3, v4, :cond_53

    .line 3297
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->reportRunSummary()V

    .line 3298
    iput-boolean v2, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    .line 3299
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_47

    :try_start_34
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_45} :catch_46

    goto :goto_47

    :catch_46
    move-exception v0

    .line 3300
    :cond_47
    :goto_47
    const-string v0, "window.XHXUI&&XHXUI.onBusy&&XHXUI.onBusy(false)"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 3301
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 3304
    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->loadStats(Z)V

    .line 3305
    return-void

    .line 3307
    :cond_53
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v4, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    iput-object v3, p0, Lcom/codearts/xhx/MainActivity;->curTok:Ljava/lang/String;

    .line 3308
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v4, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    iput-object v3, p0, Lcom/codearts/xhx/MainActivity;->curUid:Ljava/lang/String;

    .line 3309
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v4, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    const/4 v4, 0x3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_90

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v4, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v2

    goto :goto_9c

    :cond_90
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v5, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v4

    :goto_9c
    iput-object v3, p0, Lcom/codearts/xhx/MainActivity;->curName:Ljava/lang/String;

    .line 3310
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/codearts/xhx/MainActivity;->accountStartedAt:J

    .line 3311
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "--- ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    add-int/2addr v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "] "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v4, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v2, v3, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ---"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3312
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->startWatchdog(I)V

    .line 3313
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->curTok:Ljava/lang/String;

    .line 3314
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/codearts/xhx/MainActivity$48;

    invoke-direct {v3, p0, v1, v0}, Lcom/codearts/xhx/MainActivity$48;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;I)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3326
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 3327
    return-void
.end method

.method private normalizeAccounts()V
    .registers 10

    .line 878
    nop

    .line 879
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 880
    invoke-direct {p0, v3}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 881
    const-string v5, "xhx"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 882
    const-string v5, "workbuddy"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 883
    const-string v5, "trae-cn"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    .line 884
    const-string v6, "dumate"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3a

    goto :goto_9

    .line 885
    :cond_3a
    const/4 v4, 0x1

    aget-object v7, v3, v4

    if-nez v7, :cond_42

    const-string v7, ""

    goto :goto_44

    :cond_42
    aget-object v7, v3, v4

    .line 886
    :goto_44
    nop

    .line 887
    const-string v8, "trae_sso"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_72

    const-string v8, "sid_guard"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_72

    const-string v8, "sid_tt="

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_5e

    goto :goto_72

    .line 888
    :cond_5e
    const-string v5, "BDUSS"

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_71

    const-string v5, "bce-sessionid"

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6f

    goto :goto_71

    :cond_6f
    const/4 v5, 0x0

    goto :goto_72

    :cond_71
    :goto_71
    move-object v5, v6

    .line 889
    :cond_72
    :goto_72
    if-nez v5, :cond_75

    goto :goto_9

    .line 890
    :cond_75
    const/4 v2, 0x4

    aput-object v5, v3, v2

    .line 891
    aget-object v2, v3, v1

    if-eqz v2, :cond_8e

    aget-object v2, v3, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8e

    aget-object v2, v3, v1

    const-string v6, "\u8d26\u53f7"

    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9a

    .line 892
    :cond_8e
    const/4 v2, 0x2

    aget-object v2, v3, v2

    const/4 v6, 0x3

    aget-object v6, v3, v6

    invoke-static {v5, v2, v6}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v1

    .line 894
    :cond_9a
    nop

    .line 895
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8fc1\u79fb\u8d26\u53f7\uff1a"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> \u6a21\u5757 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 896
    move v2, v4

    goto/16 :goto_9

    .line 897
    :cond_c0
    if-eqz v2, :cond_c5

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 898
    :cond_c5
    return-void
.end method

.method private static ok()Ljava/lang/String;
    .registers 1

    .line 590
    const-string v0, "{\"ok\":true}"

    return-object v0
.end method

.method private onBridgeResult(ILjava/lang/String;ILjava/lang/String;)V
    .registers 12

    .line 3679
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->validRun(I)Z

    move-result v0

    if-eqz v0, :cond_d9

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    if-eqz v0, :cond_c

    goto/16 :goto_d9

    .line 3680
    :cond_c
    if-nez p4, :cond_11

    const-string v0, ""

    goto :goto_12

    :cond_11
    move-object v0, p4

    .line 3681
    :goto_12
    const-string v1, "prepare"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "claim"

    if-nez v1, :cond_31

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_31

    .line 3682
    :cond_24
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0xa0

    if-le v1, v4, :cond_3d

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_3d

    .line 3681
    :cond_31
    :goto_31
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x3c

    if-le v1, v4, :cond_3d

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 3683
    :cond_3d
    :goto_3d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[\u7ad9\u70b9] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3684
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 3686
    const-string p2, "already_claimed"

    invoke-virtual {p4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_91

    const-string p2, "1000204"

    invoke-virtual {p4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_7c

    goto :goto_91

    .line 3687
    :cond_7c
    const-string p2, "\"status\":\"claimed\""

    invoke-virtual {p4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_89

    const/16 p2, 0xc8

    if-ne p3, p2, :cond_89

    goto :goto_8d

    .line 3688
    :cond_89
    const-string p2, "fail"

    move-object v4, p2

    goto :goto_94

    .line 3687
    :cond_8d
    :goto_8d
    const-string p2, "success"

    move-object v4, p2

    goto :goto_94

    .line 3686
    :cond_91
    :goto_91
    const-string p2, "already"

    move-object v4, p2

    .line 3689
    :goto_94
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    .line 3690
    iget-object v2, p0, Lcom/codearts/xhx/MainActivity;->curTok:Ljava/lang/String;

    .line 3691
    iget v6, p0, Lcom/codearts/xhx/MainActivity;->curBefore:I

    .line 3692
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/codearts/xhx/MainActivity$60;

    move-object v1, p0

    move v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/codearts/xhx/MainActivity$60;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;ILjava/lang/String;II)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3704
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 3705
    goto :goto_d8

    :cond_ac
    move v3, p1

    const-string p1, "nocap"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d5

    const-string p1, "prepareErr"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d5

    const-string p1, "sdkErr"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d5

    .line 3706
    const-string p1, "err"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d5

    const-string p1, "claimErr"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d8

    .line 3707
    :cond_d5
    invoke-direct {p0, v3, p2}, Lcom/codearts/xhx/MainActivity;->retryOrFail(ILjava/lang/String;)V

    .line 3709
    :cond_d8
    :goto_d8
    return-void

    .line 3679
    :cond_d9
    :goto_d9
    return-void
.end method

.method private onLoginPageFinished(Ljava/lang/String;)V
    .registers 9

    .line 2814
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-eqz v0, :cond_bb

    if-eqz p1, :cond_bb

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_bb

    .line 2815
    :cond_e
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginFinalUrl:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 2819
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    const-string v1, "dumate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/codearts/xhx/MainActivity;->isLoggedInLanding(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 2820
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->hostsOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->cookieFor([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2821
    invoke-static {v0}, Lcom/codearts/xhx/DumateProvider;->credentialSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "BDUSS=\u6709"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_7e

    .line 2822
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    const-wide/16 v3, 0x2bc

    const/4 v5, 0x1

    if-nez v0, :cond_55

    .line 2823
    iput v5, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    .line 2824
    const-string p1, "\u767e\u5ea6\u642d\u5b50\uff1aconsole \u5df2\u767b\u5f55\uff0c\u53bb\u7f51\u9875\u7aef\u8865 BDUSS\uff081/2 dumate.baidu.com\uff09"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2825
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$41;

    invoke-direct {v0, p0}, Lcom/codearts/xhx/MainActivity$41;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2828
    return-void

    .line 2830
    :cond_55
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    const/4 v6, 0x2

    if-ne v0, v5, :cond_72

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 2831
    iput v6, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    .line 2832
    const-string p1, "\u767e\u5ea6\u642d\u5b50\uff1a\u8fd8\u6ca1\u62ff\u5230 BDUSS\uff0c\u518d\u8bd5 www.dumate.cn\uff082/2\uff09"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2833
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$42;

    invoke-direct {v0, p0}, Lcom/codearts/xhx/MainActivity$42;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2836
    return-void

    .line 2838
    :cond_72
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    if-ne v0, v6, :cond_80

    .line 2839
    iput v2, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    .line 2840
    const-string v0, "\u767e\u5ea6\u642d\u5b50\uff1a\u7f51\u9875\u7aef BDUSS \u4ecd\u672a\u53d6\u5230\uff0c\u5148\u6309\u73b0\u6709\u51ed\u636e\u843d\u5e93\uff08\u7b7e\u5230\u4f1a\u660e\u8bf4\u7f3a\u7aef\uff09"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    goto :goto_80

    .line 2843
    :cond_7e
    iput v2, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    .line 2846
    :cond_80
    :goto_80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/codearts/xhx/MainActivity;->lastLoginCaptureAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_8e

    return-void

    .line 2847
    :cond_8e
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/codearts/xhx/MainActivity;->isLoggedInLanding(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_97

    return-void

    .line 2848
    :cond_97
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/codearts/xhx/MainActivity;->lastLoginCaptureAt:J

    .line 2849
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u767b\u5f55\u9875\u8df3\u8f6c\u7ed3\u675f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2850
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    const-string v0, "\u9875\u9762\u8df3\u8f6c\u5b8c\u6210"

    invoke-direct {p0, p1, v0}, Lcom/codearts/xhx/MainActivity;->captureLoginNow(Ljava/lang/String;Ljava/lang/String;)V

    .line 2851
    return-void

    .line 2814
    :cond_bb
    :goto_bb
    return-void
.end method

.method private openExternal(Ljava/lang/String;)V
    .registers 5

    .line 2075
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2076
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2077
    invoke-virtual {p0, v0}, Lcom/codearts/xhx/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 2078
    const-string v0, "\u5df2\u5c1d\u8bd5\u8df3\u8f6c\u5916\u90e8 App"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19

    .line 2082
    goto :goto_35

    .line 2079
    :catch_19
    move-exception v0

    .line 2080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5916\u90e8\u8df3\u8f6c\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2081
    const-string p1, "\u6ca1\u6709\u53ef\u6253\u5f00\u8be5\u94fe\u63a5\u7684\u5e94\u7528"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2083
    :goto_35
    return-void
.end method

.method private openOAuthUrl()V
    .registers 2

    .line 2222
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_13

    .line 2223
    :cond_d
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->openExternal(Ljava/lang/String;)V

    .line 2224
    return-void

    .line 2222
    :cond_13
    :goto_13
    const-string v0, "\u8bf7\u5148\u751f\u6210\u767b\u5f55\u94fe\u63a5"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void
.end method

.method private parseInt(Ljava/lang/String;)I
    .registers 2

    .line 3799
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p1

    :catch_9
    move-exception p1

    const/4 p1, -0x1

    return p1
.end method

.method private persistStatsEntry(Lcom/codearts/xhx/StatsRepository$AccountStats;)V
    .registers 9

    .line 3615
    :try_start_0
    sget-object v0, Lcom/codearts/xhx/MainActivity;->STATS_CACHE_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_5b

    .line 3616
    :try_start_3
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "stats_accounts"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3617
    invoke-static {v1, p1}, Lcom/codearts/xhx/StatsRepository;->upsertJson(Ljava/lang/String;Lcom/codearts/xhx/StatsRepository$AccountStats;)Ljava/lang/String;

    move-result-object v1

    .line 3618
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "stats_accounts"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "stats_at"

    .line 3619
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "statsAt_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3620
    iget-wide v3, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_4b

    iget-wide v3, p1, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    goto :goto_4f

    :cond_4b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :goto_4f
    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 3621
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3622
    monitor-exit v0

    goto :goto_5c

    :catchall_58
    move-exception p1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_3 .. :try_end_5a} :catchall_58

    :try_start_5a
    throw p1
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5b} :catch_5b

    .line 3623
    :catch_5b
    move-exception p1

    :goto_5c
    nop

    .line 3624
    return-void
.end method

.method private pollCookieLogin(ILjava/lang/String;)V
    .registers 7

    .line 2705
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-nez v0, :cond_5

    return-void

    .line 2706
    :cond_5
    invoke-static {p2}, Lcom/codearts/xhx/MainActivity;->hostsOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->cookieFor([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2707
    invoke-static {p2, v0}, Lcom/codearts/xhx/MainActivity;->readyOf(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 2708
    if-eqz v1, :cond_43

    if-ltz p1, :cond_43

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8f6e\u8be2\u547d\u4e2d\u767b\u5f55\u6001\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u7b2c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u6b21 \u00b7 cookie\u952e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->cookieKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2709
    :cond_43
    if-nez v1, :cond_68

    .line 2710
    const/16 v0, 0xc8

    if-le p1, v0, :cond_5b

    .line 2711
    const-string p1, ""

    const-string v0, "\u672a\u68c0\u6d4b\u5230\u767b\u5f55\u72b6\u6001\uff08\u9875\u9762\u672a\u56de\u4f20\u51ed\u636e\uff09"

    invoke-direct {p0, p2, p1, v0}, Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2712
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/codearts/xhx/MainActivity$36;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$36;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2715
    return-void

    .line 2717
    :cond_5b
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$37;

    invoke-direct {v1, p0, p1, p2}, Lcom/codearts/xhx/MainActivity$37;-><init>(Lcom/codearts/xhx/MainActivity;ILjava/lang/String;)V

    const-wide/16 p1, 0x5dc

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2720
    return-void

    .line 2722
    :cond_68
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$38;

    invoke-direct {v2, p0, p2, v0, p1}, Lcom/codearts/xhx/MainActivity$38;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2741
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2742
    return-void
.end method

.method private pollLogin(I)V
    .registers 6

    .line 2607
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-nez v0, :cond_5

    return-void

    .line 2608
    :cond_5
    const/16 v0, 0xf0

    if-le p1, v0, :cond_16

    .line 2609
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    const-string v0, ""

    const-string v1, "\u767b\u5f55\u8d85\u65f6\uff08\u9875\u9762 6 \u5206\u949f\u5185\u672a\u5b8c\u6210\uff09"

    invoke-direct {p0, p1, v0, v1}, Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2610
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->endLogin()V

    .line 2611
    return-void

    .line 2613
    :cond_16
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    const-string v1, "trae-cn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2614
    invoke-direct {p0, p1, v1}, Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V

    .line 2615
    return-void

    .line 2617
    :cond_24
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    const-string v1, "dumate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 2618
    invoke-direct {p0, p1, v1}, Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V

    .line 2619
    return-void

    .line 2623
    :cond_32
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    invoke-static {v0}, Lcom/codearts/xhx/MainActivity;->isCookieLoginProvider(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 2624
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/codearts/xhx/MainActivity;->pollCookieLogin(ILjava/lang/String;)V

    .line 2625
    return-void

    .line 2627
    :cond_40
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    const-string v1, "https://xiaohuanxiong.com"

    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2628
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->tokenFromCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2629
    if-eqz v1, :cond_5f

    .line 2630
    nop

    .line 2631
    new-instance p1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$34;

    invoke-direct {v2, p0, v1, v0}, Lcom/codearts/xhx/MainActivity$34;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2646
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 2647
    return-void

    .line 2649
    :cond_5f
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$35;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$35;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2650
    return-void
.end method

.method private pollOAuth(II)V
    .registers 6

    .line 2146
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-nez v0, :cond_55

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    if-eqz v0, :cond_55

    iget v0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    if-eq p1, v0, :cond_d

    goto :goto_55

    .line 2147
    :cond_d
    const/16 v0, 0x96

    if-le p2, v0, :cond_45

    .line 2148
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    .line 2149
    const-string p1, ""

    const-string p2, "OAuth \u7b49\u5f85\u767b\u5f55\u8d85\u65f6"

    const-string v0, "workbuddy"

    invoke-direct {p0, v0, p1, p2}, Lcom/codearts/xhx/MainActivity;->logLoginFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2150
    const-string p1, "OAuth\uff1a\u7b49\u5f85\u767b\u5f55\u8d85\u65f6"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V

    .line 2151
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "window.XHXUI&&XHXUI.onOAuth&&XHXUI.onOAuth(\'timeout\',\'\',"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2152
    const-string p2, "\u7b49\u5f85\u8d85\u65f6\uff0c\u53ef\u91cd\u65b0\u751f\u6210\u94fe\u63a5"

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2151
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 2153
    return-void

    .line 2155
    :cond_45
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;

    .line 2156
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$24;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/codearts/xhx/MainActivity$24;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;II)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2171
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2172
    return-void

    .line 2146
    :cond_55
    :goto_55
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 362
    const-string v0, "xhx"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/codearts/xhx/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private probeAll()V
    .registers 3

    .line 2945
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    return-void

    .line 2946
    :cond_c
    const-string v0, "\u6b63\u5728\u5237\u65b0\u8d26\u53f7\u72b6\u6001\u2026"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2947
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$45;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$45;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2955
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2956
    return-void
.end method

.method private static probeOf(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 2671
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p1}, Lcom/codearts/xhx/LoomyProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2672
    :cond_d
    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/codearts/xhx/AStudioProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2673
    :cond_1a
    const-string v0, "qoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2674
    :cond_27
    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2675
    :cond_34
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-static {p1}, Lcom/codearts/xhx/HuaweiProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2676
    :cond_41
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-static {p1}, Lcom/codearts/xhx/TraeProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2677
    :cond_4e
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5b

    invoke-static {p1}, Lcom/codearts/xhx/TeleAgentProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2678
    :cond_5b
    invoke-static {p1}, Lcom/codearts/xhx/DumateProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private probeOne([Ljava/lang/String;)V
    .registers 4

    .line 2959
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$46;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$46;-><init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2960
    return-void
.end method

.method private probeOneSync([Ljava/lang/String;)V
    .registers 5

    .line 2963
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/codearts/xhx/MainActivity$47;

    invoke-direct {v2, p0, p1}, Lcom/codearts/xhx/MainActivity$47;-><init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-static {v0, v1, p1, v2}, Lcom/codearts/xhx/CheckinGate;->run(Ljava/lang/String;Ljava/lang/String;ZLcom/codearts/xhx/CheckinGate$Task;)Ljava/lang/Object;

    .line 2969
    return-void
.end method

.method private probeOneSyncCore([Ljava/lang/String;)V
    .registers 30

    .line 2972
    move-object/from16 v1, p0

    const-string v0, "teleagent"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "loginfailset_"

    const-string v3, "loginfailmsg_"

    const-string v4, "loginfail_"

    const-string v5, "ready"

    const-string v6, "claimed"

    const-string v7, "done_"

    const-string v8, "bal_"

    const-string v9, "_"

    const-string v10, "status_"

    const/4 v11, 0x1

    const-string v12, "invalid"

    const-string v14, "ok"

    if-eqz v0, :cond_149

    .line 2973
    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2974
    aget-object v15, p1, v11

    invoke-static {v15}, Lcom/codearts/xhx/TeleAgentProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 2975
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v16

    move/from16 v17, v11

    invoke-interface/range {v16 .. v16}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    const/16 v16, 0x0

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_53

    goto :goto_54

    :cond_53
    move-object v5, v12

    :goto_54
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2976
    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ac

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_b1

    .line 2977
    :cond_ac
    const-string v2, "TeleAgent \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 2978
    :goto_b1
    const-string v2, "teleagent"

    const/4 v3, 0x2

    aget-object v3, p1, v3

    const/4 v4, 0x3

    aget-object v4, p1, v4

    invoke-static {v2, v3, v4}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aget-object v3, p1, v16

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c5

    aput-object v2, p1, v16

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 2979
    :cond_c5
    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_148

    .line 2980
    aget-object v2, p1, v17

    invoke-static {v2}, Lcom/codearts/xhx/TeleAgentProvider;->balance(Ljava/lang/String;)I

    move-result v2

    .line 2981
    if-ltz v2, :cond_f3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2982
    :cond_f3
    aget-object v2, p1, v17

    invoke-static {v2}, Lcom/codearts/xhx/TeleAgentProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 2983
    if-eqz v2, :cond_148

    const-string v3, "todayDone"

    move/from16 v4, v16

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_148

    .line 2984
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move/from16 v4, v17

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2985
    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2988
    :cond_148
    return-void

    .line 2990
    :cond_149
    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2991
    const/16 v17, 0x1

    aget-object v11, p1, v17

    .line 2992
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v5

    const-string v5, "pause_"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v15, 0x0

    invoke-interface {v13, v5, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_194

    .line 2993
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "paused"

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2994
    return-void

    .line 2996
    :cond_194
    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v13, "minimax"

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v19, 0x1c2

    const/16 v21, 0x2

    const-string v22, "pending"

    if-eqz v5, :cond_37d

    .line 2997
    invoke-static {v11}, Lcom/codearts/xhx/MiniMaxProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 2998
    if-eqz v5, :cond_20f

    const/16 v16, 0x0

    aget-object v23, v5, v16

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v23

    if-nez v23, :cond_20f

    const/16 v23, 0x3

    aget-object v15, v5, v16

    move-object/from16 v24, v5

    aget-object v5, p1, v21

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_20f

    .line 2999
    aget-object v5, v24, v16

    const/16 v17, 0x1

    aget-object v15, v24, v17

    invoke-static {v13, v5, v15}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3000
    aput-object v5, p1, v16

    aget-object v13, v24, v16

    aput-object v13, p1, v21

    aget-object v13, v24, v17

    if-nez v13, :cond_1db

    const-string v13, ""

    goto :goto_1dd

    :cond_1db
    aget-object v13, v24, v17

    :goto_1dd
    aput-object v13, p1, v23

    .line 3001
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 3002
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "MiniMax \u8d26\u53f7\u4fe1\u606f\u5237\u65b0\uff1a"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, "\uff08"

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v16, 0x0

    aget-object v13, v24, v16

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, "\uff09"

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3004
    :cond_20f
    invoke-static {v11}, Lcom/codearts/xhx/MiniMaxProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3005
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v13

    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 3006
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_237

    move-object/from16 v24, v11

    move-object/from16 v11, v18

    goto :goto_243

    :cond_237
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    move-object/from16 v24, v11

    if-eqz v18, :cond_241

    move-object v11, v12

    goto :goto_243

    :cond_241
    move-object/from16 v11, v22

    .line 3005
    :goto_243
    invoke-interface {v13, v15, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    .line 3006
    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3007
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_29b

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v11, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2a6

    .line 3008
    :cond_29b
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a6

    const-string v2, "MiniMax \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3009
    :cond_2a6
    :goto_2a6
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d8

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3010
    :cond_2d8
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/MiniMaxProvider;->balance(Ljava/lang/String;)I

    move-result v2

    .line 3011
    if-ltz v2, :cond_2fe

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3012
    :cond_2fe
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiniMax \u4f59\u989d="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " | "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/codearts/xhx/MiniMaxProvider;->lastDiag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3013
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_377

    .line 3014
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/MiniMaxProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 3015
    if-eqz v2, :cond_377

    const-string v3, "todayDone"

    const/4 v15, 0x0

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_377

    .line 3016
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3017
    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3020
    :cond_377
    :try_start_377
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_37a
    .catch Ljava/lang/InterruptedException; {:try_start_377 .. :try_end_37a} :catch_37b

    goto :goto_37c

    :catch_37b
    move-exception v0

    .line 3021
    :goto_37c
    return-void

    .line 3023
    :cond_37d
    move-object/from16 v24, v11

    const/16 v23, 0x3

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v11, "trae-cn"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v13, " -> "

    if-eqz v5, :cond_515

    .line 3025
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/TraeProvider;->probe(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 3026
    if-eqz v2, :cond_3eb

    const/16 v16, 0x0

    aget-object v3, v2, v16

    if-eqz v3, :cond_3eb

    aget-object v3, v2, v16

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3eb

    aget-object v3, v2, v16

    aget-object v4, p1, v21

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3eb

    .line 3027
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6821\u6b63 Trae \u8d26\u53f7 ID\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v3, p1, v21

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v16, 0x0

    aget-object v3, v2, v16

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uff08"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v3, p1, v16

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uff09"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3028
    aget-object v0, v2, v16

    aput-object v0, p1, v21

    .line 3029
    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3032
    :cond_3eb
    if-eqz v2, :cond_43e

    const/16 v17, 0x1

    aget-object v3, v2, v17

    if-eqz v3, :cond_43e

    aget-object v3, v2, v17

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_43e

    aget-object v3, v2, v17

    aget-object v4, p1, v23

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_43e

    .line 3033
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u66f4\u65b0 Trae \u8d26\u53f7\u540d\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v16, 0x0

    aget-object v4, p1, v16

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v17, 0x1

    aget-object v4, v2, v17

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3034
    aget-object v3, v2, v17

    aput-object v3, p1, v23

    .line 3035
    aget-object v3, p1, v21

    aget-object v2, v2, v17

    invoke-static {v11, v3, v2}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v16, 0x0

    aput-object v2, p1, v16

    .line 3036
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 3038
    :cond_43e
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/TraeProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3039
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44d

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/TraeProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_44e

    :cond_44d
    const/4 v15, -0x1

    .line 3040
    :goto_44e
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3041
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_470

    move-object/from16 v5, v18

    goto :goto_47a

    :cond_470
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_478

    move-object v5, v12

    goto :goto_47a

    :cond_478
    move-object/from16 v5, v22

    .line 3040
    :goto_47a
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 3041
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3042
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_48d

    const-string v3, "Trae CN \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v3}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_496

    .line 3043
    :cond_48d
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_496

    invoke-direct {v1, v0}, Lcom/codearts/xhx/MainActivity;->clearLoginExpired(Ljava/lang/String;)V

    .line 3044
    :cond_496
    :goto_496
    if-ltz v15, :cond_4b8

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3045
    :cond_4b8
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50f

    .line 3046
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/TraeProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 3047
    if-eqz v2, :cond_50f

    const-string v3, "checkedIn"

    const/4 v15, 0x0

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_50f

    .line 3048
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3049
    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3052
    :cond_50f
    :try_start_50f
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_512
    .catch Ljava/lang/InterruptedException; {:try_start_50f .. :try_end_512} :catch_513

    goto :goto_514

    :catch_513
    move-exception v0

    .line 3053
    :goto_514
    return-void

    .line 3055
    :cond_515
    const-string v5, "loomy"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v25, 0x15e

    if-eqz v5, :cond_644

    .line 3056
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/LoomyProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3057
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_532

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/LoomyProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_533

    :cond_532
    const/4 v15, -0x1

    .line 3058
    :goto_533
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3059
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_557

    move-object/from16 v27, v6

    move-object/from16 v6, v18

    goto :goto_563

    :cond_557
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    move-object/from16 v27, v6

    if-eqz v16, :cond_561

    move-object v6, v12

    goto :goto_563

    :cond_561
    move-object/from16 v6, v22

    .line 3058
    :goto_563
    invoke-interface {v11, v13, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 3059
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3060
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5bb

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_5c6

    .line 3061
    :cond_5bb
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c6

    const-string v2, "\u8baf\u98de Loomy \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3062
    :cond_5c6
    :goto_5c6
    if-ltz v15, :cond_5e8

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3063
    :cond_5e8
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_63e

    .line 3064
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/LoomyProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3065
    if-eqz v2, :cond_63e

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_63e

    .line 3066
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3067
    move-object/from16 v5, v27

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3070
    :cond_63e
    :try_start_63e
    invoke-static/range {v25 .. v26}, Ljava/lang/Thread;->sleep(J)V
    :try_end_641
    .catch Ljava/lang/InterruptedException; {:try_start_63e .. :try_end_641} :catch_642

    goto :goto_643

    :catch_642
    move-exception v0

    .line 3071
    :goto_643
    return-void

    .line 3073
    :cond_644
    move-object v5, v6

    const-string v6, "astudio"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_772

    .line 3074
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/AStudioProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3075
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_660

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/AStudioProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_661

    :cond_660
    const/4 v15, -0x1

    .line 3076
    :goto_661
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3077
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_685

    move-object/from16 v27, v5

    move-object/from16 v5, v18

    goto :goto_691

    :cond_685
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    move-object/from16 v27, v5

    if-eqz v16, :cond_68f

    move-object v5, v12

    goto :goto_691

    :cond_68f
    move-object/from16 v5, v22

    .line 3076
    :goto_691
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 3077
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3078
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6e9

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6f4

    .line 3079
    :cond_6e9
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6f4

    const-string v2, "\u8baf\u98de AStudio \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3080
    :cond_6f4
    :goto_6f4
    if-ltz v15, :cond_716

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3081
    :cond_716
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_76c

    .line 3082
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/AStudioProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3083
    if-eqz v2, :cond_76c

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_76c

    .line 3084
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3085
    move-object/from16 v5, v27

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3088
    :cond_76c
    :try_start_76c
    invoke-static/range {v25 .. v26}, Ljava/lang/Thread;->sleep(J)V
    :try_end_76f
    .catch Ljava/lang/InterruptedException; {:try_start_76c .. :try_end_76f} :catch_770

    goto :goto_771

    :catch_770
    move-exception v0

    .line 3089
    :goto_771
    return-void

    .line 3091
    :cond_772
    const-string v6, "qoder"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_89f

    .line 3092
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/QoderProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3093
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_78d

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/QoderProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_78e

    :cond_78d
    const/4 v15, -0x1

    .line 3094
    :goto_78e
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3095
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_7b2

    move-object/from16 v27, v5

    move-object/from16 v5, v18

    goto :goto_7be

    :cond_7b2
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    move-object/from16 v27, v5

    if-eqz v16, :cond_7bc

    move-object v5, v12

    goto :goto_7be

    :cond_7bc
    move-object/from16 v5, v22

    .line 3094
    :goto_7be
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 3095
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3096
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_816

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_821

    .line 3097
    :cond_816
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_821

    const-string v2, "Qoder \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3098
    :cond_821
    :goto_821
    if-ltz v15, :cond_843

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3099
    :cond_843
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_899

    .line 3100
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/QoderProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3101
    if-eqz v2, :cond_899

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_899

    .line 3102
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3103
    move-object/from16 v5, v27

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3106
    :cond_899
    :try_start_899
    invoke-static/range {v25 .. v26}, Ljava/lang/Thread;->sleep(J)V
    :try_end_89c
    .catch Ljava/lang/InterruptedException; {:try_start_899 .. :try_end_89c} :catch_89d

    goto :goto_89e

    :catch_89d
    move-exception v0

    .line 3107
    :goto_89e
    return-void

    .line 3109
    :cond_89f
    const-string v6, "zhipu"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9cc

    .line 3110
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/ZhipuProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3111
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8ba

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/ZhipuProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_8bb

    :cond_8ba
    const/4 v15, -0x1

    .line 3112
    :goto_8bb
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3113
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_8df

    move-object/from16 v27, v5

    move-object/from16 v5, v18

    goto :goto_8eb

    :cond_8df
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    move-object/from16 v27, v5

    if-eqz v16, :cond_8e9

    move-object v5, v12

    goto :goto_8eb

    :cond_8e9
    move-object/from16 v5, v22

    .line 3112
    :goto_8eb
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 3113
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3114
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_943

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_94e

    .line 3115
    :cond_943
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_94e

    const-string v2, "\u667a\u8c31\u6e05\u8a00 \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3116
    :cond_94e
    :goto_94e
    if-ltz v15, :cond_970

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3117
    :cond_970
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9c6

    .line 3118
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/ZhipuProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3119
    if-eqz v2, :cond_9c6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9c6

    .line 3120
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3121
    move-object/from16 v5, v27

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3124
    :cond_9c6
    :try_start_9c6
    invoke-static/range {v25 .. v26}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9c9
    .catch Ljava/lang/InterruptedException; {:try_start_9c6 .. :try_end_9c9} :catch_9ca

    goto :goto_9cb

    :catch_9ca
    move-exception v0

    .line 3125
    :goto_9cb
    return-void

    .line 3127
    :cond_9cc
    const-string v6, "huawei"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_af9

    .line 3128
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/HuaweiProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3129
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_9e7

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/HuaweiProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_9e8

    :cond_9e7
    const/4 v15, -0x1

    .line 3130
    :goto_9e8
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3131
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a0c

    move-object/from16 v27, v5

    move-object/from16 v5, v18

    goto :goto_a18

    :cond_a0c
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    move-object/from16 v27, v5

    if-eqz v16, :cond_a16

    move-object v5, v12

    goto :goto_a18

    :cond_a16
    move-object/from16 v5, v22

    .line 3130
    :goto_a18
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 3131
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3132
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a70

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_a7b

    .line 3133
    :cond_a70
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a7b

    const-string v2, "\u534e\u4e3a\u7801\u9053 \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3134
    :cond_a7b
    :goto_a7b
    if-ltz v15, :cond_a9d

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3135
    :cond_a9d
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_af3

    .line 3136
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/HuaweiProvider;->todayDone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3137
    if-eqz v2, :cond_af3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_af3

    .line 3138
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3139
    move-object/from16 v5, v27

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3142
    :cond_af3
    :try_start_af3
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_af6
    .catch Ljava/lang/InterruptedException; {:try_start_af3 .. :try_end_af6} :catch_af7

    goto :goto_af8

    :catch_af7
    move-exception v0

    .line 3143
    :goto_af8
    return-void

    .line 3145
    :cond_af9
    const-string v6, "dumate"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c29

    .line 3146
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/DumateProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3147
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b14

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/DumateProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_b15

    :cond_b14
    const/4 v15, -0x1

    .line 3148
    :goto_b15
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3149
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_b39

    move-object/from16 v27, v5

    move-object/from16 v5, v18

    goto :goto_b45

    :cond_b39
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    move-object/from16 v27, v5

    if-eqz v18, :cond_b43

    move-object v5, v12

    goto :goto_b45

    :cond_b43
    move-object/from16 v5, v22

    .line 3148
    :goto_b45
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 3149
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3150
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b9d

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_ba8

    .line 3151
    :cond_b9d
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ba8

    const-string v2, "\u767e\u5ea6\u642d\u5b50\u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3152
    :cond_ba8
    :goto_ba8
    if-ltz v15, :cond_bca

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3153
    :cond_bca
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c23

    .line 3154
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/DumateProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 3155
    if-eqz v2, :cond_c23

    const-string v3, "hasIssued"

    const/4 v15, 0x0

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_c23

    .line 3156
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3157
    move-object/from16 v5, v27

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3160
    :cond_c23
    :try_start_c23
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_c26
    .catch Ljava/lang/InterruptedException; {:try_start_c23 .. :try_end_c26} :catch_c27

    goto :goto_c28

    :catch_c27
    move-exception v0

    .line 3161
    :goto_c28
    return-void

    .line 3163
    :cond_c29
    const-string v6, "workbuddy"

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e58

    .line 3165
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/WorkBuddyProvider;->accountInfo(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 3166
    if-eqz v6, :cond_cb5

    .line 3167
    const/16 v16, 0x0

    aget-object v11, v6, v16

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_c4a

    const/16 v17, 0x1

    aget-object v6, v6, v17

    goto :goto_c74

    .line 3168
    :cond_c4a
    const/16 v17, 0x1

    aget-object v11, v6, v17

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_c57

    aget-object v6, v6, v16

    goto :goto_c74

    :cond_c57
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v15, v6, v16

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, " \u00b7 "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/16 v17, 0x1

    aget-object v6, v6, v17

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3169
    :goto_c74
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_cb5

    aget-object v11, p1, v23

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_cb5

    .line 3170
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u66f4\u65b0 WorkBuddy \u8d26\u53f7\u540d\uff1a"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/16 v16, 0x0

    aget-object v15, p1, v16

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v1, v11}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3171
    aput-object v6, p1, v23

    .line 3172
    const-string v11, "workbuddy"

    aget-object v13, p1, v21

    invoke-static {v11, v13, v6}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v16, 0x0

    aput-object v6, p1, v16

    .line 3173
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 3176
    :cond_cb5
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/WorkBuddyProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3177
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_cc4

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/WorkBuddyProvider;->balance(Ljava/lang/String;)I

    move-result v15

    goto :goto_cc5

    :cond_cc4
    const/4 v15, -0x1

    .line 3178
    :goto_cc5
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 3179
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_ce9

    move-object/from16 v27, v5

    move-object/from16 v5, v18

    goto :goto_cf5

    :cond_ce9
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    move-object/from16 v27, v5

    if-eqz v17, :cond_cf3

    move-object v5, v12

    goto :goto_cf5

    :cond_cf3
    move-object/from16 v5, v22

    .line 3178
    :goto_cf5
    invoke-interface {v11, v13, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 3179
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3180
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d4d

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_d58

    .line 3181
    :cond_d4d
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d58

    const-string v2, "WorkBuddy \u767b\u5f55\u6001\u5931\u6548"

    invoke-direct {v1, v0, v2}, Lcom/codearts/xhx/MainActivity;->markLoginExpired(Ljava/lang/String;Ljava/lang/String;)V

    .line 3182
    :cond_d58
    :goto_d58
    if-ltz v15, :cond_d7a

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3183
    :cond_d7a
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e22

    .line 3184
    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/WorkBuddyProvider;->checkinStatus(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 3185
    if-eqz v2, :cond_e22

    .line 3186
    const-string v3, "todayCheckedIn"

    const/4 v15, 0x0

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 3187
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3188
    if-eqz v3, :cond_ddd

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v5, v27

    invoke-interface {v4, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3189
    :cond_ddd
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "WorkBuddy \u7b7e\u5230\u72b6\u6001("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v15, 0x0

    aget-object v4, p1, v15

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "): todayCheckedIn="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " streak="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3190
    const-string v3, "streakDays"

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " credit="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3191
    const-string v3, "todayCredit"

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3189
    const-string v2, "XHXAPP"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3194
    :cond_e22
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e52

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WorkBuddy \u8bca\u65ad("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v16, 0x0

    aget-object v2, p1, v16

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v24 .. v24}, Lcom/codearts/xhx/WorkBuddyProvider;->diagnose(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "XHXAPP"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3195
    :cond_e52
    :try_start_e52
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e55
    .catch Ljava/lang/InterruptedException; {:try_start_e52 .. :try_end_e55} :catch_e56

    goto :goto_e57

    :catch_e56
    move-exception v0

    .line 3196
    :goto_e57
    return-void

    .line 3198
    :cond_e58
    const-string v2, "https://xiaohuanxiong.com/api/web/office/v3/setting_info"

    move-object/from16 v3, v24

    invoke-direct {v1, v2, v3}, Lcom/codearts/xhx/MainActivity;->httpGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3200
    nop

    .line 3201
    if-eqz v2, :cond_ea4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_ea4

    const-string v3, "AUTH_AUTHORIZATION_VERIFY_FAILED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_ea4

    const-string v3, "available_points"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e7a

    goto :goto_ea4

    .line 3204
    :cond_e7a
    const-string v3, "\"status\":\"claimed\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_e84

    move-object v6, v5

    goto :goto_e86

    :cond_e84
    move-object/from16 v6, v22

    .line 3205
    :goto_e86
    const-string v3, "\"available_points\"\\s*:\\s*(\\d+)"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 3206
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_ea1

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    move-object v12, v6

    goto :goto_ea5

    :cond_ea1
    move-object v12, v6

    const/4 v2, -0x1

    goto :goto_ea5

    .line 3202
    :cond_ea4
    :goto_ea4
    const/4 v2, -0x1

    .line 3208
    :goto_ea5
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    # 只读 v0（后续仍按 String 使用），临时量全部走 v3..v5
    const-string v3, "claimed"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :xhx_claimed_done

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "done_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :xhx_claimed_done
    .line 3209
    if-ltz v2, :cond_faa

    .line 3210
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "prevbal_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 3211
    if-ltz v3, :cond_f73

    if-ge v2, v3, :cond_f73

    .line 3212
    sub-int/2addr v3, v2

    .line 3213
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "spentA_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v15, 0x0

    invoke-interface {v4, v5, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v3

    .line 3214
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "spendD_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v15, 0x0

    invoke-interface {v5, v6, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    add-int/2addr v5, v3

    .line 3215
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "spentA_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "spendD_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3217
    :cond_f73
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "prevbal_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3219
    :cond_faa
    :try_start_faa
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_fad
    .catch Ljava/lang/InterruptedException; {:try_start_faa .. :try_end_fad} :catch_fae

    goto :goto_faf

    :catch_fae
    move-exception v0

    .line 3220
    :goto_faf
    return-void
.end method

.method private static providerLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 385
    if-nez p0, :cond_4

    const-string p0, ""

    .line 386
    :cond_4
    const-string v0, "xhx"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "\u5546\u6c64\u5c0f\u6d63\u718a"

    return-object p0

    .line 387
    :cond_f
    const-string v0, "workbuddy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string p0, "WorkBuddy"

    return-object p0

    .line 388
    :cond_1a
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    const-string p0, "Trae CN"

    return-object p0

    .line 389
    :cond_25
    const-string v0, "dumate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string p0, "\u767e\u5ea6\u642d\u5b50"

    return-object p0

    .line 390
    :cond_30
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string p0, "\u534e\u4e3a\u7801\u9053"

    return-object p0

    .line 391
    :cond_3b
    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    const-string p0, "\u667a\u8c31\u6e05\u8a00"

    return-object p0

    .line 392
    :cond_46
    const-string v0, "qoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    const-string p0, "Qoder"

    return-object p0

    .line 393
    :cond_51
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const-string p0, "\u8baf\u98de Loomy"

    return-object p0

    .line 394
    :cond_5c
    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    const-string p0, "\u8baf\u98de AStudio"

    return-object p0

    .line 395
    :cond_67
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    const-string p0, "TeleAgent"

    return-object p0

    .line 396
    :cond_72
    const-string v0, "minimax"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    const-string p0, "MiniMax Code"

    return-object p0

    .line 397
    :cond_7d
    return-object p0
.end method

.method private providerOf([Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 913
    array-length v0, p1

    const/4 v1, 0x4

    if-le v0, v1, :cond_13

    aget-object v0, p1, v1

    if-eqz v0, :cond_13

    aget-object v0, p1, v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    aget-object p1, p1, v1

    goto :goto_15

    :cond_13
    const-string p1, "xhx"

    :goto_15
    return-object p1
.end method

.method private pullCookieNow(Ljava/lang/String;)V
    .registers 5

    .line 2905
    invoke-static {p1}, Lcom/codearts/xhx/MainActivity;->hostsOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->cookieFor([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2906
    invoke-static {p1, v0}, Lcom/codearts/xhx/MainActivity;->readyOf(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 2907
    if-nez v1, :cond_14

    .line 2908
    const-string p1, "\u8fd8\u6ca1\u8bfb\u5230\u767b\u5f55 Cookie\uff0c\u8bf7\u5148\u5728\u9875\u9762\u5b8c\u6210\u767b\u5f55"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2909
    return-void

    .line 2911
    :cond_14
    const-string v1, "\u6b63\u5728\u63d0\u53d6\u8d26\u53f7\u2026"

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2912
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$44;

    invoke-direct {v2, p0, p1, v0}, Lcom/codearts/xhx/MainActivity$44;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2929
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2930
    return-void
.end method

.method private purgeAccountCache(Ljava/lang/String;)V
    .registers 9

    .line 993
    if-eqz p1, :cond_1b1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_1b1

    .line 994
    :cond_a
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->purgeAccountStats(Ljava/lang/String;)V

    .line 995
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 996
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bal_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prevbal_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "status_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pause_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 997
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loginfail_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loginfailmsg_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loginfailset_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "desktopCookie_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 998
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1000
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1001
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_199

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1002
    if-nez v3, :cond_f0

    goto :goto_e1

    .line 1003
    :cond_f0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "spentA_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10d

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e1

    .line 1004
    :cond_10d
    const-string v4, "done_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "_"

    if-eqz v4, :cond_132

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_132

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e1

    .line 1005
    :cond_132
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dayBal_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_153

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e1

    .line 1006
    :cond_153
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "spendD_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_175

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_e1

    .line 1007
    :cond_175
    const-string v4, "manual_bad_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_197

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_197

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1008
    :cond_197
    goto/16 :goto_e1

    .line 1009
    :cond_199
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_19d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1ad

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_19d

    .line 1010
    :cond_1ad
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1011
    return-void

    .line 993
    :cond_1b1
    :goto_1b1
    return-void
.end method

.method private purgeAccountStats(Ljava/lang/String;)V
    .registers 8

    .line 958
    if-eqz p1, :cond_b8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_b8

    .line 959
    :cond_a
    sget-object v0, Lcom/codearts/xhx/MainActivity;->STATS_CACHE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 961
    nop

    .line 962
    :try_start_e
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "stats_accounts"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/codearts/xhx/StatsRepository;->readCache(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 963
    if-eqz v1, :cond_62

    .line 964
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 965
    nop

    .line 966
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 967
    if-eqz v4, :cond_43

    iget-object v5, v4, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_43

    const/4 v3, 0x1

    goto :goto_2b

    .line 968
    :cond_43
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 969
    goto :goto_2b

    .line 970
    :cond_47
    if-eqz v3, :cond_62

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "stats_accounts"

    invoke-static {v2}, Lcom/codearts/xhx/StatsRepository;->cacheJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_5e} :catch_61
    .catchall {:try_start_e .. :try_end_5e} :catchall_5f

    goto :goto_62

    .line 974
    :catchall_5f
    move-exception p1

    goto :goto_b6

    .line 972
    :catch_61
    move-exception v1

    :cond_62
    :goto_62
    nop

    .line 973
    :try_start_63
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "statsAt_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 974
    monitor-exit v0
    :try_end_86
    .catchall {:try_start_63 .. :try_end_86} :catchall_5f

    .line 976
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 977
    if-eqz v0, :cond_b0

    .line 978
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 979
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_93
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ae

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 980
    if-eqz v2, :cond_aa

    iget-object v3, v2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_aa

    goto :goto_93

    .line 981
    :cond_aa
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 982
    goto :goto_93

    .line 983
    :cond_ae
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    .line 985
    :cond_b0
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->signStats:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    return-void

    .line 974
    :goto_b6
    :try_start_b6
    monitor-exit v0
    :try_end_b7
    .catchall {:try_start_b6 .. :try_end_b7} :catchall_5f

    throw p1

    .line 958
    :cond_b8
    :goto_b8
    return-void
.end method

.method private pushBills(Ljava/lang/String;)V
    .registers 4

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.XHXUI&&XHXUI.onBills&&XHXUI.onBills("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 585
    return-void
.end method

.method private pushLog(Ljava/lang/String;)V
    .registers 4

    .line 578
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.XHXUI&&XHXUI.onLog&&XHXUI.onLog("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_f

    const-string p1, ""

    :cond_f
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 579
    return-void
.end method

.method private pushState()V
    .registers 2

    .line 556
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->ensureDayStart()V

    .line 557
    const-string v0, "window.XHXUI&&XHXUI.onState&&XHXUI.onState()"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 558
    return-void
.end method

.method private pushStats(Ljava/lang/String;)V
    .registers 4

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.XHXUI&&XHXUI.onStats&&XHXUI.onStats("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 582
    return-void
.end method

.method private static readSmallFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 477
    nop

    .line 479
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 480
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_61

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_61

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_61

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x40000

    cmp-long p0, v2, v4

    if-lez p0, :cond_29

    goto :goto_61

    .line 481
    :cond_29
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v1, "UTF-8"

    invoke-direct {v2, v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3a} :catch_6f
    .catchall {:try_start_2 .. :try_end_3a} :catchall_63

    .line 483
    :try_start_3a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 485
    :goto_3f
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4f

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3f

    .line 486
    :cond_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_57} :catch_5f
    .catchall {:try_start_3a .. :try_end_57} :catchall_5d

    .line 490
    :try_start_57
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5a} :catch_5b

    goto :goto_5c

    :catch_5b
    move-exception p0

    .line 486
    :goto_5c
    return-object v0

    .line 490
    :catchall_5d
    move-exception v0

    goto :goto_67

    .line 487
    :catch_5f
    move-exception v1

    goto :goto_71

    .line 490
    :cond_61
    :goto_61
    nop

    .line 480
    return-object v0

    .line 490
    :catchall_63
    move-exception p0

    move-object v6, v0

    move-object v0, p0

    move-object p0, v6

    :goto_67
    if-eqz p0, :cond_6e

    :try_start_69
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6c} :catch_6d

    goto :goto_6e

    :catch_6d
    move-exception p0

    .line 491
    :cond_6e
    :goto_6e
    throw v0

    .line 487
    :catch_6f
    move-exception p0

    move-object p0, v0

    .line 488
    :goto_71
    nop

    .line 490
    if-eqz p0, :cond_79

    :try_start_74
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_77} :catch_78

    goto :goto_79

    :catch_78
    move-exception p0

    .line 488
    :cond_79
    :goto_79
    return-object v0
.end method

.method private readText(Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    .line 3926
    nop

    .line 3928
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a} :catch_4b
    .catchall {:try_start_2 .. :try_end_a} :catchall_3f

    .line 3929
    if-nez p1, :cond_14

    .line 3938
    if-eqz p1, :cond_13

    :try_start_e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_12

    goto :goto_13

    :catch_12
    move-exception p1

    .line 3929
    :cond_13
    :goto_13
    return-object v0

    .line 3930
    :cond_14
    :try_start_14
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 3931
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 3933
    :goto_1d
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_28

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1d

    .line 3934
    :cond_28
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_33} :catch_3d
    .catchall {:try_start_14 .. :try_end_33} :catchall_3b

    .line 3938
    if-eqz p1, :cond_3a

    :try_start_35
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_39

    goto :goto_3a

    :catch_39
    move-exception p1

    .line 3934
    :cond_3a
    :goto_3a
    return-object v2

    .line 3938
    :catchall_3b
    move-exception v0

    goto :goto_43

    .line 3935
    :catch_3d
    move-exception v1

    goto :goto_4d

    .line 3938
    :catchall_3f
    move-exception p1

    move-object v5, v0

    move-object v0, p1

    move-object p1, v5

    :goto_43
    if-eqz p1, :cond_4a

    :try_start_45
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_48} :catch_49

    goto :goto_4a

    :catch_49
    move-exception p1

    .line 3939
    :cond_4a
    :goto_4a
    throw v0

    .line 3935
    :catch_4b
    move-exception p1

    move-object p1, v0

    .line 3936
    :goto_4d
    nop

    .line 3938
    if-eqz p1, :cond_55

    :try_start_50
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_53} :catch_54

    goto :goto_55

    :catch_54
    move-exception p1

    .line 3936
    :cond_55
    :goto_55
    return-object v0
.end method

.method private static readyOf(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 2660
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p1}, Lcom/codearts/xhx/LoomyProvider;->hasSession(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2661
    :cond_d
    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/codearts/xhx/AStudioProvider;->hasSession(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2662
    :cond_1a
    const-string v0, "qoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->hasSession(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2663
    :cond_27
    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->hasSession(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2664
    :cond_34
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-static {p1}, Lcom/codearts/xhx/HuaweiProvider;->hasSession(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2665
    :cond_41
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-static {p1}, Lcom/codearts/xhx/TraeProvider;->hasLogin(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2666
    :cond_4e
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5b

    invoke-static {p1}, Lcom/codearts/xhx/TeleAgentProvider;->hasLogin(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2667
    :cond_5b
    invoke-static {p1}, Lcom/codearts/xhx/DumateProvider;->hasLogin(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private record(Ljava/lang/String;II)V
    .registers 12

    # 同一账号同一天：成功后不再写第二条，也不重复累计 earned；同状态只保留一次。
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->curName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, "|"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "hist"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "success|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :check_same_status

    return-void

    :check_same_status
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :record_allowed

    return-void

    :record_allowed

    .line 3788
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity;->curName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "|"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    iget v2, p0, Lcom/codearts/xhx/MainActivity;->cur:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3789
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, ""

    const-string v2, "hist"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3790
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_48

    goto :goto_5f

    :cond_48
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3791
    :goto_5f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x4e20

    const/4 v3, 0x0

    if-le v0, v1, :cond_6c

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3792
    :cond_6c
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3793
    if-le p3, p2, :cond_81

    if-ltz p2, :cond_81

    sub-int/2addr p3, p2

    goto :goto_82

    :cond_81
    move p3, v3

    .line 3794
    :goto_82
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "earned"

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, p3

    .line 3795
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3796
    return-void
.end method

.method private recreateWebView()V
    .registers 3

    .line 2050
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_25

    .line 2051
    :try_start_4
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    move-exception v0

    .line 2052
    :goto_b
    :try_start_b
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "XHX"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    move-exception v0

    .line 2053
    :goto_14
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 2054
    :try_start_1b
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_20} :catch_21

    goto :goto_22

    :catch_21
    move-exception v0

    .line 2055
    :goto_22
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    .line 2057
    :cond_25
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->createWebView()V

    .line 2058
    return-void
.end method

.method private repairAliases()V
    .registers 9

    .line 902
    nop

    .line 903
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 904
    const/4 v4, 0x3

    aget-object v5, v3, v4

    const/4 v6, 0x2

    aget-object v7, v3, v6

    invoke-static {v5, v7}, Lcom/codearts/xhx/MainActivity;->meaningfulName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_22

    goto :goto_9

    .line 905
    :cond_22
    aget-object v5, v3, v4

    const-string v7, ""

    if-eqz v5, :cond_32

    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_32

    aput-object v7, v3, v4

    .line 906
    :cond_32
    invoke-direct {p0, v3}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aget-object v5, v3, v6

    invoke-static {v4, v5, v7}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 907
    if-eqz v4, :cond_49

    aget-object v5, v3, v1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    aput-object v4, v3, v1

    const/4 v2, 0x1

    .line 908
    :cond_49
    goto :goto_9

    .line 909
    :cond_4a
    if-eqz v2, :cond_4f

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    .line 910
    :cond_4f
    return-void
.end method

.method private reportRunSummary()V
    .registers 11

    .line 3543
    nop

    .line 3544
    nop

    .line 3545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3546
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->runResults:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-wide v5, v3

    move v3, v2

    move v4, v3

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/codearts/xhx/MainActivity$RunResult;

    .line 3547
    iget-wide v8, v7, Lcom/codearts/xhx/MainActivity$RunResult;->ms:J

    add-long/2addr v5, v8

    .line 3548
    const-string v8, "success"

    iget-object v9, v7, Lcom/codearts/xhx/MainActivity$RunResult;->status:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_67

    const-string v8, "already"

    iget-object v9, v7, Lcom/codearts/xhx/MainActivity$RunResult;->status:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_37

    goto :goto_67

    .line 3551
    :cond_37
    add-int/lit8 v3, v3, 0x1

    .line 3552
    iget-boolean v8, v7, Lcom/codearts/xhx/MainActivity$RunResult;->loginExpired:Z

    if-eqz v8, :cond_3f

    add-int/lit8 v4, v4, 0x1

    .line 3553
    :cond_3f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_4a

    const-string v8, "\uff1b"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3554
    :cond_4a
    iget-object v8, v7, Lcom/codearts/xhx/MainActivity$RunResult;->alias:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x20

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v7, Lcom/codearts/xhx/MainActivity$RunResult;->reason:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_61

    const-string v7, "\u7b7e\u5230\u5931\u8d25"

    goto :goto_63

    :cond_61
    iget-object v7, v7, Lcom/codearts/xhx/MainActivity$RunResult;->reason:Ljava/lang/String;

    :goto_63
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_69

    .line 3549
    :cond_67
    :goto_67
    add-int/lit8 v2, v2, 0x1

    .line 3556
    :goto_69
    goto :goto_13

    .line 3557
    :cond_6a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3558
    const-string v7, "=== \u5168\u90e8\u5b8c\u6210 === \u6210\u529f "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u00b7 \u5931\u8d25 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3559
    if-lez v4, :cond_9f

    const-string v2, "\uff08\u5176\u4e2d\u767b\u5f55\u5931\u6548 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\uff0c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u9700\u8865\u767b\u5f55"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3560
    :cond_9f
    const-string v2, " \u00b7 \u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->runResults:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3561
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_cd

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 3562
    :cond_cd
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3563
    return-void
.end method

.method private retryOrFail(ILjava/lang/String;)V
    .registers 10

    .line 3479
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->validRun(I)Z

    move-result v0

    if-eqz v0, :cond_b2

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->finishing:Z

    if-eqz v0, :cond_c

    goto/16 :goto_b2

    .line 3480
    :cond_c
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->attempt:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_64

    .line 3481
    iget p1, p0, Lcom/codearts/xhx/MainActivity;->attempt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/codearts/xhx/MainActivity;->attempt:I

    .line 3482
    iget p1, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    .line 3483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8d26\u53f7\u6267\u884c\u5f02\u5e38\uff08"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff09\uff0c\u91cd\u8bd5 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/codearts/xhx/MainActivity;->attempt:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3484
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz p2, :cond_54

    :try_start_4d
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_52} :catch_53

    goto :goto_54

    :catch_53
    move-exception v0

    .line 3485
    :cond_54
    :goto_54
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$56;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$56;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3488
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->startWatchdog(I)V

    .line 3489
    goto :goto_b1

    .line 3490
    :cond_64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8d26\u53f7\u6700\u7ec8\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u7ee7\u7eed\u4e0b\u4e00\u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3491
    invoke-static {p2}, Lcom/codearts/xhx/LoginFailure;->byText(Ljava/lang/String;)Z

    move-result v0

    .line 3492
    const-string v1, "\uff09"

    if-eqz v0, :cond_90

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u767b\u5f55\u5df2\u5931\u6548\uff08"

    goto :goto_97

    :cond_90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b7e\u5230\u5931\u8d25\uff08"

    :goto_97
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    move-object v6, p2

    const-string v3, "fail"

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v1, p0

    move v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity;->completeCurrent(ILjava/lang/String;IILjava/lang/String;)V

    .line 3494
    :goto_b1
    return-void

    .line 3479
    :cond_b2
    :goto_b2
    return-void
.end method

.method private reuseBase(Z)Ljava/util/HashMap;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;"
        }
    .end annotation

    .line 1621
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->baseForRefresh(Z)Ljava/util/HashMap;

    move-result-object v0

    .line 1622
    if-eqz p1, :cond_7

    return-object v0

    .line 1623
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1624
    nop

    .line 1625
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    move v4, v3

    :cond_14
    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_70

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 1626
    invoke-direct {p0, v5}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1627
    iget-object v6, p0, Lcom/codearts/xhx/MainActivity;->signStats:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v6, v5}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1628
    if-eqz v6, :cond_30

    add-int/lit8 v3, v3, 0x1

    .line 1629
    :cond_30
    if-nez v6, :cond_33

    goto :goto_14

    .line 1630
    :cond_33
    iget-object v7, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    if-eqz v7, :cond_40

    iget-object v7, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_40

    goto :goto_14

    .line 1631
    :cond_40
    iget-wide v7, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-lez v7, :cond_14

    iget-wide v7, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    sub-long v7, v1, v7

    const-wide/32 v9, 0x927c0

    cmp-long v7, v7, v9

    if-lez v7, :cond_54

    goto :goto_14

    .line 1633
    :cond_54
    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1634
    if-eqz v7, :cond_67

    if-eq v7, v6, :cond_67

    iget-wide v7, v7, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    iget-wide v9, v6, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    cmp-long v7, v7, v9

    if-lez v7, :cond_67

    goto :goto_14

    .line 1635
    :cond_67
    invoke-static {v6, v1, v2}, Lcom/codearts/xhx/StatsRepository;->rebase(Lcom/codearts/xhx/StatsRepository$AccountStats;J)Z

    .line 1636
    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1637
    add-int/lit8 v4, v4, 0x1

    .line 1638
    goto :goto_14

    .line 1640
    :cond_70
    if-lez v3, :cond_92

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "feedStats seen="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " reused="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/StatsTrace;->log(Ljava/lang/String;)V

    .line 1641
    :cond_92
    return-object v0
.end method

.method private runCookieCheckin(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 12

    .line 2374
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$29;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity$29;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2383
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2384
    return-void
.end method

.method private runCookieCheckinInline(Ljava/lang/String;[Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 30

    .line 2388
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x1

    aget-object v4, v2, v3

    .line 2389
    const-string v5, "dumate"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 2391
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u767e\u5ea6\u642d\u5b50 cookie \u5206\u57df\uff1a"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-direct/range {p0 .. p1}, Lcom/codearts/xhx/MainActivity;->cookieHostSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2394
    :cond_2b
    const-string v6, "loomy"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "trae-cn"

    const-string v9, "teleagent"

    const-string v10, "huawei"

    const-string v11, "zhipu"

    const-string v12, "qoder"

    const-string v13, "astudio"

    if-eqz v7, :cond_44

    .line 2395
    invoke-static {v4}, Lcom/codearts/xhx/LoomyProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2396
    :cond_44
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f

    .line 2397
    invoke-static {v4}, Lcom/codearts/xhx/AStudioProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2398
    :cond_4f
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5a

    .line 2399
    invoke-static {v4}, Lcom/codearts/xhx/QoderProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2400
    :cond_5a
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_65

    .line 2401
    invoke-static {v4}, Lcom/codearts/xhx/ZhipuProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2402
    :cond_65
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_70

    .line 2403
    invoke-static {v4}, Lcom/codearts/xhx/HuaweiProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2404
    :cond_70
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7b

    .line 2405
    invoke-static {v4}, Lcom/codearts/xhx/TeleAgentProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2406
    :cond_7b
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_86

    .line 2407
    invoke-static {v4}, Lcom/codearts/xhx/TraeProvider;->checkin(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_9a

    .line 2409
    :cond_86
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->dumateConsoleCookie()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->dumateWebCookie()Ljava/lang/String;

    move-result-object v14

    .line 2410
    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v0, v15}, Lcom/codearts/xhx/MainActivity;->desktopCookieOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 2409
    invoke-static {v7, v14, v15}, Lcom/codearts/xhx/DumateProvider;->checkin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 2415
    :goto_9a
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v14, "already"

    const-string v15, "success"

    move/from16 v16, v3

    const-string v3, "invalid"

    const/16 v17, 0x0

    if-eqz v5, :cond_110

    aget-object v5, v7, v17

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_110

    aget-object v5, v7, v17

    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_110

    .line 2416
    aget-object v5, v7, v17

    move-object/from16 v18, v4

    aget-object v4, v7, v16

    move-object/from16 v19, v7

    const/4 v7, 0x0

    invoke-static {v5, v4, v7}, Lcom/codearts/xhx/LoginFailure;->isLoginFailure(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_cf

    .line 2417
    const-string v4, "\u767e\u5ea6\u642d\u5b50\u7f51\u9875\u515c\u5e95\u5df2\u8df3\u8fc7\uff08\u767b\u5f55\u5931\u6548\uff0c\u4e0d\u518d\u7b49\u5f85\u7f51\u9875\u7b7e\u5230\uff09"

    invoke-direct {v0, v4}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    goto :goto_114

    .line 2419
    :cond_cf
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->webDumateCheckin()[Ljava/lang/String;

    move-result-object v4

    .line 2420
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u767e\u5ea6\u642d\u5b50\u7f51\u9875\u515c\u5e95: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v7, v4, v16

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2421
    aget-object v5, v4, v17

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10e

    aget-object v5, v4, v17

    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_fc

    goto :goto_10e

    .line 2422
    :cond_fc
    aget-object v5, v4, v17

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_114

    const/4 v5, 0x2

    new-array v7, v5, [Ljava/lang/String;

    aput-object v3, v7, v17

    aget-object v4, v4, v16

    aput-object v4, v7, v16

    goto :goto_116

    .line 2421
    :cond_10e
    :goto_10e
    move-object v7, v4

    goto :goto_116

    .line 2415
    :cond_110
    move-object/from16 v18, v4

    move-object/from16 v19, v7

    .line 2425
    :cond_114
    :goto_114
    move-object/from16 v7, v19

    :goto_116
    aget-object v4, v7, v17

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_121

    const-string v4, "fail"

    goto :goto_123

    :cond_121
    aget-object v4, v7, v17

    :goto_123
    move-object/from16 v21, v4

    .line 2426
    aget-object v4, v7, v17

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17f

    .line 2427
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v7

    const-string v7, "done_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "status_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 2428
    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_181

    .line 2426
    :cond_17f
    move-object/from16 v19, v7

    .line 2430
    :goto_181
    nop

    .line 2431
    aget-object v2, v19, v17

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_198

    aget-object v2, v19, v17

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_193

    goto :goto_198

    :cond_193
    const/4 v2, -0x1

    move/from16 v23, v2

    goto/16 :goto_1f9

    .line 2432
    :cond_198
    :goto_198
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a5

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/LoomyProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2433
    :cond_1a5
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/AStudioProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2434
    :cond_1b2
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1bf

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/QoderProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2435
    :cond_1bf
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1cc

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/ZhipuProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2437
    :cond_1cc
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d9

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/HuaweiProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2438
    :cond_1d9
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e6

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/TeleAgentProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2439
    :cond_1e6
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f3

    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/TraeProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    goto :goto_1f9

    .line 2440
    :cond_1f3
    invoke-static/range {v18 .. v18}, Lcom/codearts/xhx/DumateProvider;->balance(Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    .line 2442
    :goto_1f9
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_202

    const-string v2, "Qoder"

    goto :goto_228

    .line 2443
    :cond_202
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20b

    const-string v2, "\u667a\u8c31\u6e05\u8a00"

    goto :goto_228

    .line 2444
    :cond_20b
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_214

    const-string v2, "\u534e\u4e3a\u7801\u9053"

    goto :goto_228

    .line 2445
    :cond_214
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21d

    const-string v2, "TeleAgent"

    goto :goto_228

    .line 2446
    :cond_21d
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_226

    const-string v2, "Trae CN"

    goto :goto_228

    :cond_226
    const-string v2, "\u767e\u5ea6\u642d\u5b50"

    .line 2447
    :goto_228
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_230

    const-string v2, "\u8baf\u98de Loomy"

    .line 2448
    :cond_230
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_238

    const-string v2, "\u8baf\u98de AStudio"

    .line 2450
    :cond_238
    aget-object v1, v19, v16

    .line 2451
    aget-object v4, v19, v17

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\uff09"

    if-eqz v3, :cond_262

    .line 2452
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u767b\u5f55\u5df2\u5931\u6548\uff08"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, v19, v16

    invoke-static {v3}, Lcom/codearts/xhx/LoginFailure;->reason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_28f

    .line 2453
    :cond_262
    aget-object v3, v19, v17

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28f

    aget-object v3, v19, v17

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28f

    .line 2454
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7b7e\u5230\u5931\u8d25\uff08"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, v19, v16

    invoke-static {v3}, Lcom/codearts/xhx/LoginFailure;->reason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2456
    :cond_28f
    :goto_28f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u7b7e\u5230\u7ed3\u679c\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, v19, v17

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V

    .line 2457
    const/16 v22, -0x1

    move/from16 v20, p3

    move-object/from16 v19, p4

    move-object/from16 v24, v1

    invoke-interface/range {v19 .. v24}, Lcom/codearts/xhx/SignProviders$Callback;->complete(ILjava/lang/String;IILjava/lang/String;)V

    .line 2458
    return-void
.end method

.method private runMiniMaxCheckin([Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 11

    .line 2464
    const/4 v0, 0x1

    aget-object v4, p1, v0

    .line 2465
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$30;

    move-object v2, p0

    move-object v3, p1

    move v6, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity$30;-><init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Callback;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2476
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2477
    return-void
.end method

.method private fixTeleAgentAccounts()V
    .registers 8

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "teleagent"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :loop

    const/4 v3, 0x1

    aget-object v3, v2, v3

    invoke-static {v3}, Lcom/codearts/xhx/TeleAgentProvider;->accountIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :loop

    const/4 v4, 0x2

    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :alias

    aput-object v3, v2, v4

    const/4 v1, 0x1

    :alias
    const/4 v4, 0x3

    aget-object v4, v2, v4

    const-string v5, "teleagent"

    invoke-static {v5, v3, v4}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :loop

    aput-object v3, v2, v4

    const/4 v1, 0x1

    goto :loop

    :done
    if-eqz v1, :ret

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    :ret
    return-void
.end method

.method private saveAccounts()V
    .registers 8

    .line 658
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 659
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 661
    :try_start_17
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 662
    const/4 v4, 0x0

    aget-object v5, v2, v4
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1f} :catch_63

    const-string v6, ""

    if-nez v5, :cond_25

    move-object v4, v6

    goto :goto_27

    :cond_25
    :try_start_25
    aget-object v4, v2, v4

    :goto_27
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 663
    const/4 v4, 0x1

    aget-object v5, v2, v4

    if-nez v5, :cond_31

    move-object v4, v6

    goto :goto_33

    :cond_31
    aget-object v4, v2, v4

    :goto_33
    invoke-static {v4}, Lcom/codearts/xhx/CredVault;->encrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 664
    const/4 v4, 0x2

    aget-object v5, v2, v4

    if-nez v5, :cond_41

    move-object v4, v6

    goto :goto_43

    :cond_41
    aget-object v4, v2, v4

    :goto_43
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 665
    const/4 v4, 0x3

    aget-object v5, v2, v4

    if-nez v5, :cond_4c

    goto :goto_4e

    :cond_4c
    aget-object v6, v2, v4

    :goto_4e
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 666
    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 667
    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 668
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_62} :catch_63

    goto :goto_64

    .line 669
    :catch_63
    move-exception v2

    :goto_64
    nop

    .line 670
    goto :goto_b

    .line 671
    :cond_66
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "accts"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "stats_cache"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 672
    return-void
.end method

.method private saveCookieAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 2768
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$40;

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity$40;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2807
    return-void
.end method

.method private saveStatsSnapshot(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;)V"
        }
    .end annotation

    .line 1645
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/codearts/xhx/MainActivity;->saveStatsSnapshot(Ljava/util/List;I)V

    .line 1646
    return-void
.end method

.method private saveStatsSnapshot(Ljava/util/List;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;I)V"
        }
    .end annotation

    .line 1654
    nop

    .line 1655
    if-nez p1, :cond_4

    return-void

    .line 1657
    :cond_4
    :try_start_4
    sget-object v0, Lcom/codearts/xhx/MainActivity;->STATS_CACHE_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_ba

    .line 1659
    if-gez p2, :cond_e

    .line 1660
    :try_start_9
    invoke-static {p1}, Lcom/codearts/xhx/StatsRepository;->cacheJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    goto :goto_63

    .line 1663
    :cond_e
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 1664
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/codearts/xhx/StatsRepository$AccountStats;

    iget-object v2, v2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 1665
    :cond_29
    nop

    .line 1666
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "stats_accounts"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/codearts/xhx/StatsRepository;->readCache(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1667
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1669
    if-eqz v1, :cond_5f

    .line 1670
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1671
    if-eqz v3, :cond_5e

    iget-object v4, v3, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5e

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1672
    :cond_5e
    goto :goto_45

    .line 1674
    :cond_5f
    invoke-static {v2}, Lcom/codearts/xhx/StatsRepository;->cacheJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    .line 1676
    :goto_63
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1677
    const-string v2, "stats_accounts"

    invoke-interface {v1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v2, "stats_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {p2, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1678
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_b2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1679
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "statsAt_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_aa

    iget-wide v3, p2, Lcom/codearts/xhx/StatsRepository$AccountStats;->fetchedAt:J

    goto :goto_ae

    :cond_aa
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :goto_ae
    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1680
    goto :goto_7e

    .line 1681
    :cond_b2
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1682
    monitor-exit v0

    goto :goto_bb

    :catchall_b7
    move-exception p1

    monitor-exit v0
    :try_end_b9
    .catchall {:try_start_9 .. :try_end_b9} :catchall_b7

    :try_start_b9
    throw p1
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_b9 .. :try_end_ba} :catch_ba

    .line 1683
    :catch_ba
    move-exception p1

    :goto_bb
    nop

    .line 1684
    return-void
.end method

.method private scheduleCaptcha(IJ)V
    .registers 6

    .line 3473
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$55;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$55;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3476
    return-void
.end method

.method private setManualAbnormal(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 7

    .line 930
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manual_bad_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 931
    return-void
.end method

.method private static shortReason(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 531
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 532
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 533
    const v0, 0xff1a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 534
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 535
    if-gez v0, :cond_1a

    move v0, v1

    goto :goto_21

    :cond_1a
    if-gez v1, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 536
    :goto_21
    const/4 v1, 0x1

    if-lez v0, :cond_39

    const/16 v2, 0x8

    if-gt v0, v2, :cond_39

    const/16 v2, 0x20

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_39

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 537
    :cond_39
    const-string v0, "\u767b\u5f55\u5df2\u5931\u6548"

    const-string v2, "\u7b7e\u5230\u5931\u8d25"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_43
    const-string v4, "\uff09"

    const-string v5, "\uff08"

    const/4 v6, 0x2

    if-ge v3, v6, :cond_80

    aget-object v7, v0, v3

    .line 538
    invoke-virtual {p0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7d

    .line 539
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 540
    invoke-virtual {v7, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7d

    invoke-virtual {v7, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7d

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_7d

    .line 541
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v1

    invoke-virtual {v7, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 537
    :cond_7d
    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    .line 545
    :cond_80
    const-string v0, " "

    invoke-virtual {p0, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 546
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_b3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 547
    :cond_b3
    return-object p0
.end method

.method private showLoginLayer(Z)V
    .registers 4

    .line 2086
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 2087
    :cond_5
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2088
    if-eqz p1, :cond_35

    .line 2090
    const/4 p1, -0x1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget p1, p0, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    const/16 v1, 0x2c

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2091
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2092
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->bringToFront()V

    .line 2093
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2094
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    goto :goto_57

    .line 2096
    :cond_35
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget p1, p0, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2097
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2098
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2099
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->bringToFront()V

    .line 2101
    :goto_57
    return-void
.end method

.method private showMiniMaxCode(Lorg/json/JSONObject;)V
    .registers 5

    .line 2557
    const-string v0, "userCode"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2558
    const-string v2, "verifyUrl"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2559
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->copyText(Ljava/lang/String;)V

    .line 2561
    :cond_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.XHXUI&&XHXUI.onDeviceCode&&XHXUI.onDeviceCode("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2562
    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2561
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 2563
    const-string p1, "\u8bbe\u5907\u7801\u5df2\u751f\u6210\uff0c\u94fe\u63a5\u5df2\u590d\u5236"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2564
    return-void
.end method

.method private static sourceOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 2693
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "\u7f51\u9875\u767b\u5f55"

    if-eqz v0, :cond_b

    return-object v1

    .line 2694
    :cond_b
    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    return-object v1

    .line 2695
    :cond_14
    const-string v0, "qoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string p0, "\u7c98\u8d34\u51ed\u636e"

    return-object p0

    .line 2696
    :cond_1f
    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    return-object v1

    .line 2697
    :cond_28
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    return-object v1

    .line 2698
    :cond_31
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    return-object v1

    .line 2699
    :cond_3a
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_43

    return-object v1

    .line 2700
    :cond_43
    return-object v1
.end method

.method private sourceOf([Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 917
    array-length v0, p1

    const/4 v1, 0x5

    if-le v0, v1, :cond_13

    aget-object v0, p1, v1

    if-eqz v0, :cond_13

    aget-object v0, p1, v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    aget-object p1, p1, v1

    goto :goto_15

    :cond_13
    const-string p1, "\u5b98\u7f51\u767b\u5f55"

    :goto_15
    return-object p1
.end method

.method private startAll()V
    .registers 2

    .line 3223
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->startAll(Z)V

    return-void
.end method

.method private startAll(Z)V
    .registers 16

    .line 3230
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 3231
    :cond_5
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-eqz v0, :cond_f

    const-string p1, "\u7b7e\u5230\u8fdb\u884c\u4e2d\uff0c\u8bf7\u7a0d\u5019"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 3232
    :cond_f
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string p1, "\u8fd8\u6ca1\u6709\u8d26\u53f7\uff0c\u5148\u767b\u5f55\u6dfb\u52a0"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 3233
    :cond_1d
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 3234
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v0

    .line 3235
    nop

    .line 3236
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 3237
    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :goto_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_113

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 3238
    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/codearts/xhx/MainActivity;->runProvider:Ljava/lang/String;

    if-eqz v8, :provider_filter_done

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :provider_filter_done

    iget-object v8, p0, Lcom/codearts/xhx/MainActivity;->runProvider:Ljava/lang/String;

    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :provider_filter_done

    goto/16 :goto_33

    :provider_filter_done
    # 模块被停用时完全不参与签到（不是隐藏）
    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->isOff([Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :provider_off_skip

    goto/16 :goto_33

    :provider_off_skip
    .line 3239
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "pause_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_61

    goto :goto_33

    .line 3240
    :cond_61
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "done_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_89

    goto :goto_33

    .line 3241
    :cond_89
    if-eqz p1, :cond_ea

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "loginfail_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_ea

    .line 3242
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "loginfailset_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-wide/16 v9, 0x0

    invoke-interface {v8, v7, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    sub-long v7, v1, v7

    const-wide/32 v9, 0x1b7740

    cmp-long v7, v7, v9

    if-gtz v7, :cond_ea

    .line 3243
    add-int/lit8 v5, v5, 0x1

    .line 3244
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u81ea\u52a8\u7b7e\u5230\u8df3\u8fc7\uff0830 \u5206\u949f\u5185\u5df2\u786e\u8ba4\u767b\u5f55\u5931\u6548\uff09\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v6, v6, v4

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->Lx(Ljava/lang/String;)V

    .line 3245
    goto/16 :goto_33

    .line 3247
    :cond_ea
    iget-object v7, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    aget-object v8, v6, v4

    const/4 v9, 0x1

    aget-object v9, v6, v9

    const/4 v10, 0x2

    aget-object v10, v6, v10

    const/4 v11, 0x3

    aget-object v12, v6, v11

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_100

    aget-object v11, v6, v4

    goto :goto_102

    :cond_100
    aget-object v11, v6, v11

    :goto_102
    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {p0, v6}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    filled-new-array/range {v8 .. v13}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3248
    goto/16 :goto_33

    .line 3249
    :cond_113
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_161

    .line 3250
    if-lez v5, :cond_156

    .line 3251
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u4eca\u65e5\u7b7e\u5230\u5df2\u5904\u7406\u5b8c\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a\u8d26\u53f7\u767b\u5f55\u5931\u6548\uff0c30 \u5206\u949f\u5185\u4e0d\u518d\u81ea\u52a8\u91cd\u8bd5"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3252
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u4eca\u65e5\u5df2\u5b8c\u6210\uff1b"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a\u8d26\u53f7\u5f85\u8865\u767b\u5f55"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    goto :goto_160

    .line 3254
    :cond_156
    const-string p1, "\u8d26\u53f7\u72b6\u6001\u6b63\u5728\u5237\u65b0\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3255
    const-string p1, "\u6ca1\u6709\u5f85\u7b7e\u5230\u8d26\u53f7"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 3257
    :goto_160
    return-void

    .line 3259
    :cond_161
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->beginRun()V

    .line 3260
    return-void
.end method

.method private startBackupExport()V
    .registers 4

    .line 3899
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->backupJson()Ljava/lang/String;

    move-result-object v0

    .line 3900
    if-nez v0, :cond_c

    const-string v0, "\u751f\u6210\u5907\u4efd\u5931\u8d25"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 3901
    :cond_c
    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    .line 3902
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3903
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 3904
    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3905
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b7e\u5c7f-\u8d26\u53f7\u5907\u4efd-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3907
    const/16 v1, 0x1c85

    :try_start_43
    invoke-virtual {p0, v0, v1}, Lcom/codearts/xhx/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_46} :catch_47

    .line 3911
    goto :goto_50

    .line 3908
    :catch_47
    move-exception v0

    .line 3909
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    .line 3910
    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u6587\u4ef6\u4fdd\u5b58\u5668"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 3912
    :goto_50
    return-void
.end method

.method private startBackupImport()V
    .registers 3

    .line 3915
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3916
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 3917
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3919
    const/16 v1, 0x1c86

    :try_start_13
    invoke-virtual {p0, v0, v1}, Lcom/codearts/xhx/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_16} :catch_17

    .line 3922
    goto :goto_1d

    .line 3920
    :catch_17
    move-exception v0

    .line 3921
    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 3923
    :goto_1d
    return-void
.end method

.method private startLogin()V
    .registers 2

    .line 2103
    const-string v0, "xhx"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->startLogin(Ljava/lang/String;)V

    return-void
.end method

.method private startLogin(Ljava/lang/String;)V
    .registers 3

    const-string v0, "qoder"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :qoder_not

    const-string v0, "https://qoder.com/"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :qoder_not
    .line 2239
    const-string v0, "workbuddy"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 2240
    const-string p1, "WorkBuddy \u8bf7\u7528\u300c\u751f\u6210\u767b\u5f55\u94fe\u63a5\u300d"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2241
    return-void

    .line 2243
    :cond_e
    const-string v0, "trae-cn"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 2244
    const-string v0, "https://www.trae.cn/login"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2245
    return-void

    .line 2247
    :cond_1c
    const-string v0, "huawei"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 2248
    const-string v0, "https://devcloud.cn-north-4.huaweicloud.com/chat/home"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2249
    return-void

    .line 2251
    :cond_2a
    const-string v0, "dumate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 2254
    const-string v0, "https://dumate.baidu.com/"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2255
    return-void

    .line 2257
    :cond_38
    const-string v0, "loomy"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 2258
    const-string v0, "https://loomy.xunfei.cn/login"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2259
    return-void

    .line 2261
    :cond_46
    const-string v0, "astudio"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 2262
    const-string v0, "https://agent.xfyun.cn/overview/"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2263
    return-void

    .line 2265
    :cond_54
    const-string v0, "zhipu"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 2266
    const-string v0, "https://chatglm.cn/main/alltoolsdetail"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2267
    return-void

    .line 2269
    :cond_62
    const-string v0, "teleagent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 2271
    const-string v0, "https://agent.teleai.com.cn/teleagent"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2272
    return-void

    .line 2274
    :cond_70
    const-string v0, "minimax"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 2275
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->startMiniMaxLogin()V

    .line 2276
    return-void

    .line 2278
    :cond_7c
    const-string v0, "https://xiaohuanxiong.com/login"

    invoke-direct {p0, v0, p1}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    .line 2279
    return-void
.end method

.method private startLoginAt(Ljava/lang/String;)V
    .registers 3

    .line 2566
    const-string v0, "xhx"

    invoke-direct {p0, p1, v0}, Lcom/codearts/xhx/MainActivity;->startLoginAt(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private startLoginAt(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 2569
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-nez v0, :cond_60

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-eqz v0, :cond_9

    goto :goto_60

    .line 2573
    :cond_9
    iput-object p2, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    .line 2574
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    .line 2575
    const/4 v1, 0x0

    iput v1, p0, Lcom/codearts/xhx/MainActivity;->dumateSeedStep:I

    .line 2576
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/codearts/xhx/MainActivity;->lastLoginCaptureAt:J

    .line 2577
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->recreateWebView()V

    .line 2578
    invoke-direct {p0, p2}, Lcom/codearts/xhx/MainActivity;->applyLoginWebSettings(Ljava/lang/String;)V

    .line 2579
    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->showLoginLayer(Z)V

    .line 2580
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    .line 2581
    invoke-virtual {v1, v0}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 2584
    const-string v0, "dumate"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_33

    .line 2585
    const/4 p2, 0x0

    :try_start_2e
    invoke-virtual {v1, p2}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception p2

    .line 2587
    :cond_33
    :goto_33
    invoke-virtual {v1}, Landroid/webkit/CookieManager;->flush()V

    .line 2588
    invoke-static {}, Landroid/webkit/WebStorage;->getInstance()Landroid/webkit/WebStorage;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebStorage;->deleteAllData()V

    .line 2589
    const-string p2, "\u6253\u5f00\u767b\u5f55\u9875\uff1a\u8bf7\u5b8c\u6210\u624b\u673a\u53f7 + \u9a8c\u8bc1\u7801"

    invoke-direct {p0, p2}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2590
    const-string p2, "window.XHXUI&&XHXUI.onLogin&&XHXUI.onLogin(true)"

    invoke-direct {p0, p2}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 2591
    iget-object p2, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$32;

    invoke-direct {v0, p0, p1}, Lcom/codearts/xhx/MainActivity$32;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2594
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/codearts/xhx/MainActivity$33;

    invoke-direct {p2, p0}, Lcom/codearts/xhx/MainActivity$33;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-wide/16 v0, 0xa28

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2597
    return-void

    .line 2570
    :cond_60
    :goto_60
    iget-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-nez p1, :cond_69

    const-string p1, "\u6b63\u5728\u7b7e\u5230\u4e2d\uff0c\u5b8c\u6210\u540e\u518d\u6dfb\u52a0\u8d26\u53f7"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2571
    :cond_69
    return-void
.end method

.method private startMiniMaxLogin()V
    .registers 4

    .line 2487
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->endLogin()V

    .line 2488
    :cond_7
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-eqz v0, :cond_11

    const-string v0, "\u8bf7\u5148\u5b8c\u6210\u5f53\u524d\u64cd\u4f5c"

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 2489
    :cond_11
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    .line 2490
    const-string v0, "minimax"

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->loginProvider:Ljava/lang/String;

    .line 2491
    invoke-static {}, Lcom/codearts/xhx/MiniMaxProvider;->pkceVerifier()Ljava/lang/String;

    move-result-object v0

    .line 2492
    const-string v1, "\u6b63\u5728\u751f\u6210\u8bbe\u5907\u7801\u2026"

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 2493
    const-string v1, "MiniMax \u767b\u5f55\u5f00\u59cb"

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2494
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/codearts/xhx/MainActivity$31;

    invoke-direct {v2, p0, v0}, Lcom/codearts/xhx/MainActivity$31;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2553
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2554
    return-void
.end method

.method private startOAuth(Ljava/lang/String;)V
    .registers 4

    .line 2110
    const-string v0, "workbuddy"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    const-string p1, "\u8be5\u6a21\u5757\u6682\u4e0d\u652f\u6301\u94fe\u63a5\u767b\u5f55"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 2111
    :cond_e
    iget-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-eqz p1, :cond_18

    const-string p1, "\u6b63\u5728\u7b7e\u5230\u4e2d\uff0c\u5b8c\u6210\u540e\u518d\u6dfb\u52a0\u8d26\u53f7"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 2112
    :cond_18
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->oauthBusy:Z

    .line 2113
    const-string v0, ""

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->oauthStateValue:Ljava/lang/String;

    .line 2114
    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->oauthUrlValue:Ljava/lang/String;

    .line 2115
    iget v0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/codearts/xhx/MainActivity;->oauthGeneration:I

    .line 2116
    const-string p1, "OAuth\uff1a\u6b63\u5728\u7533\u8bf7\u767b\u5f55\u94fe\u63a5\u2026"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 2117
    const-string p1, "window.XHXUI&&XHXUI.onOAuth&&XHXUI.onOAuth(\'starting\',\'\',\'\')"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 2118
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$23;

    invoke-direct {v1, p0, v0}, Lcom/codearts/xhx/MainActivity$23;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2142
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 2143
    return-void
.end method

.method public final startModule(Ljava/lang/String;)V
    .registers 3

    if-nez p1, :provider_ready

    const-string p1, ""

    :provider_ready
    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->runProvider:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->startAll(Z)V

    const-string v0, ""

    iput-object v0, p0, Lcom/codearts/xhx/MainActivity;->runProvider:Ljava/lang/String;

    return-void
.end method

.method private startOne(Ljava/lang/String;)V
    .registers 10

    .line 3263
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 3264
    if-nez p1, :cond_c

    const-string p1, "\u8d26\u53f7\u4e0d\u5b58\u5728"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 3265
    :cond_c
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-eqz v0, :cond_16

    const-string p1, "\u7b7e\u5230\u8fdb\u884c\u4e2d\uff0c\u8bf7\u7a0d\u5019"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 3266
    :cond_16
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "done_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :start_one_not_done

    const-string p1, "\u4eca\u65e5\u5df2\u7b7e\u5230\uff0c\u65e0\u9700\u91cd\u590d\u7b7e\u5230"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    :start_one_not_done
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-eqz v0, :cond_1d

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->endLogin()V

    .line 3267
    :cond_1d
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 3268
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->queue:Ljava/util/ArrayList;

    const/4 v1, 0x0

    aget-object v2, p1, v1

    const/4 v3, 0x1

    aget-object v3, p1, v3

    const/4 v4, 0x2

    aget-object v4, p1, v4

    const/4 v5, 0x3

    aget-object v6, p1, v5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_39

    aget-object v1, p1, v1

    goto :goto_3b

    :cond_39
    aget-object v1, p1, v5

    :goto_3b
    move-object v5, v1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->sourceOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3269
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->beginRun()V

    .line 3270
    return-void
.end method

.method private startWatchdog(I)V
    .registers 6

    .line 3380
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/codearts/xhx/MainActivity$51;

    invoke-direct {v1, p0, p1}, Lcom/codearts/xhx/MainActivity$51;-><init>(Lcom/codearts/xhx/MainActivity;I)V

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3383
    return-void
.end method

.method private statsJson()Ljava/lang/String;
    .registers 2

    .line 1732
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->statsSnapshot:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->statsJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private statsJson(Ljava/util/List;)Ljava/lang/String;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/codearts/xhx/StatsRepository$AccountStats;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1736
    move-object/from16 v1, p0

    const-string v0, "key"

    const-string v2, "alias"

    :try_start_6
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1737
    const-string v4, "loading"

    iget-boolean v5, v1, Lcom/codearts/xhx/MainActivity;->statsLoading:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1738
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 1739
    nop

    .line 1740
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1d} :catch_18b

    .line 1741
    const-string v6, "totalUsage"

    const-string v7, "expiry7d"

    const-string v8, "expiry3d"

    const-string v9, "expiry24h"

    const-wide/16 v10, 0x0

    if-eqz p1, :cond_137

    .line 1742
    :try_start_29
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move-wide v13, v10

    move-wide v15, v13

    move-wide/from16 v17, v15

    :goto_31
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_12e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-wide/from16 v20, v10

    move-object/from16 v10, v19

    check-cast v10, Lcom/codearts/xhx/StatsRepository$AccountStats;

    .line 1743
    move-object/from16 v19, v12

    iget-wide v11, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    add-long v11, v20, v11

    move-wide/from16 v20, v11

    iget-wide v11, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    add-long/2addr v13, v11

    iget-wide v11, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    add-long/2addr v15, v11

    iget-wide v11, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    add-long v17, v17, v11

    .line 1744
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 1745
    iget-object v12, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->alias:Ljava/lang/String;

    invoke-virtual {v11, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1746
    iget-object v12, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->key:Ljava/lang/String;

    invoke-virtual {v11, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1747
    const-string v12, "providerId"

    move-wide/from16 v22, v13

    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->providerId:Ljava/lang/String;

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1748
    const-string v12, "source"

    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->source:Ljava/lang/String;

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1749
    iget-wide v12, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->totalUsage:J

    invoke-virtual {v11, v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1750
    const-string v12, "usageCount"

    iget v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->usageCount:I

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1751
    iget-wide v12, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry24h:J

    invoke-virtual {v11, v9, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1752
    iget-wide v12, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry3d:J

    invoke-virtual {v11, v8, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1753
    iget-wide v12, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiry7d:J

    invoke-virtual {v11, v7, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1754
    const-string v12, "error"

    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    if-nez v13, :cond_96

    const-string v13, ""

    goto :goto_98

    :cond_96
    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->error:Ljava/lang/String;

    :goto_98
    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1755
    const-string v12, "manualAbnormal"

    iget-boolean v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->manualAbnormal:Z

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1756
    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12}, Lorg/json/JSONArray;-><init>()V

    .line 1757
    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->dailyUsage:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_ad
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_dc

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/codearts/xhx/StatsRepository$DailyUsage;

    .line 1758
    move-object/from16 v24, v13

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 1759
    move-wide/from16 v25, v15

    const-string v15, "date"

    move-object/from16 v27, v6

    iget-object v6, v14, Lcom/codearts/xhx/StatsRepository$DailyUsage;->date:Ljava/lang/String;

    invoke-virtual {v13, v15, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1760
    const-string v6, "usage"

    iget-wide v14, v14, Lcom/codearts/xhx/StatsRepository$DailyUsage;->usage:J

    invoke-virtual {v13, v6, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1761
    invoke-virtual {v12, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1762
    move-object/from16 v13, v24

    move-wide/from16 v15, v25

    move-object/from16 v6, v27

    goto :goto_ad

    .line 1763
    :cond_dc
    move-object/from16 v27, v6

    move-wide/from16 v25, v15

    const-string v6, "daily"

    invoke-virtual {v11, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1764
    iget-object v6, v10, Lcom/codearts/xhx/StatsRepository$AccountStats;->expiryItems:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_eb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_11f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/codearts/xhx/StatsRepository$ExpiryItem;

    .line 1765
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 1766
    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->alias:Ljava/lang/String;

    invoke-virtual {v12, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1767
    iget-object v13, v10, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->account:Ljava/lang/String;

    invoke-virtual {v12, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1768
    const-string v13, "quantity"

    iget-wide v14, v10, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->quantity:J

    invoke-virtual {v12, v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1769
    const-string v13, "expireAt"

    iget-object v14, v10, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->expireAt:Ljava/lang/String;

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1770
    const-string v13, "eventName"

    iget-object v10, v10, Lcom/codearts/xhx/StatsRepository$ExpiryItem;->eventName:Ljava/lang/String;

    invoke-virtual {v12, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1771
    invoke-virtual {v5, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1772
    goto :goto_eb

    .line 1773
    :cond_11f
    invoke-virtual {v4, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1774
    move-object/from16 v12, v19

    move-wide/from16 v10, v20

    move-wide/from16 v13, v22

    move-wide/from16 v15, v25

    move-object/from16 v6, v27

    goto/16 :goto_31

    .line 1742
    :cond_12e
    move-object/from16 v27, v6

    move-wide/from16 v20, v10

    move-object v0, v5

    move-wide v5, v15

    move-wide/from16 v28, v17

    goto :goto_13e

    .line 1741
    :cond_137
    move-object/from16 v27, v6

    move-object v0, v5

    move-wide v5, v10

    move-wide v13, v5

    move-wide/from16 v28, v13

    .line 1776
    :goto_13e
    const-string v2, "accounts"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1777
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1778
    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v12

    .line 1779
    if-nez p1, :cond_153

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    :cond_153
    invoke-direct {v1, v4, v12}, Lcom/codearts/xhx/MainActivity;->todayInOut(Lorg/json/JSONArray;Ljava/lang/String;)[J

    move-result-object v4

    .line 1780
    const/4 v12, 0x0

    move-object v15, v0

    aget-wide v0, v4, v12

    const/4 v12, 0x1

    move-object/from16 v16, v3

    aget-wide v3, v4, v12

    .line 1781
    invoke-virtual {v2, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v2, v8, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v2, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-object/from16 v5, v27

    move-wide/from16 v10, v28

    invoke-virtual {v2, v5, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "todayEarn"

    invoke-virtual {v2, v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "todayUse"

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1782
    const-string v0, "totals"

    move-object/from16 v1, v16

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1783
    const-string v0, "expiryItems"

    invoke-virtual {v1, v0, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1784
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18a
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_18a} :catch_18b

    return-object v0

    .line 1785
    :catch_18b
    move-exception v0

    .line 1786
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"error\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private statusBarH()I
    .registers 5

    .line 357
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 358
    if-lez v0, :cond_19

    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1f

    :cond_19
    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v0

    :goto_1f
    return v0
.end method

.method private static statusOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 2682
    const-string v0, "loomy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p1}, Lcom/codearts/xhx/LoomyProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2683
    :cond_d
    const-string v0, "astudio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/codearts/xhx/AStudioProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2684
    :cond_1a
    const-string v0, "qoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2685
    :cond_27
    const-string v0, "zhipu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2686
    :cond_34
    const-string v0, "huawei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-static {p1}, Lcom/codearts/xhx/HuaweiProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2687
    :cond_41
    const-string v0, "trae-cn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-static {p1}, Lcom/codearts/xhx/TraeProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2688
    :cond_4e
    const-string v0, "teleagent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5b

    invoke-static {p1}, Lcom/codearts/xhx/TeleAgentProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2689
    :cond_5b
    invoke-static {p1}, Lcom/codearts/xhx/DumateProvider;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private tapCaptcha(Landroid/webkit/WebView;)V
    .registers 16

    .line 3651
    :try_start_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->requestFocus()Z

    .line 3652
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 3653
    new-instance v0, Landroid/view/KeyEvent;

    const/16 v6, 0x17

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-wide v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 3654
    new-instance v0, Landroid/view/KeyEvent;

    const-wide/16 v3, 0x3c

    add-long/2addr v3, v1

    const/16 v6, 0x17

    const/4 v7, 0x0

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 3655
    new-instance v3, Landroid/view/KeyEvent;

    const-wide/16 v4, 0x78

    add-long/2addr v4, v1

    const/16 v9, 0x42

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-wide v6, v4

    invoke-direct/range {v3 .. v10}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 3656
    new-instance v6, Landroid/view/KeyEvent;

    const-wide/16 v7, 0xb4

    add-long v9, v1, v7

    const/16 v12, 0x42

    const/4 v13, 0x0

    const/4 v11, 0x1

    move-wide v7, v4

    invoke-direct/range {v6 .. v13}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {p1, v6}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_44} :catch_45

    .line 3657
    goto :goto_5d

    :catch_45
    move-exception v0

    move-object p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u70b9\u51fb\u9a8c\u8bc1\u51fa\u9519 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 3658
    :goto_5d
    return-void
.end method

.method private toastUi(Ljava/lang/String;)V
    .registers 4

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.XHXUI&&XHXUI.toast&&XHXUI.toast("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_f

    const-string p1, ""

    :cond_f
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->js(Ljava/lang/String;)V

    .line 588
    return-void
.end method

.method private today()Ljava/lang/String;
    .registers 4

    .line 3785
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private todayInOut(Lorg/json/JSONArray;Ljava/lang/String;)[J
    .registers 24

    .line 1693
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1694
    const/4 v2, 0x0

    move v3, v2

    :goto_9
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, ""

    const-wide/16 v6, 0x0

    if-ge v3, v4, :cond_32

    .line 1695
    move-object/from16 v4, p1

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1696
    if-nez v8, :cond_1c

    goto :goto_2f

    .line 1697
    :cond_1c
    const-string v9, "key"

    invoke-virtual {v8, v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "todayIn"

    invoke-virtual {v8, v9, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1694
    :goto_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1699
    :cond_32
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1700
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v8, "hist"

    invoke-interface {v4, v8, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1701
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, -0x1

    const/4 v11, 0x1

    if-nez v5, :cond_c9

    .line 1702
    const-string v5, "\\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v12, v2

    :goto_53
    if-ge v12, v5, :cond_c4

    aget-object v13, v4, v12

    .line 1703
    const-string v14, "\\|"

    invoke-virtual {v13, v14, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v13

    .line 1704
    array-length v14, v13

    const/4 v15, 0x5

    if-lt v14, v15, :cond_b7

    aget-object v14, v13, v2

    move-object/from16 v15, p2

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_70

    move/from16 v16, v2

    move-wide/from16 v19, v6

    goto :goto_bd

    .line 1705
    :cond_70
    const-string v14, "success"

    move/from16 v16, v2

    aget-object v2, v13, v9

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7f

    move-wide/from16 v19, v6

    goto :goto_bd

    .line 1706
    :cond_7f
    aget-object v2, v13, v8

    invoke-direct {v0, v2}, Lcom/codearts/xhx/MainActivity;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v14, 0x4

    aget-object v14, v13, v14

    invoke-direct {v0, v14}, Lcom/codearts/xhx/MainActivity;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 1707
    if-ltz v2, :cond_b4

    if-ltz v14, :cond_b4

    if-gt v14, v2, :cond_95

    move-wide/from16 v19, v6

    goto :goto_bd

    .line 1708
    :cond_95
    aget-object v13, v13, v11

    .line 1709
    invoke-virtual {v3, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Long;

    .line 1710
    if-nez v17, :cond_a2

    move-wide/from16 v17, v6

    goto :goto_a6

    :cond_a2
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    :goto_a6
    sub-int/2addr v14, v2

    move-wide/from16 v19, v6

    int-to-long v6, v14

    add-long v17, v17, v6

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v3, v13, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_bd

    .line 1707
    :cond_b4
    move-wide/from16 v19, v6

    goto :goto_bd

    .line 1704
    :cond_b7
    move-object/from16 v15, p2

    move/from16 v16, v2

    move-wide/from16 v19, v6

    .line 1702
    :goto_bd
    add-int/lit8 v12, v12, 0x1

    move/from16 v2, v16

    move-wide/from16 v6, v19

    goto :goto_53

    :cond_c4
    move/from16 v16, v2

    move-wide/from16 v19, v6

    goto :goto_cd

    .line 1701
    :cond_c9
    move/from16 v16, v2

    move-wide/from16 v19, v6

    .line 1713
    :goto_cd
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1714
    iget-object v4, v0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ee

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    aget-object v6, v5, v16

    invoke-direct {v0, v5}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d8

    .line 1715
    :cond_ee
    nop

    .line 1716
    iget-object v2, v0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-wide/from16 v4, v19

    move-wide v6, v4

    :goto_f8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_18c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/String;

    .line 1717
    invoke-direct {v0, v12}, Lcom/codearts/xhx/MainActivity;->keyOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1718
    invoke-virtual {v1, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_119

    invoke-virtual {v1, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Long;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    goto :goto_11b

    :cond_119
    move-wide/from16 v14, v19

    .line 1719
    :goto_11b
    move/from16 p1, v8

    aget-object v8, v12, v16

    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    .line 1720
    if-nez v8, :cond_12f

    aget-object v8, v12, p1

    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    .line 1721
    :cond_12f
    if-eqz v8, :cond_137

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    add-long v14, v14, v17

    .line 1722
    :cond_137
    add-long/2addr v4, v14

    .line 1723
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v11

    const-string v11, "bal_"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8, v11, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 1724
    invoke-direct {v0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "prevbal_"

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v11, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 1725
    if-ltz v8, :cond_185

    if-gez v9, :cond_175

    goto :goto_185

    .line 1726
    :cond_175
    int-to-long v11, v9

    add-long/2addr v11, v14

    int-to-long v8, v8

    sub-long/2addr v11, v8

    .line 1727
    cmp-long v8, v11, v19

    if-lez v8, :cond_17e

    add-long/2addr v6, v11

    .line 1728
    :cond_17e
    move/from16 v8, p1

    move/from16 v11, v17

    const/4 v9, 0x2

    goto/16 :goto_f8

    .line 1716
    :cond_185
    :goto_185
    move/from16 v8, p1

    move/from16 v11, v17

    const/4 v9, 0x2

    goto/16 :goto_f8

    .line 1729
    :cond_18c
    move/from16 v17, v11

    const/4 v1, 0x2

    new-array v1, v1, [J

    aput-wide v4, v1, v16

    aput-wide v6, v1, v17

    return-object v1
.end method

.method private togglePause(Ljava/lang/String;)V
    .registers 9

    .line 1940
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->byKey(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1941
    if-nez v0, :cond_7

    return-void

    .line 1942
    :cond_7
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pause_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1943
    xor-int/lit8 v2, v1, 0x1

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1944
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v1, :cond_4f

    const-string v1, "\u6682\u505c"

    goto :goto_51

    :cond_4f
    const-string v1, "\u6062\u590d"

    :goto_51
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\u8d26\u53f7\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object v0, v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 1945
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 1946
    return-void
.end method

.method private tokenFromCookie(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 2653
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 2654
    :cond_4
    const-string v1, "(?:raccoon_token|xhx_token)=([A-Za-z0-9_\\-\\.]{80,})"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 2655
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    :cond_19
    return-object v0
.end method

.method private upsertMiniMax(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 676
    const-string v0, "minimax"

    invoke-static {v0, p2, p3}, Lcom/codearts/xhx/MainActivity;->aliasOf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 677
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->accts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v8, " "

    if-eqz v3, :cond_60

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 678
    invoke-direct {p0, v3}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    if-eqz p2, :cond_5f

    const/4 v4, 0x2

    aget-object v5, v3, v4

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5f

    .line 679
    const/4 v0, 0x0

    aput-object v2, v3, v0

    const/4 v0, 0x1

    aput-object p1, v3, v0

    aput-object p2, v3, v4

    const/4 p1, 0x3

    aput-object p3, v3, p1

    .line 680
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->saveAccounts()V

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 681
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u66f4\u65b0 MiniMax \u8d26\u53f7\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 682
    return-void

    .line 684
    :cond_5f
    goto :goto_c

    .line 685
    :cond_60
    const-string v6, "minimax"

    const-string v7, "\u8bbe\u5907\u7801\u767b\u5f55"

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v7}, Lcom/codearts/xhx/MainActivity;->addAccount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u65b0\u589e MiniMax \u8d26\u53f7\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 687
    return-void
.end method

.method private validRun(I)Z
    .registers 3

    .line 3386
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->busy:Z

    if-eqz v0, :cond_16

    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-nez v0, :cond_16

    iget v0, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    if-ne p1, v0, :cond_16

    iget-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->accountCompleted:Z

    if-nez p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method private webDumateCheckin()[Ljava/lang/String;
    .registers 13

    .line 2285
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 2286
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, ""

    const/4 v6, 0x0

    aput-object v0, v3, v6

    const-string v0, ""

    const/4 v7, 0x1

    aput-object v0, v3, v7

    .line 2287
    const-string v0, ""

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    .line 2290
    new-instance v5, Lcom/codearts/xhx/MainActivity$27;

    invoke-direct {v5, p0, v2, v3, v4}, Lcom/codearts/xhx/MainActivity$27;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/Object;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 2301
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    const-wide/16 v8, 0x2710

    invoke-virtual {v0, v5, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2302
    iget-object v8, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$28;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/codearts/xhx/MainActivity$28;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/Object;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2360
    monitor-enter v2

    .line 2361
    :try_start_30
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v8, 0x3a98

    add-long/2addr v0, v8

    .line 2362
    :goto_37
    aget-object v4, v3, v6

    if-eqz v4, :cond_43

    aget-object v4, v3, v6

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_58

    .line 2363
    :cond_43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long v8, v0, v8

    .line 2364
    const-wide/16 v10, 0x0

    cmp-long v4, v8, v10

    if-gtz v4, :cond_53

    invoke-interface {v5}, Ljava/lang/Runnable;->run()V
    :try_end_52
    .catchall {:try_start_30 .. :try_end_52} :catchall_6e

    goto :goto_58

    .line 2365
    :cond_53
    :try_start_53
    invoke-virtual {v2, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_56
    .catch Ljava/lang/InterruptedException; {:try_start_53 .. :try_end_56} :catch_57
    .catchall {:try_start_53 .. :try_end_56} :catchall_6e

    .line 2366
    goto :goto_37

    .line 2365
    :catch_57
    move-exception v0

    .line 2367
    :cond_58
    :goto_58
    :try_start_58
    monitor-exit v2
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_6e

    .line 2368
    aget-object v0, v3, v6

    if-eqz v0, :cond_65

    aget-object v0, v3, v6

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6d

    :cond_65
    const-string v0, "fail"

    aput-object v0, v3, v6

    const-string v0, "\u7f51\u9875\u7b7e\u5230\u65e0\u8fd4\u56de"

    aput-object v0, v3, v7

    .line 2369
    :cond_6d
    return-object v3

    .line 2367
    :catchall_6e
    move-exception v0

    :try_start_6f
    monitor-exit v2
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_6e

    throw v0
.end method

.method private writeText(Landroid/net/Uri;Ljava/lang/String;)Z
    .registers 6

    .line 3943
    nop

    .line 3945
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_b} :catch_34
    .catchall {:try_start_3 .. :try_end_b} :catchall_2b

    .line 3946
    if-nez v1, :cond_15

    .line 3953
    if-eqz v1, :cond_14

    :try_start_f
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    move-exception p1

    .line 3946
    :cond_14
    :goto_14
    return v0

    .line 3947
    :cond_15
    :try_start_15
    const-string p1, "UTF-8"

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 3948
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_34
    .catchall {:try_start_15 .. :try_end_21} :catchall_2b

    .line 3949
    nop

    .line 3953
    if-eqz v1, :cond_29

    :try_start_24
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_29

    :catch_28
    move-exception p1

    .line 3949
    :cond_29
    :goto_29
    const/4 p1, 0x1

    return p1

    .line 3953
    :catchall_2b
    move-exception p1

    if-eqz v1, :cond_33

    :try_start_2e
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception p2

    .line 3954
    :cond_33
    :goto_33
    throw p1

    .line 3950
    :catch_34
    move-exception p1

    .line 3951
    nop

    .line 3953
    if-eqz v1, :cond_3d

    :try_start_38
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception p1

    .line 3951
    :cond_3d
    :goto_3d
    return v0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 4000
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 4001
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_52

    if-eqz p3, :cond_52

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_10

    goto :goto_52

    .line 4006
    :cond_10
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 4007
    const/16 p3, 0x1c85

    if-ne p1, p3, :cond_3c

    .line 4008
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    if-nez p1, :cond_1f

    const-string p1, "{}"

    goto :goto_21

    :cond_1f
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    :goto_21
    invoke-direct {p0, p2, p1}, Lcom/codearts/xhx/MainActivity;->writeText(Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p1

    .line 4009
    if-eqz p1, :cond_2a

    const-string p2, "\u8d26\u53f7\u5907\u4efd\u5df2\u5bfc\u51fa"

    goto :goto_2c

    :cond_2a
    const-string p2, "\u8d26\u53f7\u5907\u4efd\u5bfc\u51fa\u5931\u8d25"

    :goto_2c
    invoke-direct {p0, p2}, Lcom/codearts/xhx/MainActivity;->L(Ljava/lang/String;)V

    .line 4010
    if-eqz p1, :cond_34

    const-string p1, "\u8d26\u53f7\u5df2\u5bfc\u51fa"

    goto :goto_36

    :cond_34
    const-string p1, "\u5bfc\u51fa\u5931\u8d25"

    :goto_36
    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 4011
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    goto :goto_50

    .line 4012
    :cond_3c
    const/16 p3, 0x1c86

    if-ne p1, p3, :cond_50

    .line 4013
    invoke-direct {p0, p2}, Lcom/codearts/xhx/MainActivity;->readText(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 4014
    if-nez p1, :cond_4c

    const-string p1, "\u8bfb\u53d6\u6587\u4ef6\u5931\u8d25"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    return-void

    .line 4015
    :cond_4c
    invoke-virtual {p0, p1}, Lcom/codearts/xhx/MainActivity;->importBackup(Ljava/lang/String;)V

    goto :goto_51

    .line 4012
    :cond_50
    :goto_50
    nop

    .line 4017
    :goto_51
    return-void

    .line 4002
    :cond_52
    :goto_52
    const-string p1, "\u5df2\u53d6\u6d88"

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->toastUi(Ljava/lang/String;)V

    .line 4003
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->pendingExportJson:Ljava/lang/String;

    .line 4004
    return-void
.end method

.method public onBackPressed()V
    .registers 4

    .line 4021
    iget-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->loginMode:Z

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->endLogin()V

    return-void

    .line 4022
    :cond_8
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    if-nez v0, :cond_10

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void

    .line 4024
    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    const-string v1, "(window.XHXUI&&XHXUI.onBack)?XHXUI.onBack():\'\'"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_18} :catch_19

    .line 4027
    goto :goto_1d

    .line 4025
    :catch_19
    move-exception v0

    .line 4026
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 4028
    :goto_1d
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    invoke-static {p0}, Lcom/codearts/xhx/QyImport;->maybeImport(Lcom/codearts/xhx/MainActivity;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 12

    .line 155
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 156
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->statusBarH()I

    move-result p1

    iput p1, p0, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    .line 157
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 158
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    const v0, -0xc0b01

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 159
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/codearts/xhx/MainActivity;->setContentView(Landroid/view/View;)V

    .line 160
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    nop

    .line 161
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    nop

    nop

    nop

    .line 162
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/ZhipuProvider;->init(Landroid/content/SharedPreferences;)V

    .line 163
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p1}, Lcom/codearts/xhx/QoderProvider;->init(Landroid/content/SharedPreferences;)V

    .line 163
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    nop

    nop

    nop

    .line 164
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    nop

    nop

    nop

    .line 165
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    nop

    nop

    nop

    .line 169
    new-instance p1, Lcom/codearts/xhx/MainActivity$1;

    invoke-direct {p1, p0}, Lcom/codearts/xhx/MainActivity$1;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1}, Lcom/codearts/xhx/RenewContract;->setListener(Lcom/codearts/xhx/RenewContract$RenewListener;)V

    .line 185
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    .line 186
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    .line 187
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 188
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 189
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 190
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 191
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 192
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    new-instance v3, Lcom/codearts/xhx/MainActivity$UiBridge;

    invoke-direct {v3, p0}, Lcom/codearts/xhx/MainActivity$UiBridge;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-string v4, "Native"

    invoke-virtual {p1, v3, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    new-instance v3, Landroid/webkit/WebChromeClient;

    invoke-direct {v3}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 194
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    const-string v3, "file:///android_asset/www/index.html"

    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 195
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->createWebView()V

    .line 199
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    .line 200
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const-string v3, "\u2715  \u53d6\u6d88\u767b\u5f55"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 202
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {p1, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 204
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {p1, v3, v6, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 205
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    const v1, -0xfe1e0dc

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 206
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 207
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    new-instance v1, Lcom/codearts/xhx/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$2;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x2c

    invoke-direct {p0, v1}, Lcom/codearts/xhx/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p1, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 212
    const/16 v1, 0x30

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 213
    iget v1, p0, Lcom/codearts/xhx/MainActivity;->statusBarH:I

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 214
    iget-object v1, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/codearts/xhx/MainActivity;->loginCancel:Landroid/widget/TextView;

    invoke-virtual {v1, v3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    new-instance p1, Lcom/codearts/xhx/MainActivity$3;

    invoke-direct {p1, p0}, Lcom/codearts/xhx/MainActivity$3;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-string v1, "xhx"

    invoke-static {v1, p1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 221
    const-string p1, "workbuddy"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12b

    .line 222
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u626b\u7801\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "workbuddy"

    const-string v5, "WorkBuddy"

    const-string v6, "https://www.workbuddy.cn/login"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v3}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    .line 225
    :cond_12b
    new-instance v1, Lcom/codearts/xhx/MainActivity$4;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$4;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 230
    const-string p1, "trae-cn"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14c

    .line 231
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "trae-cn"

    const-string v5, "Trae CN"

    const-string v6, "https://www.trae.cn/login"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v3}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    .line 234
    :cond_14c
    const-string v1, "teleagent"

    invoke-static {v1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_165

    .line 235
    new-instance v4, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v8, "\u684c\u9762\u7aef Cookie"

    const/4 v9, 0x0

    const-string v5, "teleagent"

    const-string v6, "TeleAgent"

    const-string v7, "https://agent.teleai.com.cn/teleagent"

    invoke-direct/range {v4 .. v9}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v4}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    .line 238
    :cond_165
    new-instance v3, Lcom/codearts/xhx/MainActivity$5;

    invoke-direct {v3, p0}, Lcom/codearts/xhx/MainActivity$5;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {v1, v3}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 243
    new-instance v1, Lcom/codearts/xhx/MainActivity$6;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$6;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 248
    const-string p1, "huawei"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18e

    .line 249
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "huawei"

    const-string v5, "\u534e\u4e3a\u7801\u9053"

    const-string v6, "https://devcloud.cn-north-4.huaweicloud.com/chat/home"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    nop

    .line 252
    :cond_18e
    new-instance v1, Lcom/codearts/xhx/MainActivity$7;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$7;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 257
    const-string p1, "loomy"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1af

    .line 258
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "loomy"

    const-string v5, "\u8baf\u98de Loomy"

    const-string v6, "https://loomy.xunfei.cn/login"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    nop

    .line 261
    :cond_1af
    new-instance v1, Lcom/codearts/xhx/MainActivity$8;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$8;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 266
    const-string p1, "astudio"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d0

    .line 267
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "astudio"

    const-string v5, "\u8baf\u98de AStudio"

    const-string v6, "https://agent.xfyun.cn/overview/"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    nop

    .line 270
    :cond_1d0
    new-instance v1, Lcom/codearts/xhx/MainActivity$9;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$9;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 275
    const-string p1, "qoder"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1f1

    .line 276
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7c98\u8d34\u51ed\u636e"

    const/4 v8, 0x0

    const-string v4, "qoder"

    const-string v5, "Qoder"

    const-string v6, "https://qoder.com.cn"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    nop

    .line 279
    :cond_1f1
    new-instance v1, Lcom/codearts/xhx/MainActivity$10;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$10;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 284
    const-string p1, "zhipu"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_212

    .line 285
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "zhipu"

    const-string v5, "\u667a\u8c31\u6e05\u8a00"

    const-string v6, "https://chatglm.cn/main/alltoolsdetail"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v3}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    .line 288
    :cond_212
    new-instance v1, Lcom/codearts/xhx/MainActivity$11;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$11;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 293
    const-string p1, "dumate"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_233

    .line 294
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "dumate"

    const-string v5, "\u767e\u5ea6\u642d\u5b50"

    const-string v6, "https://login.bce.baidu.com/?from=oa_dumate&redirect=https%3A%2F%2Fconsole.bce.baidu.com%2F"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    nop

    .line 297
    :cond_233
    new-instance v1, Lcom/codearts/xhx/MainActivity$12;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$12;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 302
    const-string p1, "minimax"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_254

    .line 303
    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u8bbe\u5907\u7801\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "minimax"

    const-string v5, "MiniMax Code"

    const-string v6, "https://account.minimax.cn"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v3}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    .line 306
    :cond_254
    new-instance v1, Lcom/codearts/xhx/MainActivity$13;

    invoke-direct {v1, p0}, Lcom/codearts/xhx/MainActivity$13;-><init>(Lcom/codearts/xhx/MainActivity;)V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 308
    const-string p1, "qoder"

    invoke-static {p1}, Lcom/codearts/xhx/SignProviders;->isRegistered(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_qoder_reg

    new-instance v3, Lcom/codearts/xhx/SignProviders$Provider;

    const-string v7, "\u7f51\u9875\u767b\u5f55"

    const/4 v8, 0x0

    const-string v4, "qoder"

    const-string v5, "\u7801\u9053 Qoder"

    const-string v6, "https://qoder.com/"

    invoke-direct/range {v3 .. v8}, Lcom/codearts/xhx/SignProviders$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)V

    invoke-static {v3}, Lcom/codearts/xhx/SignProviders;->register(Lcom/codearts/xhx/SignProviders$Provider;)V

    :cond_qoder_reg
    new-instance v1, Lcom/codearts/xhx/MainActivity$QoderExec;

    invoke-direct {v1}, Lcom/codearts/xhx/MainActivity$QoderExec;-><init>()V

    invoke-static {p1, v1}, Lcom/codearts/xhx/SignProviders;->bindExecutor(Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Executor;)Z

    .line 312
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->loadAccounts()V

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->fixTeleAgentAccounts()V

    .line 313
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->dedupeAccounts()V

    .line 314
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->normalizeAccounts()V

    .line 315
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->repairAliases()V

    .line 316
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->probeAll()V

    .line 317
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "autoon"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    .line 318
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 320
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "token"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 321
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "autorun"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 322
    if-eqz p1, :cond_2b1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x14

    if-le v1, v3, :cond_2b1

    .line 323
    nop

    .line 324
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "alias"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 325
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/codearts/xhx/MainActivity$14;

    invoke-direct {v4, p0, p1, v1, v0}, Lcom/codearts/xhx/MainActivity$14;-><init>(Lcom/codearts/xhx/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 337
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :goto_2c0

    .line 338
    :cond_2b1
    if-eqz v0, :cond_2c0

    .line 339
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$15;

    invoke-direct {v0, p0}, Lcom/codearts/xhx/MainActivity$15;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-wide/16 v3, 0x5dc

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2c1

    .line 338
    :cond_2c0
    :goto_2c0
    nop

    .line 341
    :goto_2c1
    invoke-virtual {p0}, Lcom/codearts/xhx/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "login"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2da

    .line 342
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$16;

    invoke-direct {v0, p0}, Lcom/codearts/xhx/MainActivity$16;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-wide/16 v3, 0x320

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2ea

    .line 343
    :cond_2da
    iget-boolean p1, p0, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    if-eqz p1, :cond_2ea

    .line 344
    iget-object p1, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/codearts/xhx/MainActivity$17;

    invoke-direct {v0, p0}, Lcom/codearts/xhx/MainActivity$17;-><init>(Lcom/codearts/xhx/MainActivity;)V

    const-wide/16 v3, 0xaf0

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 350
    :cond_2ea
    :goto_2ea
    invoke-direct {p0, v2}, Lcom/codearts/xhx/MainActivity;->loadStats(Z)V

    # 跨天时立刻刷新完成态（避免停留在昨天的“已签”）
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->refreshDay()V

    # 从文件管理器「用签屿打开」备份 JSON 时直接导入
    invoke-static {p0}, Lcom/codearts/xhx/QyImport;->maybeImport(Lcom/codearts/xhx/MainActivity;)V

    .line 351
    return-void
.end method

.method protected onDestroy()V
    .registers 4

    .line 4038
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/codearts/xhx/MainActivity;->destroyed:Z

    .line 4039
    iget v1, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/codearts/xhx/MainActivity;->runGeneration:I

    .line 4040
    iget v1, p0, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/codearts/xhx/MainActivity;->statsGeneration:I

    .line 4041
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 4042
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_35

    .line 4043
    :try_start_17
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    const-string v2, "XHX"

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_23} :catch_24

    goto :goto_25

    :catch_24
    move-exception v0

    .line 4044
    :goto_25
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 4045
    :try_start_2c
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v0

    .line 4046
    :goto_33
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->web:Landroid/webkit/WebView;

    .line 4048
    :cond_35
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    if-eqz v0, :cond_49

    .line 4049
    :try_start_39
    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    const-string v2, "Native"

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_45} :catch_46

    goto :goto_47

    :catch_46
    move-exception v0

    .line 4050
    :goto_47
    iput-object v1, p0, Lcom/codearts/xhx/MainActivity;->uiWeb:Landroid/webkit/WebView;

    .line 4052
    :cond_49
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 4053
    return-void
.end method

.method protected onResume()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->refreshDay()V

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    .line 4034
    return-void
.end method

.method runWorkBuddyCheckin([Ljava/lang/String;ILcom/codearts/xhx/SignProviders$Callback;)V
    .registers 11

    .line 3628
    const/4 v0, 0x1

    aget-object v4, p1, v0

    .line 3629
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/codearts/xhx/MainActivity$59;

    move-object v2, p0

    move-object v3, p1

    move v6, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/codearts/xhx/MainActivity$59;-><init>(Lcom/codearts/xhx/MainActivity;[Ljava/lang/String;Ljava/lang/String;Lcom/codearts/xhx/SignProviders$Callback;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3642
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 3643
    return-void
.end method

.method private isOff([Ljava/lang/String;)Z
    .registers 6

    invoke-direct {p0, p1}, Lcom/codearts/xhx/MainActivity;->providerOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "modoff"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method private static diagOn(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "qy_probe"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "diag_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private refreshDay()V
    .registers 4

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->today()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "ui_day"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :done

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    # 新的一天：先重算账号完成态，再刷新界面
    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->pushState()V

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->probeAll()V

    # 开了自动签到就立刻跑一轮，不需要用户手动点
    iget-boolean v2, p0, Lcom/codearts/xhx/MainActivity;->autoOn:Z

    if-eqz v2, :done

    invoke-direct {p0}, Lcom/codearts/xhx/MainActivity;->autoCheckIn()V

    :done
    return-void
.end method
