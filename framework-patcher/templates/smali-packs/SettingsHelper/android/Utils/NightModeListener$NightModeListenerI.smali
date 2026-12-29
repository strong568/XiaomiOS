.class Landroid/Utils/NightModeListener$NightModeListenerI;
.super Landroid/Utils/NightModeListener;
.source "NightModeListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/Utils/NightModeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NightModeListenerI"
.end annotation


# instance fields
.field private final mUpdateReceivers:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap",
            "<",
            "Ljava/lang/Object;",
            "Landroid/Utils/NightModeListener$NightModeChangeListenr;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 6

    .prologue
    .line 30
    invoke-direct {p0}, Landroid/Utils/NightModeListener;-><init>()V

    .line 31
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    .line 32
    new-instance v1, Landroid/Utils/NightModeListener$NightModeListenerI$1;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-direct {v1, p0, v2}, Landroid/Utils/NightModeListener$NightModeListenerI$1;-><init>(Landroid/Utils/NightModeListener$NightModeListenerI;Landroid/os/Handler;)V

    .line 37
    .local v1, "mSettingsObserver":Landroid/database/ContentObserver;
    invoke-static {}, Landroid/preference/SettingsHelper;->getCon()Landroid/content/Context;

    move-result-object v0

    .line 38
    .local v0, "mContext":Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "ui_night_mode"

    invoke-static {v3}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 39
    return-void
.end method

.method synthetic constructor <init>(Landroid/Utils/NightModeListener$1;)V
    .registers 2
    .param p1, "x0"  # Landroid/Utils/NightModeListener$1;

    .prologue
    .line 27
    invoke-direct {p0}, Landroid/Utils/NightModeListener$NightModeListenerI;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/Utils/NightModeListener$NightModeListenerI;)V
    .registers 1
    .param p0, "x0"  # Landroid/Utils/NightModeListener$NightModeListenerI;

    .prologue
    .line 27
    invoke-direct {p0}, Landroid/Utils/NightModeListener$NightModeListenerI;->update()V

    return-void
.end method

.method private update()V
    .registers 4

    .prologue
    .line 56
    iget-object v2, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    monitor-enter v2

    .line 57
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_4
    :try_start_4
    iget-object v1, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_1a

    .line 58
    iget-object v1, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/Utils/NightModeListener$NightModeChangeListenr;

    invoke-interface {v1}, Landroid/Utils/NightModeListener$NightModeChangeListenr;->onNightModeChange()V

    .line 57
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 60
    :cond_1a
    monitor-exit v2

    .line 61
    return-void

    .line 60
    :catchall_1c
    move-exception v1

    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1c

    throw v1
.end method


# virtual methods
.method public removeNightModeChangeListener(Landroid/Utils/NightModeListener$NightModeChangeListenr;)V
    .registers 4
    .param p1, "receiver"  # Landroid/Utils/NightModeListener$NightModeChangeListenr;

    .prologue
    .line 50
    iget-object v1, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 51
    :try_start_3
    iget-object v0, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 52
    monitor-exit v1

    .line 53
    return-void

    .line 52
    :catchall_a
    move-exception v0

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public setNightModeChangeListener(Landroid/Utils/NightModeListener$NightModeChangeListenr;)V
    .registers 4
    .param p1, "receiver"  # Landroid/Utils/NightModeListener$NightModeChangeListenr;

    .prologue
    .line 43
    iget-object v1, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 44
    :try_start_3
    iget-object v0, p0, Landroid/Utils/NightModeListener$NightModeListenerI;->mUpdateReceivers:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    monitor-exit v1

    .line 46
    return-void

    .line 45
    :catchall_a
    move-exception v0

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0
.end method
