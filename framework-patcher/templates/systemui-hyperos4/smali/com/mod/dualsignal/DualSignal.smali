.class public final Lcom/mod/dualsignal/DualSignal;
.super Ljava/lang/Object;
.source "DualSignal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mod/dualsignal/DualSignal$Dark;,
        Lcom/mod/dualsignal/DualSignal$BarsDrawable;
    }
.end annotation


# static fields
.field public static final KEY:Ljava/lang/String; = "dual_signal_enable"

.field private static final LOCK:Ljava/lang/Object;

.field private static final PKG:Ljava/lang/String; = "com.android.systemui"

.field private static final TYPE_UP_DP:F = 1.8f

.field private static final sDark:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/ViewGroup;",
            "Lcom/mod/dualsignal/DualSignal$Dark;",
            ">;"
        }
    .end annotation
.end field

.field private static final sDataSim:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sEnabled:Z

.field private static sIconH:I

.field private static sIdContainer:I

.field private static sIdSlot:I

.field private static final sLevels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sMain:Landroid/os/Handler;

.field private static volatile sNetCtrl:Ljava/lang/Object;

.field private static sObserving:Z

.field private static final sRefresh:Ljava/lang/Runnable;

.field private static final sSlots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final sWantVisible:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 54
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    .line 55
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    .line 56
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    .line 61
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sViews:Ljava/util/Map;

    .line 62
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sDark:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sWantVisible:Ljava/util/Map;

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sMain:Landroid/os/Handler;

    .line 70
    new-instance v0, Lcom/mod/dualsignal/DualSignal$1;

    invoke-direct {v0}, Lcom/mod/dualsignal/DualSignal$1;-><init>()V

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sRefresh:Ljava/lang/Runnable;

    .line 84
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mod/dualsignal/DualSignal;->sEnabled:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .prologue
    .line 51
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->refreshNow()V

    return-void
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .prologue
    .line 51
    sput-boolean p0, Lcom/mod/dualsignal/DualSignal;->sEnabled:Z

    return p0
.end method

.method static synthetic access$200(Landroid/content/ContentResolver;)Z
    .locals 1

    .prologue
    .line 51
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->readEnabled(Landroid/content/ContentResolver;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$300()Ljava/util/Map;
    .locals 1

    .prologue
    .line 51
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$400()Ljava/util/Map;
    .locals 1

    .prologue
    .line 51
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    return-object v0
.end method

.method private static activeCount()I
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 442
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sNetCtrl:Ljava/lang/Object;

    .line 443
    if-nez v0, :cond_0

    move v0, v1

    .line 445
    :goto_0
    return v0

    .line 444
    :cond_0
    :try_start_0
    const-string v2, "mMobileSignalControllers"

    invoke-static {v0, v2}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto :goto_0

    .line 445
    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0
.end method

.method public static adjustTypeTop(ILandroid/view/View;)I
    .locals 0

    return p0
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 552
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    .line 553
    const/4 v1, 0x0

    :try_start_0
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    return-object v0

    .line 554
    :catch_0
    move-exception v1

    .line 552
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 556
    :cond_0
    new-instance v0, Ljava/lang/NoSuchMethodException;

    invoke-direct {v0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static ensureContainer(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .prologue
    const/4 v4, -0x2

    .line 355
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->ensureIds()V

    .line 356
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 357
    if-eqz v0, :cond_0

    .line 401
    :goto_0
    return-object v0

    .line 359
    :cond_0
    const-string v0, "mobile_signal_container"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 360
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 362
    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 363
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 364
    sget v3, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setId(I)V

    .line 365
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 366
    sget v1, Lcom/mod/dualsignal/DualSignal;->sIdSlot:I

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setId(I)V

    .line 368
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    :try_start_0
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 374
    const-string v3, "endToEnd"

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Lcom/mod/dualsignal/DualSignal;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 375
    const-string v3, "topToTop"

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Lcom/mod/dualsignal/DualSignal;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 376
    const-string v3, "bottomToBottom"

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Lcom/mod/dualsignal/DualSignal;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 377
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    .line 380
    :goto_1
    const-string v1, "mobile_type"

    invoke-static {v0, v1}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 381
    if-eqz v3, :cond_2

    .line 383
    :try_start_1
    sget v4, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    invoke-static {v3, v4}, Lcom/mod/dualsignal/TypeSideLayout;->enable(Landroid/view/View;I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 391
    :cond_2
    :goto_2
    const-string v1, "mobile_left_mobile_inout"

    invoke-static {v0, v1}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 392
    if-eqz v1, :cond_3

    .line 394
    :try_start_2
    sget v4, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    invoke-static {v1, v4}, Lcom/mod/dualsignal/TypeSideLayout;->enableActivity(Landroid/view/View;I)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :cond_3
    :goto_3
    move-object v0, v2

    .line 401
    goto/16 :goto_0

    .line 399
    :catch_0
    move-exception v0

    goto :goto_3

    .line 389
    :catch_1
    move-exception v1

    goto :goto_2

    .line 378
    :catch_2
    move-exception v1

    goto :goto_1
.end method

.method private static ensureIds()V
    .locals 1

    .prologue
    .line 526
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    if-eqz v0, :cond_0

    .line 529
    :goto_0
    return-void

    .line 527
    :cond_0
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    sput v0, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    .line 528
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    sput v0, Lcom/mod/dualsignal/DualSignal;->sIdSlot:I

    goto :goto_0
.end method

.method private static ensureObserver(Landroid/content/Context;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 88
    sget-boolean v0, Lcom/mod/dualsignal/DualSignal;->sObserving:Z

    if-nez v0, :cond_0

    if-nez p0, :cond_1

    .line 102
    :cond_0
    :goto_0
    return-void

    .line 89
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mod/dualsignal/DualSignal;->sObserving:Z

    .line 91
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 92
    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal;->readEnabled(Landroid/content/ContentResolver;)Z

    move-result v1

    sput-boolean v1, Lcom/mod/dualsignal/DualSignal;->sEnabled:Z

    .line 93
    const-string v1, "dual_signal_enable"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/mod/dualsignal/DualSignal$2;

    sget-object v4, Lcom/mod/dualsignal/DualSignal;->sMain:Landroid/os/Handler;

    invoke-direct {v3, v4, v0}, Lcom/mod/dualsignal/DualSignal$2;-><init>(Landroid/os/Handler;Landroid/content/ContentResolver;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 99
    :catch_0
    move-exception v0

    .line 100
    sput-boolean v5, Lcom/mod/dualsignal/DualSignal;->sObserving:Z

    goto :goto_0
.end method

.method private static eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    .prologue
    .line 537
    if-nez p0, :cond_1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .prologue
    .line 540
    :goto_0
    if-eqz p0, :cond_0

    .line 541
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 542
    :catch_0
    move-exception v0

    .line 540
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 544
    :cond_0
    new-instance v0, Ljava/lang/NoSuchFieldException;

    invoke-direct {v0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static filterIconVisible(Landroid/view/View;Z)Z
    .locals 2

    .prologue
    .line 239
    if-eqz p1, :cond_0

    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    .line 246
    :cond_0
    :goto_0
    return p1

    .line 240
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 242
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sViews:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    monitor-exit v1

    .line 243
    if-nez v0, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    .line 242
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    .line 245
    :catch_0
    move-exception v0

    goto :goto_0

    .line 244
    :cond_2
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->isPrimary(Landroid/view/ViewGroup;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move-result p1

    goto :goto_0
.end method

.method public static filterVisible(Landroid/view/ViewGroup;Z)Z
    .locals 3

    .prologue
    .line 228
    :try_start_0
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sWantVisible:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    .line 229
    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 232
    :goto_0
    return p1

    .line 228
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    .line 231
    :catch_0
    move-exception v0

    goto :goto_0

    .line 230
    :cond_0
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->isPrimary(Landroid/view/ViewGroup;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move-result p1

    goto :goto_0
.end method

.method private static findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .prologue
    .line 533
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 534
    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 547
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mod/dualsignal/DualSignal;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static iconHeight(Landroid/content/res/Resources;)I
    .locals 3

    .prologue
    .line 517
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIconH:I

    if-lez v0, :cond_0

    sget v0, Lcom/mod/dualsignal/DualSignal;->sIconH:I

    .line 520
    :goto_0
    return v0

    .line 518
    :cond_0
    const-string v0, "status_bar_icon_height"

    const-string v1, "dimen"

    const-string v2, "com.android.systemui"

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 519
    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    :goto_1
    sput v0, Lcom/mod/dualsignal/DualSignal;->sIconH:I

    .line 520
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIconH:I

    goto :goto_0

    .line 519
    :cond_1
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_1
.end method

.method private static isDual()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 108
    sget-boolean v1, Lcom/mod/dualsignal/DualSignal;->sEnabled:Z

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->activeCount()I

    move-result v1

    if-le v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static isPrimary(Landroid/view/ViewGroup;)Z
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 433
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->isDual()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x2

    if-ge v0, v3, :cond_1

    .line 438
    :cond_0
    :goto_0
    return v1

    .line 435
    :cond_1
    :try_start_0
    const-string v0, "subId"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    .line 436
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->orderedIds()Ljava/util/List;

    move-result-object v0

    .line 437
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    sget-object v4, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 438
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_2

    move v0, v1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    .line 435
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static onDarkView(Landroid/view/View;IZZ)V
    .locals 4

    .prologue
    .line 214
    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    .line 223
    :cond_0
    :goto_0
    return-void

    .line 215
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 217
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    :try_start_1
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sViews:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    .line 219
    if-eqz v0, :cond_2

    sget-object v2, Lcom/mod/dualsignal/DualSignal;->sDark:Ljava/util/Map;

    new-instance v3, Lcom/mod/dualsignal/DualSignal$Dark;

    invoke-direct {v3, p2, p3, p1}, Lcom/mod/dualsignal/DualSignal$Dark;-><init>(ZZI)V

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    :cond_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    if-eqz v0, :cond_0

    :try_start_2
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->refreshView(Landroid/view/ViewGroup;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 222
    :catch_0
    move-exception v0

    goto :goto_0

    .line 220
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
.end method

.method public static onNotify(Ljava/lang/Object;)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 115
    :try_start_0
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sNetCtrl:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    .line 116
    :try_start_1
    const-string v0, "mNetworkController"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/mod/dualsignal/DualSignal;->sNetCtrl:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_5

    .line 118
    :cond_0
    :goto_0
    :try_start_2
    const-string v0, "mSubscriptionInfo"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 119
    if-nez v2, :cond_2

    .line 152
    :cond_1
    :goto_1
    return-void

    .line 120
    :cond_2
    const-string v0, "getSubscriptionId"

    invoke-static {v2, v0}, Lcom/mod/dualsignal/DualSignal;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move-result v5

    .line 122
    :try_start_3
    const-string v0, "getSimSlotIndex"

    invoke-static {v2, v0}, Lcom/mod/dualsignal/DualSignal;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    move-result v0

    move v4, v0

    .line 125
    :goto_2
    :try_start_4
    const-string v0, "mCurrentState"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 126
    const-string v0, "dataSim"

    invoke-static {v6, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 127
    const-string v0, "connected"

    invoke-static {v6, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    move-result v8

    .line 128
    const/4 v2, 0x1

    .line 129
    :try_start_5
    const-string v0, "enabled"

    invoke-static {v6, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2

    move-result v0

    move v3, v0

    .line 132
    :goto_3
    if-eqz v8, :cond_8

    .line 134
    :try_start_6
    const-string v0, "signalStrength"

    invoke-static {v6, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 135
    if-eqz v0, :cond_5

    const-string v2, "getMiuiLevel"

    invoke-static {v0, v2}, Lcom/mod/dualsignal/DualSignal;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3

    move-result v0

    :goto_4
    move v2, v0

    .line 140
    :goto_5
    const/4 v0, 0x2

    if-lt v2, v0, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 141
    :cond_3
    :try_start_7
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 142
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 143
    :goto_6
    if-nez v8, :cond_7

    if-eqz v3, :cond_7

    if-nez v2, :cond_7

    if-lez v0, :cond_7

    move v3, v0

    .line 145
    :goto_7
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 146
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 147
    sget-object v2, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 149
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mod/dualsignal/DualSignal;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mod/dualsignal/DualSignal;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/mod/dualsignal/DualSignal;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 150
    :cond_4
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->refreshAll()V

    goto/16 :goto_1

    .line 151
    :catch_0
    move-exception v0

    goto/16 :goto_1

    .line 123
    :catch_1
    move-exception v0

    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_0

    move-result v0

    move v4, v0

    goto/16 :goto_2

    .line 129
    :catch_2
    move-exception v0

    move v3, v2

    goto/16 :goto_3

    :cond_5
    move v0, v1

    .line 135
    goto/16 :goto_4

    .line 136
    :catch_3
    move-exception v0

    .line 137
    :try_start_8
    const-string v0, "level"

    invoke-static {v6, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_4

    move-result v2

    goto/16 :goto_5

    :catch_4
    move-exception v0

    move v2, v1

    goto/16 :goto_5

    :cond_6
    move v0, v1

    .line 142
    goto/16 :goto_6

    :cond_7
    move v3, v2

    .line 143
    goto :goto_7

    .line 116
    :catch_5
    move-exception v0

    goto/16 :goto_0

    :cond_8
    move v2, v1

    goto/16 :goto_5
.end method

.method public static onSubsChanged(Ljava/lang/Object;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 156
    :try_start_0
    sput-object p0, Lcom/mod/dualsignal/DualSignal;->sNetCtrl:Ljava/lang/Object;

    .line 157
    if-nez p1, :cond_1

    .line 198
    :cond_0
    :goto_0
    return-void

    .line 158
    :cond_1
    const-string v0, "mCurrentSubscriptions"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 160
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 161
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 162
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 163
    if-eqz v4, :cond_2

    .line 165
    :try_start_1
    const-string v1, "getSubscriptionId"

    invoke-static {v4, v1}, Lcom/mod/dualsignal/DualSignal;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-object v2, v1

    .line 166
    :goto_2
    if-eqz v2, :cond_2

    .line 167
    :try_start_2
    invoke-interface {v6, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 168
    :try_start_3
    const-string v1, "getSimSlotIndex"

    invoke-static {v4, v1}, Lcom/mod/dualsignal/DualSignal;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    .line 170
    :goto_3
    if-eqz v1, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v8, -0x1

    if-eq v4, v8, :cond_2

    invoke-interface {v7, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 197
    :catch_0
    move-exception v0

    goto :goto_0

    .line 165
    :catch_1
    move-exception v1

    move-object v2, v5

    goto :goto_2

    .line 169
    :catch_2
    move-exception v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_3

    .line 173
    :cond_3
    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_5

    .line 174
    :cond_4
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    goto :goto_0

    .line 175
    :cond_5
    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 176
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_6
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 177
    invoke-interface {v6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 178
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 179
    sget-object v2, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 181
    if-eqz v2, :cond_a

    .line 182
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 183
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object v4, v3

    .line 186
    :goto_5
    if-eqz v4, :cond_9

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_9

    .line 187
    sget-object v3, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 188
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_9

    .line 189
    :cond_8
    sget-object v3, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v9, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    :cond_9
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sDataSim:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sSlots:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_4

    :cond_a
    move-object v4, v5

    goto :goto_5
.end method

.method public static onViewBound(Landroid/view/ViewGroup;I)V
    .locals 3

    .prologue
    .line 204
    if-eqz p0, :cond_0

    :try_start_0
    const-string v0, "mobile_signal_container"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    .line 210
    :cond_0
    :goto_0
    return-void

    .line 205
    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal;->ensureObserver(Landroid/content/Context;)V

    .line 206
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sViews:Ljava/util/Map;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 207
    :try_start_2
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->refreshView(Landroid/view/ViewGroup;)V

    .line 208
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->refreshAll()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 209
    :catch_0
    move-exception v0

    goto :goto_0

    .line 206
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
.end method

.method private static orderedIds()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    .line 407
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    .line 408
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 409
    new-instance v2, Lcom/mod/dualsignal/DualSignal$3;

    invoke-direct {v2, v0}, Lcom/mod/dualsignal/DualSignal$3;-><init>(I)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 420
    return-object v1
.end method

.method private static orderedLevels()[I
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 425
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->orderedIds()Ljava/util/List;

    move-result-object v2

    .line 426
    const/4 v0, 0x2

    new-array v3, v0, [I

    .line 427
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    aput v0, v3, v1

    .line 428
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v5, :cond_2

    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sLevels:Ljava/util/Map;

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_1
    aput v1, v3, v5

    .line 429
    :cond_2
    return-object v3

    :cond_3
    move v0, v1

    .line 427
    goto :goto_0
.end method

.method private static readEnabled(Landroid/content/ContentResolver;)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 105
    :try_start_0
    const-string v1, "dual_signal_enable"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static refreshAll()V
    .locals 2

    .prologue
    .line 266
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sMain:Landroid/os/Handler;

    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 267
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sMain:Landroid/os/Handler;

    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 268
    return-void
.end method

.method private static refreshNow()V
    .locals 3

    .prologue
    .line 272
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/mod/dualsignal/DualSignal;->sViews:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 273
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 274
    if-eqz v0, :cond_0

    .line 275
    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal;->refreshView(Landroid/view/ViewGroup;)V

    goto :goto_0

    .line 272
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 277
    :cond_1
    return-void
.end method

.method private static refreshView(Landroid/view/ViewGroup;)V
    .locals 7

    .prologue
    const/16 v1, 0x8

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 281
    :try_start_0
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->isDual()Z

    move-result v4

    .line 285
    sget-object v5, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/mod/dualsignal/DualSignal;->sWantVisible:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 286
    if-eqz v0, :cond_1

    .line 287
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v4, :cond_0

    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->isPrimary(Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    move v0, v3

    .line 288
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v5

    if-eq v5, v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 291
    :cond_1
    const-string v0, "mobile_signal"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 292
    if-nez v4, :cond_4

    .line 293
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->teardown(Landroid/view/ViewGroup;)V

    .line 294
    if-eqz v5, :cond_2

    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 316
    :cond_2
    :goto_1
    return-void

    .line 285
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    .line 315
    :catch_0
    move-exception v0

    goto :goto_1

    :cond_3
    move v0, v1

    .line 287
    goto :goto_0

    .line 297
    :cond_4
    invoke-static {p0}, Lcom/mod/dualsignal/DualSignal;->ensureContainer(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 298
    if-eqz v4, :cond_5

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 299
    :cond_5
    if-eqz v5, :cond_6

    if-eqz v4, :cond_7

    move v0, v1

    :goto_2
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 300
    :cond_6
    if-eqz v4, :cond_2

    .line 302
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIdSlot:I

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 303
    if-eqz v0, :cond_2

    .line 306
    sget-object v3, Lcom/mod/dualsignal/DualSignal;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    sget-object v1, Lcom/mod/dualsignal/DualSignal;->sDark:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mod/dualsignal/DualSignal$Dark;

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 308
    if-nez v1, :cond_8

    .line 312
    :goto_3
    :try_start_6
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->orderedLevels()[I

    move-result-object v1

    .line 313
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3}, Lcom/mod/dualsignal/DualSignal;->iconHeight(Landroid/content/res/Resources;)I

    move-result v3

    .line 314
    new-instance v4, Lcom/mod/dualsignal/RoundedBarsDrawable;

    const/4 v5, 0x0

    aget v5, v1, v5

    const/4 v6, 0x1

    aget v1, v1, v6

    invoke-direct {v4, v5, v1, v2, v3}, Lcom/mod/dualsignal/RoundedBarsDrawable;-><init>(IIII)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_1

    :cond_7
    move v0, v3

    .line 299
    goto :goto_2

    .line 306
    :catchall_1
    move-exception v0

    :try_start_7
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw v0

    .line 309
    :cond_8
    iget-boolean v3, v1, Lcom/mod/dualsignal/DualSignal$Dark;->useTint:Z

    if-eqz v3, :cond_9

    iget v2, v1, Lcom/mod/dualsignal/DualSignal$Dark;->color:I

    goto :goto_3

    .line 310
    :cond_9
    iget-boolean v1, v1, Lcom/mod/dualsignal/DualSignal$Dark;->light:Z
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_0

    if-eqz v1, :cond_a

    move v1, v2

    :goto_4
    move v2, v1

    goto :goto_3

    :cond_a
    const/high16 v1, -0x1a000000

    goto :goto_4
.end method

.method private static setIntField(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 549
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mod/dualsignal/DualSignal;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    return-void
.end method

.method private static teardown(Landroid/view/ViewGroup;)V
    .locals 8

    .prologue
    .line 320
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    if-nez v0, :cond_1

    .line 352
    :cond_0
    :goto_0
    return-void

    .line 321
    :cond_1
    sget v0, Lcom/mod/dualsignal/DualSignal;->sIdContainer:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 322
    if-eqz v1, :cond_0

    .line 323
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 324
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 326
    :cond_2
    const-string v0, "mobile_signal_container"

    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 327
    const-string v1, "mobile_signal"

    invoke-static {p0, v1}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 328
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 329
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v2

    .line 331
    const-string v1, "mobile_type"

    invoke-static {v0, v1}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 332
    if-eqz v3, :cond_3

    .line 334
    :try_start_0
    invoke-static {v3}, Lcom/mod/dualsignal/TypeSideLayout;->disable(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 342
    :cond_3
    :goto_1
    const-string v1, "mobile_left_mobile_inout"

    invoke-static {v0, v1}, Lcom/mod/dualsignal/DualSignal;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 343
    if-eqz v1, :cond_0

    .line 345
    :try_start_1
    invoke-static {v1}, Lcom/mod/dualsignal/TypeSideLayout;->disableActivity(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 350
    :catch_0
    move-exception v0

    goto/16 :goto_0

    .line 340
    :catch_1
    move-exception v1

    goto :goto_1
.end method
