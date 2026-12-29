.class public final Lcom/miui/systemui/mi17/OwnerPrivacyHost;
.super Ljava/lang/Object;
.source "OwnerPrivacyHost.java"


# static fields
.field private static final DEATH:Landroid/os/IBinder$DeathRecipient;

.field public static final KEY:Ljava/lang/String; = "heads_up_hide_sensitive_feature"

.field private static final MAIN:Landroid/os/Handler;

.field private static final RECHECK:Ljava/lang/Runnable;

.field private static final RELEASE:Ljava/lang/Runnable;

.field private static final TICK:Ljava/lang/Runnable;

.field private static final WATCHES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Runnable;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;>;"
        }
    .end annotation
.end field

.field private static binder:Landroid/os/IBinder;

.field private static blockedReason:Ljava/lang/String;

.field private static confirmedAt:J

.field private static confirmedUser:I

.field private static context:Landroid/content/Context;

.field private static gateReason:Ljava/lang/String;

.field private static issuingRequest:Z

.field private static keyguardCallback:Ljava/lang/Object;

.field private static lastCallbackAt:J

.field private static lastRequest:J

.field private static lastResultAt:J

.field private static lastSwitchOn:Z

.field private static maintenance:Z

.field private static manager:Ljava/lang/Object;

.field private static nativeSessionOwned:Z

.field private static pipeline:Ljava/lang/Object;

.field private static ready:Z

.field private static reason:Ljava/lang/String;

.field private static renewing:Z

.field private static sessionNotice:Z

.field private static sessionUser:I

.field private static ticking:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetWATCHES()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputticking(Z)V
    .locals 0

    sput-boolean p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ticking:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvalidate(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrequest(Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->request(Landroid/service/notification/StatusBarNotification;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    .line 18
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    .line 21
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    const-wide/16 v2, -0x2710

    sput-wide v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastRequest:J

    sput-wide v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    sput-wide v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastCallbackAt:J

    .line 22
    const/4 v0, -0x1

    sput v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    sput v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    .line 24
    const-string v0, ""

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blockedReason:Ljava/lang/String;

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gateReason:Ljava/lang/String;

    .line 26
    new-instance v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->DEATH:Landroid/os/IBinder$DeathRecipient;

    .line 157
    new-instance v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RELEASE:Ljava/lang/Runnable;

    .line 203
    new-instance v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RECHECK:Ljava/lang/Runnable;

    .line 239
    new-instance v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$3;

    invoke-direct {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$3;-><init>()V

    sput-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->TICK:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static algorithm()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    const-string v0, "com.miui.systemui.aon.MiAONManager$Companion"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->hostClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getRegisteredAlgoType"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static allowed(Landroid/service/notification/StatusBarNotification;)Z
    .locals 10
    .param p0, "source"    # Landroid/service/notification/StatusBarNotification;

    .line 64
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->on()Z

    move-result v0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    if-nez v0, :cond_0

    const-string v0, "feature_off"

    invoke-static {v3, v0, v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 66
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    sub-long/2addr v4, v6

    .line 67
    .local v4, "age":J
    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->generated(Landroid/service/notification/StatusBarNotification;)Z

    move-result v6

    if-nez v6, :cond_1

    return v0

    .line 68
    :cond_1
    sget-wide v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-gez v6, :cond_2

    const-string/jumbo v3, "unconfirmed"

    invoke-static {v0, v3, v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 69
    :cond_2
    cmp-long v6, v4, v8

    if-ltz v6, :cond_b

    const-wide/16 v6, 0x3e8

    cmp-long v6, v4, v6

    if-lez v6, :cond_3

    goto/16 :goto_3

    .line 70
    :cond_3
    sget v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v7

    if-ne v6, v7, :cond_a

    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v6

    sget v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    if-eq v6, v7, :cond_4

    goto :goto_2

    .line 71
    :cond_4
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->eligible()Z

    move-result v6

    if-nez v6, :cond_5

    const-string v3, "ineligible"

    invoke-static {v0, v3, v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 72
    :cond_5
    sget-object v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v7, "aonManager"

    invoke-static {v6, v7}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 73
    .local v6, "aon":Ljava/lang/Object;
    sget-object v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string/jumbo v8, "shouldHide"

    invoke-static {v7, v8}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 74
    .local v7, "nativeHide":Ljava/lang/Object;
    sget-boolean v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    if-eqz v8, :cond_6

    sget-boolean v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-eqz v8, :cond_6

    if-nez v7, :cond_6

    move v8, v3

    goto :goto_0

    :cond_6
    move v8, v0

    .line 75
    .local v8, "pending":Z
    :goto_0
    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v9, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    if-nez v8, :cond_7

    const-string/jumbo v3, "native_hidden"

    invoke-static {v0, v3, v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 76
    :cond_7
    const-string v9, "faceCheckListenerRegistered"

    invoke-static {v6, v9}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_8

    const-string v3, "listener_inactive"

    invoke-static {v0, v3, v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 77
    :cond_8
    if-eqz v8, :cond_9

    const-string/jumbo v9, "renewing_owner"

    goto :goto_1

    :cond_9
    const-string v9, "fresh_owner"

    :goto_1
    invoke-static {v3, v9, v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 70
    .end local v6    # "aon":Ljava/lang/Object;
    .end local v7    # "nativeHide":Ljava/lang/Object;
    .end local v8    # "pending":Z
    :cond_a
    :goto_2
    const-string/jumbo v3, "user_mismatch"

    invoke-static {v0, v3, v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0

    .line 69
    :cond_b
    :goto_3
    const-string v3, "expired"

    invoke-static {v0, v3, v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 78
    .end local v4    # "age":J
    :catch_0
    move-exception v3

    .local v3, "e":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gate_error_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gate(ZLjava/lang/String;J)Z

    move-result v0

    return v0
.end method

.method private static blocked(Ljava/lang/String;)Z
    .locals 2
    .param p0, "why"    # Ljava/lang/String;

    .line 46
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blockedReason:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blockedReason:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "masked reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MI17Privacy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p0, "o"    # Ljava/lang/Object;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .local v0, "m":Ljava/lang/reflect/Method;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method private static currentUser()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    const-string v0, "com.miui.systemui.utils.UserUtils"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->hostClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getCurrentUserId"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static deferPurge(Ljava/lang/Object;)Z
    .locals 17
    .param p0, "m"    # Ljava/lang/Object;

    .line 213
    move-object/from16 v1, p0

    const-string v2, "MI17Privacy"

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v0, v3, :cond_10

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z

    if-eqz v0, :cond_0

    const/16 v16, 0x0

    goto/16 :goto_7

    .line 215
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sget-wide v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    sub-long/2addr v5, v7

    .line 216
    .local v5, "age":J
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-wide/16 v7, 0x0

    if-ne v1, v0, :cond_c

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-eqz v0, :cond_c

    sget-wide v9, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    cmp-long v0, v9, v7

    if-ltz v0, :cond_c

    cmp-long v0, v5, v7

    if-ltz v0, :cond_c

    const-wide/16 v9, 0x3e8

    cmp-long v0, v5, v9

    if-gez v0, :cond_c

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->on()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->eligible()Z

    move-result v0

    if-eqz v0, :cond_c

    sget v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v3

    if-ne v0, v3, :cond_c

    const-string v0, "aonManager"

    invoke-static {v1, v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "faceCheckListenerRegistered"

    invoke-static {v0, v3}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v16, 0x0

    goto/16 :goto_4

    .line 220
    :cond_1
    const/4 v0, 0x0

    .line 221
    .local v0, "active":Z
    sget-object v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->pipeline:Ljava/lang/Object;

    const-string v7, "getAllNotifs"

    invoke-static {v3, v7}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    .line 222
    .local v3, "entries":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    new-instance v7, Ljava/util/ArrayList;

    sget-object v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/ref/WeakReference;

    .line 223
    .local v8, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;"
    invoke-virtual {v8}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/service/notification/StatusBarNotification;

    .line 224
    .local v11, "source":Landroid/service/notification/StatusBarNotification;
    invoke-static {v11}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->generated(Landroid/service/notification/StatusBarNotification;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-static {v11}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v12

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v13

    if-eq v12, v13, :cond_2

    const/16 v16, 0x0

    goto :goto_0

    .line 225
    :cond_2
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 226
    .local v13, "entry":Ljava/lang/Object;
    const-string v14, "mSbn"

    invoke-static {v13, v14}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/service/notification/StatusBarNotification;

    .line 227
    .local v14, "sbn":Landroid/service/notification/StatusBarNotification;
    if-eqz v14, :cond_3

    invoke-virtual {v11}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v15
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v16, 0x0

    :try_start_1
    invoke-virtual {v14}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {v14}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v4

    invoke-static {v11}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v15

    if-ne v4, v15, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/16 v16, 0x0

    .line 228
    .end local v13    # "entry":Ljava/lang/Object;
    .end local v14    # "sbn":Landroid/service/notification/StatusBarNotification;
    :cond_4
    goto :goto_1

    .line 225
    :cond_5
    const/16 v16, 0x0

    .line 229
    :goto_2
    if-eqz v0, :cond_6

    goto :goto_3

    .line 230
    .end local v8    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;"
    .end local v11    # "source":Landroid/service/notification/StatusBarNotification;
    :cond_6
    goto :goto_0

    .line 224
    .restart local v8    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;"
    .restart local v11    # "source":Landroid/service/notification/StatusBarNotification;
    :cond_7
    const/16 v16, 0x0

    goto :goto_0

    .line 222
    .end local v8    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;"
    .end local v11    # "source":Landroid/service/notification/StatusBarNotification;
    :cond_8
    const/16 v16, 0x0

    .line 231
    :goto_3
    if-nez v0, :cond_9

    const-string/jumbo v4, "purge_pass no_active_source"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v16

    .line 232
    :cond_9
    const-string v4, "mHandler"

    invoke-static {v1, v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    .local v4, "handler":Landroid/os/Handler;
    const-string/jumbo v7, "runnable"

    invoke-static {v1, v7}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Runnable;

    .line 233
    .local v7, "purge":Ljava/lang/Runnable;
    invoke-virtual {v4, v7}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 234
    invoke-virtual {v4, v7, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v8

    if-nez v8, :cond_a

    return v16

    .line 235
    :cond_a
    sget-boolean v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionNotice:Z

    const/4 v9, 0x1

    if-nez v8, :cond_b

    sput-boolean v9, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionNotice:Z

    const-string/jumbo v8, "owner_session_maintained"

    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    :cond_b
    return v9

    .line 216
    .end local v0    # "active":Z
    .end local v3    # "entries":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    .end local v4    # "handler":Landroid/os/Handler;
    .end local v7    # "purge":Ljava/lang/Runnable;
    :cond_c
    const/16 v16, 0x0

    .line 217
    :goto_4
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-nez v0, :cond_d

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "purge_pass ageMs="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    cmp-long v3, v3, v7

    if-gez v3, :cond_e

    const-wide/16 v3, -0x1

    goto :goto_5

    :cond_e
    move-wide v3, v5

    :goto_5
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " owned="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " watches="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0

    .line 218
    :cond_f
    return v16

    .line 237
    .end local v5    # "age":J
    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    const/16 v16, 0x0

    .local v0, "e":Ljava/lang/Throwable;
    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "session_keep_failed="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v16

    .line 213
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_10
    const/16 v16, 0x0

    :goto_7
    return v16
.end method

.method private static dispatch()V
    .locals 5

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .local v1, "r":Ljava/lang/Runnable;
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/RuntimeException;
    const-string v3, "MI17Privacy"

    const-string/jumbo v4, "view_update_failed"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .end local v1    # "r":Ljava/lang/Runnable;
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :cond_1
    return-void
.end method

.method private static eligible()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ready:Z

    if-eqz v0, :cond_b

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 49
    :cond_0
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ownerSupported()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->algorithm()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    goto/16 :goto_2

    .line 50
    :cond_1
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v1, "isAONOnlySupportLandscape"

    invoke-static {v0, v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const-string v0, "landscape_only"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 51
    :cond_2
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v1, "keyguardStateController"

    invoke-static {v0, v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "keyguard":Ljava/lang/Object;
    const-string v1, "mShowing"

    invoke-static {v0, v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "keyguard_showing"

    invoke-static {v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 52
    :cond_3
    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v2, "authController"

    invoke-static {v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "auth":Ljava/lang/Object;
    const-string v2, "mFaceProps"

    invoke-static {v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 53
    .local v2, "props":Ljava/lang/Object;
    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :cond_9

    move-object v3, v2

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    .line 54
    :cond_4
    const-string v3, "mFaceEnrolledForUser"

    invoke-static {v1, v3}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseBooleanArray;

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    if-nez v3, :cond_5

    const-string/jumbo v3, "owner_not_enrolled"

    invoke-static {v3}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v3

    return v3

    .line 55
    :cond_5
    sget-object v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v4, "aonManager"

    invoke-static {v3, v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "aon":Ljava/lang/Object;
    const-string/jumbo v4, "serviceConnected"

    invoke-static {v3, v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "aon_not_connected"

    invoke-static {v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v4

    return v4

    .line 56
    :cond_6
    const-string v4, "aonService"

    invoke-static {v3, v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "service":Ljava/lang/Object;
    if-nez v4, :cond_7

    const-string v5, "aon_service_missing"

    invoke-static {v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v5

    return v5

    .line 57
    :cond_7
    const-string v5, "asBinder"

    invoke-static {v4, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/IBinder;

    .local v5, "b":Landroid/os/IBinder;
    if-eqz v5, :cond_8

    invoke-interface {v5}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v6

    if-eqz v6, :cond_8

    const/4 v6, 0x1

    goto :goto_0

    :cond_8
    const/4 v6, 0x0

    :goto_0
    return v6

    .line 53
    .end local v3    # "aon":Ljava/lang/Object;
    .end local v4    # "service":Ljava/lang/Object;
    .end local v5    # "b":Landroid/os/IBinder;
    :cond_9
    :goto_1
    const-string v3, "face_sensor_unavailable"

    invoke-static {v3}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v3

    return v3

    .line 49
    .end local v0    # "keyguard":Ljava/lang/Object;
    .end local v1    # "auth":Ljava/lang/Object;
    .end local v2    # "props":Ljava/lang/Object;
    :cond_a
    :goto_2
    const-string/jumbo v0, "owner_algorithm_unavailable"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 48
    :cond_b
    :goto_3
    const-string v0, "host_not_ready"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->blocked(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static endNativeCheck()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 164
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v1, "mHandler"

    invoke-static {v0, v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    .local v0, "handler":Landroid/os/Handler;
    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string/jumbo v2, "runnable"

    invoke-static {v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 165
    .local v1, "purge":Ljava/lang/Runnable;
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 166
    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p0, "o"    # Ljava/lang/Object;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .local v0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .local v1, "f":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .end local v1    # "f":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v1

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 30
    .end local v0    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_0
    new-instance v0, Ljava/lang/NoSuchFieldException;

    invoke-direct {v0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static gate(ZLjava/lang/String;J)Z
    .locals 2
    .param p0, "value"    # Z
    .param p1, "why"    # Ljava/lang/String;
    .param p2, "age"    # J

    .line 60
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gateReason:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->gateReason:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "authorization="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " allowed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ageMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MI17Privacy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    :cond_0
    return p0
.end method

.method private static generated(Landroid/service/notification/StatusBarNotification;)Z
    .locals 3
    .param p0, "s"    # Landroid/service/notification/StatusBarNotification;

    .line 38
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget-object v1, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget-object v1, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "mi17.native.generated"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    :cond_0
    :goto_0
    return v0
.end method

.method private static hostClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public static install(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 13
    .param p0, "m"    # Ljava/lang/Object;
    .param p1, "p"    # Ljava/lang/Object;

    .line 81
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 82
    :cond_0
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    if-ne v0, p0, :cond_1

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->pipeline:Ljava/lang/Object;

    if-ne v0, p1, :cond_1

    return-void

    .line 83
    :cond_1
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v1, "MI17Privacy"

    if-eqz v0, :cond_2

    const-string v0, "host_reinstall_refused"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 84
    :cond_2
    sput-object p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    sput-object p1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->pipeline:Ljava/lang/Object;

    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    const/4 v0, -0x1

    sput v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    .line 86
    const/4 v0, 0x0

    :try_start_0
    const-string v4, "context"

    invoke-static {p0, v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    sput-object v4, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    .line 87
    sget-object v4, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "heads_up_hide_sensitive_feature"

    invoke-static {v5}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    new-instance v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost$1;

    sget-object v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    invoke-direct {v6, v7}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$1;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v4, v5, v0, v6}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 88
    new-instance v4, Lcom/miui/systemui/mi17/OwnerPrivacyHost$2;

    invoke-direct {v4}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$2;-><init>()V

    .line 89
    .local v4, "screen":Landroid/content/BroadcastReceiver;
    new-instance v5, Landroid/content/IntentFilter;

    invoke-direct {v5}, Landroid/content/IntentFilter;-><init>()V

    .local v5, "filter":Landroid/content/IntentFilter;
    const-string v6, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v6, "android.intent.action.SCREEN_ON"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v6, "android.intent.action.USER_PRESENT"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v6, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v6, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 90
    sget-object v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    const/4 v7, 0x4

    invoke-virtual {v6, v4, v5, v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 91
    const-string v6, "keyguardStateController"

    invoke-static {p0, v6}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 92
    .local v6, "keyguard":Ljava/lang/Object;
    const-string v7, "com.android.systemui.statusbar.policy.KeyguardStateController$Callback"

    invoke-static {v7}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->hostClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 93
    .local v7, "callback":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v7}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Class;

    aput-object v7, v10, v0

    new-instance v11, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda6;

    invoke-direct {v11}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v8, v10, v11}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v8

    sput-object v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->keyguardCallback:Ljava/lang/Object;

    .line 97
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v10, "addCallback"

    new-array v11, v9, [Ljava/lang/Class;

    const-class v12, Ljava/lang/Object;

    aput-object v12, v11, v0

    invoke-virtual {v8, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .local v8, "add":Ljava/lang/reflect/Method;
    sget-object v10, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->keyguardCallback:Ljava/lang/Object;

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sput-boolean v9, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ready:Z

    const-string v9, "host_ready"

    invoke-static {v1, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    nop

    .end local v4    # "screen":Landroid/content/BroadcastReceiver;
    .end local v5    # "filter":Landroid/content/IntentFilter;
    .end local v6    # "keyguard":Ljava/lang/Object;
    .end local v7    # "callback":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v8    # "add":Ljava/lang/reflect/Method;
    goto :goto_0

    :catch_0
    move-exception v4

    .local v4, "e":Ljava/lang/Throwable;
    sput-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ready:Z

    sput-wide v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "host_setup_failed="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .end local v4    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public static invalidate()V
    .locals 2

    .line 134
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-void

    .line 135
    :cond_0
    const-string/jumbo v0, "native_unregister"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    .line 136
    return-void
.end method

.method private static invalidate(Ljava/lang/String;)V
    .locals 6
    .param p0, "why"    # Ljava/lang/String;

    .line 138
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 139
    :cond_0
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    const-string v1, "MI17Privacy"

    if-nez v0, :cond_1

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalidate="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    :cond_2
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z

    if-nez v0, :cond_3

    const-string/jumbo v0, "native_unregister"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    move v0, v2

    .line 141
    .local v0, "stopPending":Z
    :goto_0
    const-wide/16 v3, -0x1

    sput-wide v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    const/4 v5, -0x1

    sput v5, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    sput v5, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    sput-wide v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    sput-boolean v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    sput-boolean v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionNotice:Z

    sput-boolean v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    .line 142
    sget-object v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RECHECK:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 143
    if-eqz v0, :cond_4

    :try_start_0
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->endNativeCheck()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Throwable;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cleanup_failed="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    .end local v2    # "e":Ljava/lang/Throwable;
    :cond_4
    :goto_1
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->dispatch()V

    .line 145
    return-void
.end method

.method static synthetic lambda$install$1(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .param p0, "m"    # Ljava/lang/Object;
    .param p1, "p"    # Ljava/lang/Object;

    .line 81
    invoke-static {p0, p1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->install(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$2(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "proxy"    # Ljava/lang/Object;
    .param p1, "method"    # Ljava/lang/reflect/Method;
    .param p2, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 94
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hashCode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "equals"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    aget-object v1, p2, v0

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v0, "MI17PrivacyCallback"

    return-object v0

    .line 95
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "keyguard_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$invalidate$5(Ljava/lang/String;)V
    .locals 0
    .param p0, "why"    # Ljava/lang/String;

    .line 138
    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$requested$3(Ljava/lang/Object;)V
    .locals 0
    .param p0, "m"    # Ljava/lang/Object;

    .line 103
    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->requested(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$result$4(Ljava/lang/Object;ZLjava/lang/Integer;)V
    .locals 0
    .param p0, "m"    # Ljava/lang/Object;
    .param p1, "hide"    # Z
    .param p2, "failureOrCount"    # Ljava/lang/Integer;

    .line 112
    invoke-static {p0, p1, p2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->result(Ljava/lang/Object;ZLjava/lang/Integer;)V

    return-void
.end method

.method static synthetic lambda$static$0()V
    .locals 0

    .line 26
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate()V

    return-void
.end method

.method static synthetic lambda$static$8()V
    .locals 4

    .line 158
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 159
    :cond_0
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    .local v0, "pending":Z
    const-string/jumbo v1, "no_visible_island"

    invoke-static {v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    .line 160
    if-nez v0, :cond_1

    :try_start_0
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->endNativeCheck()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cleanup_failed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MI17Privacy"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    .end local v1    # "e":Ljava/lang/Throwable;
    :cond_1
    :goto_0
    return-void

    .line 158
    .end local v0    # "pending":Z
    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$static$9()V
    .locals 3

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 205
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;"
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/StatusBarNotification;

    .local v2, "source":Landroid/service/notification/StatusBarNotification;
    if-eqz v2, :cond_0

    invoke-static {v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->request(Landroid/service/notification/StatusBarNotification;)V

    .line 206
    .end local v1    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;"
    .end local v2    # "source":Landroid/service/notification/StatusBarNotification;
    :cond_0
    goto :goto_0

    .line 207
    :cond_1
    return-void
.end method

.method static synthetic lambda$unwatch$7(Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "update"    # Ljava/lang/Runnable;

    .line 153
    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->unwatch(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$watch$6(Landroid/service/notification/StatusBarNotification;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "source"    # Landroid/service/notification/StatusBarNotification;
    .param p1, "update"    # Ljava/lang/Runnable;

    .line 147
    invoke-static {p0, p1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->watch(Landroid/service/notification/StatusBarNotification;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static on()Z
    .locals 3

    .line 40
    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    if-nez v1, :cond_0

    return v0

    .line 41
    :cond_0
    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "heads_up_hide_sensitive_feature"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 42
    .local v1, "raw":Ljava/lang/String;
    if-nez v1, :cond_1

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastSwitchOn:Z

    return v0

    .line 43
    :cond_1
    const-string v2, "0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    move v2, v0

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    sput-boolean v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastSwitchOn:Z

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastSwitchOn:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 44
    .end local v1    # "raw":Ljava/lang/String;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/RuntimeException;
    sput-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastSwitchOn:Z

    return v0
.end method

.method private static ownerSupported()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    const-string v0, "com.miui.systemui.aon.MiAONManager$Companion"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->hostClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "isFeaturedDeviceOwnerFacesAvailable"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static request(Landroid/service/notification/StatusBarNotification;)V
    .locals 18
    .param p0, "source"    # Landroid/service/notification/StatusBarNotification;

    .line 169
    const-string v1, "faceCheckListenerRegistered"

    const-string v2, "entry_wait"

    const-string v3, "MI17Privacy"

    const/4 v4, 0x0

    :try_start_0
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->on()Z

    move-result v0

    if-eqz v0, :cond_11

    if-eqz p0, :cond_11

    invoke-static/range {p0 .. p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v0

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v5

    if-ne v0, v5, :cond_11

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->eligible()Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->pipeline:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 170
    :cond_0
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string v5, "aonManager"

    invoke-static {v0, v5}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    .line 171
    .local v5, "aon":Ljava/lang/Object;
    const-string v0, "aonService"

    invoke-static {v5, v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v6, "asBinder"

    invoke-static {v0, v6}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    move-object v6, v0

    .line 172
    .local v6, "service":Landroid/os/IBinder;
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->binder:Landroid/os/IBinder;

    if-eq v0, v6, :cond_2

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->binder:Landroid/os/IBinder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v0, :cond_1

    :try_start_1
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->binder:Landroid/os/IBinder;

    sget-object v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->DEATH:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v7, v4}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    :try_start_2
    sput-object v6, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->binder:Landroid/os/IBinder;

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->DEATH:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v6, v0, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 173
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 174
    .local v7, "now":J
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    const-wide/16 v9, 0x3e8

    if-eqz v0, :cond_4

    .line 175
    sget-wide v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastRequest:J

    sub-long v0, v7, v0

    cmp-long v0, v0, v9

    if-ltz v0, :cond_3

    const-string/jumbo v0, "renewal_timeout"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    .line 176
    :cond_3
    return-void

    .line 178
    :cond_4
    invoke-static {v5, v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    move v11, v0

    .line 179
    .local v11, "registered":Z
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    const-string/jumbo v12, "shouldHide"

    invoke-static {v0, v12}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    .line 180
    .local v12, "nativeHide":Ljava/lang/Object;
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-eqz v0, :cond_5

    sget-wide v14, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    const-wide/16 v16, 0x0

    cmp-long v0, v14, v16

    if-ltz v0, :cond_5

    sget-wide v14, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    sub-long v14, v7, v14

    const-wide/16 v16, 0x64

    cmp-long v0, v14, v16

    if-ltz v0, :cond_5

    instance-of v0, v12, Ljava/lang/Boolean;

    if-eqz v0, :cond_5

    if-eqz v11, :cond_5

    const/4 v0, 0x1

    goto :goto_1

    :cond_5
    move v0, v4

    :goto_1
    move v14, v0

    .line 181
    .local v14, "renew":Z
    if-nez v14, :cond_7

    if-nez v12, :cond_6

    if-nez v11, :cond_6

    sget-wide v15, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastRequest:J

    sub-long v15, v7, v15

    cmp-long v0, v15, v9

    if-gez v0, :cond_7

    :cond_6
    return-void

    .line 182
    :cond_7
    const/4 v0, 0x0

    .line 183
    .local v0, "found":Ljava/lang/Object;
    sget-object v9, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->pipeline:Ljava/lang/Object;

    const-string v10, "getAllNotifs"

    invoke-static {v9, v10}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 184
    .local v10, "entry":Ljava/lang/Object;
    const-string v15, "mSbn"

    invoke-static {v10, v15}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/service/notification/StatusBarNotification;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_2

    .line 185
    .local v15, "sbn":Landroid/service/notification/StatusBarNotification;
    if-eqz v15, :cond_8

    move/from16 v16, v4

    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    const/16 v17, 0x1

    invoke-virtual {v15}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-static {v15}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v4

    invoke-static/range {p0 .. p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->user(Landroid/service/notification/StatusBarNotification;)I

    move-result v13

    if-ne v4, v13, :cond_9

    move-object v0, v10

    move-object v4, v0

    goto :goto_3

    :cond_8
    move/from16 v16, v4

    const/16 v17, 0x1

    .line 186
    .end local v10    # "entry":Ljava/lang/Object;
    .end local v15    # "sbn":Landroid/service/notification/StatusBarNotification;
    :cond_9
    move/from16 v4, v16

    goto :goto_2

    .line 183
    :cond_a
    move/from16 v16, v4

    const/16 v17, 0x1

    move-object v4, v0

    .line 187
    .end local v0    # "found":Ljava/lang/Object;
    .local v4, "found":Ljava/lang/Object;
    :goto_3
    if-nez v4, :cond_c

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    sput-object v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    return-void

    .line 188
    :cond_c
    if-eqz v14, :cond_e

    .line 189
    sput-boolean v17, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    sput-boolean v17, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_1

    .line 190
    :try_start_4
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->endNativeCheck()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z

    .line 191
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->on()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->eligible()Z

    move-result v0

    if-eqz v0, :cond_d

    sget v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v2

    if-ne v0, v2, :cond_d

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-eqz v0, :cond_d

    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    if-nez v0, :cond_e

    :cond_d
    const-string/jumbo v0, "renewal_cancelled"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    return-void

    .line 190
    :catchall_0
    move-exception v0

    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z

    .end local p0    # "source":Landroid/service/notification/StatusBarNotification;
    throw v0

    .line 193
    .restart local p0    # "source":Landroid/service/notification/StatusBarNotification;
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    sput-wide v9, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastRequest:J

    if-eqz v14, :cond_f

    const-string/jumbo v0, "owner_check_renewal"

    goto :goto_4

    :cond_f
    const-string/jumbo v0, "owner_check_requested"

    :goto_4
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    sput-boolean v17, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionNotice:Z

    sput-boolean v17, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->issuingRequest:Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_5} :catch_1

    .line 195
    :try_start_6
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string/jumbo v2, "requestAonResult"

    move/from16 v9, v17

    new-array v9, v9, [Ljava/lang/Class;

    const-string v10, "com.android.systemui.statusbar.notification.collection.NotificationEntry"

    invoke-static {v10}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->hostClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    aput-object v10, v9, v16

    invoke-virtual {v0, v2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v0, v2, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 196
    :try_start_7
    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->issuingRequest:Z

    .line 197
    invoke-static {v5, v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_10

    const-string/jumbo v0, "registration_failed"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    .line 201
    .end local v4    # "found":Ljava/lang/Object;
    .end local v5    # "aon":Ljava/lang/Object;
    .end local v6    # "service":Landroid/os/IBinder;
    .end local v7    # "now":J
    .end local v11    # "registered":Z
    .end local v12    # "nativeHide":Ljava/lang/Object;
    .end local v14    # "renew":Z
    :cond_10
    goto :goto_7

    .line 196
    .restart local v4    # "found":Ljava/lang/Object;
    .restart local v5    # "aon":Ljava/lang/Object;
    .restart local v6    # "service":Landroid/os/IBinder;
    .restart local v7    # "now":J
    .restart local v11    # "registered":Z
    .restart local v12    # "nativeHide":Ljava/lang/Object;
    .restart local v14    # "renew":Z
    :catchall_1
    move-exception v0

    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->issuingRequest:Z

    .end local p0    # "source":Landroid/service/notification/StatusBarNotification;
    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_1

    .line 198
    .end local v4    # "found":Ljava/lang/Object;
    .end local v5    # "aon":Ljava/lang/Object;
    .end local v6    # "service":Landroid/os/IBinder;
    .end local v7    # "now":J
    .end local v11    # "registered":Z
    .end local v12    # "nativeHide":Ljava/lang/Object;
    .end local v14    # "renew":Z
    .restart local p0    # "source":Landroid/service/notification/StatusBarNotification;
    :catch_1
    move-exception v0

    goto :goto_6

    .line 169
    :cond_11
    :goto_5
    return-void

    .line 198
    :catch_2
    move-exception v0

    move/from16 v16, v4

    .line 199
    .local v0, "e":Ljava/lang/Throwable;
    :goto_6
    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->maintenance:Z

    sput-boolean v16, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->issuingRequest:Z

    const-string/jumbo v1, "request_failed"

    invoke-static {v1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate(Ljava/lang/String;)V

    .line 200
    sget-object v2, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    sput-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "request_failed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_12
    :goto_7
    return-void
.end method

.method public static requested(Ljava/lang/Object;)V
    .locals 5
    .param p0, "m"    # Ljava/lang/Object;

    .line 103
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 104
    :cond_0
    const/4 v0, -0x1

    const-wide/16 v1, -0x1

    :try_start_0
    sget-object v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    if-ne p0, v3, :cond_3

    const-string/jumbo v3, "shouldHide"

    invoke-static {p0, v3}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    .line 105
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v3

    sput v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    .line 106
    sget-boolean v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    if-eqz v3, :cond_1

    sget-boolean v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->issuingRequest:Z

    if-nez v3, :cond_3

    :cond_1
    sput-wide v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    sput v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    sput-wide v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    sget-boolean v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->issuingRequest:Z

    const/4 v4, 0x0

    if-nez v3, :cond_2

    sput-boolean v4, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    :cond_2
    sput-boolean v4, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    :cond_3
    goto :goto_0

    :catch_0
    move-exception v3

    .local v3, "e":Ljava/lang/Throwable;
    sput v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    sput-wide v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    .line 109
    .end local v3    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public static result(Ljava/lang/Object;ZLjava/lang/Integer;)V
    .locals 12
    .param p0, "m"    # Ljava/lang/Object;
    .param p1, "hide"    # Z
    .param p2, "failureOrCount"    # Ljava/lang/Integer;

    .line 112
    const-string v0, "MI17Privacy"

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_0

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;ZLjava/lang/Integer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 113
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .local v1, "callbackNow":J
    sget-wide v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastCallbackAt:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const-wide/16 v7, -0x1

    if-gez v3, :cond_1

    move-wide v3, v7

    goto :goto_0

    :cond_1
    sget-wide v3, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastCallbackAt:J

    sub-long v3, v1, v3

    .local v3, "gap":J
    :goto_0
    sput-wide v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastCallbackAt:J

    .line 114
    sput-wide v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    const/4 v9, -0x1

    sput v9, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    sput-wide v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    const/4 v7, 0x0

    sput-boolean v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->renewing:Z

    .line 116
    :try_start_0
    sget-object v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    if-ne p0, v8, :cond_2

    if-nez p2, :cond_2

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->on()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->eligible()Z

    move-result v8

    if-eqz v8, :cond_2

    sget v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->sessionUser:I

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v9

    if-ne v8, v9, :cond_2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    const-string/jumbo v9, "shouldHide"

    invoke-static {p0, v9}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const-string v8, "aonManager"

    invoke-static {p0, v8}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    const-string v9, "faceCheckListenerRegistered"

    invoke-static {v8, v9}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 119
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sput-wide v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    .line 120
    if-nez p1, :cond_2

    sget-wide v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    sput-wide v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->currentUser()I

    move-result v8

    sput v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedUser:I

    .line 122
    :cond_2
    sget-object v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->manager:Ljava/lang/Object;

    if-ne p0, v8, :cond_6

    sget-boolean v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-nez v8, :cond_3

    sget-object v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "aon_frame hide="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " failure="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    if-eqz p2, :cond_4

    move v10, v9

    goto :goto_1

    :cond_4
    move v10, v7

    :goto_1
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " accepted="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-wide v10, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    cmp-long v10, v10, v5

    if-ltz v10, :cond_5

    move v7, v9

    :cond_5
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " gapMs="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :cond_6
    sget-wide v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->confirmedAt:J

    cmp-long v7, v7, v5

    if-ltz v7, :cond_7

    const-string/jumbo v7, "owner_confirmed"

    goto :goto_2

    :cond_7
    const-string/jumbo v7, "owner_hidden"

    .line 124
    .local v7, "next":Ljava/lang/String;
    :goto_2
    sget-object v8, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    sput-object v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->reason:Ljava/lang/String;

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    .end local v7    # "next":Ljava/lang/String;
    :cond_8
    goto :goto_3

    :catch_0
    move-exception v7

    .local v7, "e":Ljava/lang/Throwable;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "owner_result_failed="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    .end local v7    # "e":Ljava/lang/Throwable;
    :goto_3
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->dispatch()V

    .line 127
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RECHECK:Ljava/lang/Runnable;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 128
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->nativeSessionOwned:Z

    if-eqz v0, :cond_9

    sget-wide v7, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lastResultAt:J

    cmp-long v0, v7, v5

    if-ltz v0, :cond_9

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v5, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RECHECK:Ljava/lang/Runnable;

    const-wide/16 v6, 0x64

    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    :cond_9
    return-void
.end method

.method public static unwatch(Ljava/lang/Runnable;)V
    .locals 2
    .param p0, "update"    # Ljava/lang/Runnable;

    .line 153
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 154
    :cond_0
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RELEASE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RELEASE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 156
    :cond_1
    return-void
.end method

.method private static user(Landroid/service/notification/StatusBarNotification;)I
    .locals 4
    .param p0, "s"    # Landroid/service/notification/StatusBarNotification;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    const-class v0, Landroid/os/UserHandle;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getIdentifier"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static watch(Landroid/service/notification/StatusBarNotification;Ljava/lang/Runnable;)V
    .locals 2
    .param p0, "source"    # Landroid/service/notification/StatusBarNotification;
    .param p1, "update"    # Ljava/lang/Runnable;

    .line 147
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda9;-><init>(Landroid/service/notification/StatusBarNotification;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 148
    :cond_0
    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->generated(Landroid/service/notification/StatusBarNotification;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 149
    :cond_1
    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->WATCHES:Ljava/util/Map;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->RELEASE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 150
    sget-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ticking:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->ticking:Z

    sget-object v0, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->TICK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 151
    :cond_2
    return-void
.end method
