.class public final Lcom/miui/systemui/mi17/KeyguardCardGate;
.super Ljava/lang/Object;
.source "KeyguardCardGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miui/systemui/mi17/KeyguardCardGate$State;
    }
.end annotation


# static fields
.field private static final ACTIVE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/miui/systemui/mi17/KeyguardCardGate$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static filter:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static scheduled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->MAIN:Landroid/os/Handler;

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->filter:Ljava/lang/ref/WeakReference;

    .line 18
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Z)V
    .locals 0

    .line 18
    sput-boolean p0, Lcom/miui/systemui/mi17/KeyguardCardGate;->scheduled:Z

    return-void
.end method

.method static synthetic access$1()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 17
    sget-object v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->filter:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static declared-synchronized begin(Landroid/service/notification/StatusBarNotification;)V
    .locals 4

    const-class v0, Lcom/miui/systemui/mi17/KeyguardCardGate;

    monitor-enter v0

    .line 49
    if-eqz p0, :cond_2

    :try_start_0
    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 50
    :cond_0
    invoke-static {}, Lcom/miui/systemui/mi17/KeyguardCardGate;->prune()V

    .line 51
    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->eligible(Landroid/service/notification/StatusBarNotification;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/miui/systemui/mi17/KeyguardCardGate$State;

    invoke-direct {v3, p0}, Lcom/miui/systemui/mi17/KeyguardCardGate$State;-><init>(Landroid/service/notification/StatusBarNotification;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 52
    :cond_1
    sget-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :goto_0
    invoke-static {}, Lcom/miui/systemui/mi17/KeyguardCardGate;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    monitor-exit v0

    return-void

    .line 48
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 49
    :cond_2
    :goto_1
    monitor-exit v0

    return-void
.end method

.method private static eligible(Landroid/service/notification/StatusBarNotification;)Z
    .locals 2

    .line 38
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget-object v1, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-nez v1, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object p0

    iget-object p0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 40
    const-string v1, "mi17.native.generated"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 41
    const-string v1, "mi17.native.showOnKeyguard"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 42
    const-string v1, "mi17.native.keepNotification"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 40
    const/4 p0, 0x1

    return p0

    :cond_1
    return v0

    .line 38
    :cond_2
    :goto_0
    return v0
.end method

.method public static declared-synchronized finish(Landroid/service/notification/StatusBarNotification;)V
    .locals 3

    const-class v0, Lcom/miui/systemui/mi17/KeyguardCardGate;

    monitor-enter v0

    .line 63
    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 64
    :cond_0
    :try_start_0
    sget-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;

    .line 65
    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;->notification:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    if-ne v1, v2, :cond_1

    .line 66
    sget-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    invoke-static {}, Lcom/miui/systemui/mi17/KeyguardCardGate;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :cond_1
    monitor-exit v0

    return-void

    .line 62
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized finishKey(Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/miui/systemui/mi17/KeyguardCardGate;

    monitor-enter v0

    .line 72
    if-eqz p0, :cond_0

    :try_start_0
    sget-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/miui/systemui/mi17/KeyguardCardGate;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 71
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 73
    :cond_0
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized install(Ljava/lang/Object;)V
    .locals 2

    const-class v0, Lcom/miui/systemui/mi17/KeyguardCardGate;

    monitor-enter v0

    .line 35
    :try_start_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->filter:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    monitor-exit v0

    return-void

    .line 34
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;
    .locals 4

    .line 30
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getKey"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 31
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static prune()V
    .locals 2

    .line 45
    sget-object v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 46
    nop

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 47
    return-void

    .line 46
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;

    iget-object v1, v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;->notification:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0
.end method

.method private static refresh()V
    .locals 2

    .line 75
    sget-boolean v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->scheduled:Z

    if-eqz v0, :cond_0

    return-void

    .line 76
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->scheduled:Z

    .line 77
    sget-object v0, Lcom/miui/systemui/mi17/KeyguardCardGate;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/KeyguardCardGate$1;

    invoke-direct {v1}, Lcom/miui/systemui/mi17/KeyguardCardGate$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 93
    return-void
.end method

.method public static declared-synchronized shouldHold(Landroid/service/notification/StatusBarNotification;)Z
    .locals 7

    const-class v0, Lcom/miui/systemui/mi17/KeyguardCardGate;

    monitor-enter v0

    .line 56
    :try_start_0
    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->eligible(Landroid/service/notification/StatusBarNotification;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 57
    :cond_0
    :try_start_1
    sget-object v1, Lcom/miui/systemui/mi17/KeyguardCardGate;->ACTIVE:Ljava/util/Map;

    invoke-static {p0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->key(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;

    .line 60
    if-eqz v1, :cond_1

    iget-object v3, v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;->notification:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-wide v3, v1, Lcom/miui/systemui/mi17/KeyguardCardGate$State;->posted:J

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    cmp-long p0, v3, v5

    if-nez p0, :cond_1

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :cond_1
    monitor-exit v0

    return v2

    .line 55
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
