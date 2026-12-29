.class Lcom/miui/systemui/mi17/OwnerPrivacyHost$3;
.super Ljava/lang/Object;
.source "OwnerPrivacyHost.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miui/systemui/mi17/OwnerPrivacyHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 240
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfputticking(Z)V

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfgetWATCHES()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 242
    .local v1, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Runnable;Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    .local v2, "r":Ljava/lang/Runnable;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/StatusBarNotification;

    .local v3, "s":Landroid/service/notification/StatusBarNotification;
    if-nez v2, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    if-nez v3, :cond_1

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfgetWATCHES()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 244
    :cond_1
    :try_start_0
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .local v4, "failure":Ljava/lang/RuntimeException;
    const-string v5, "MI17Privacy"

    const-string/jumbo v6, "watch_update_failed"

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .end local v4    # "failure":Ljava/lang/RuntimeException;
    :goto_1
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfgetWATCHES()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$smrequest(Landroid/service/notification/StatusBarNotification;)V

    .line 245
    .end local v1    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Runnable;Ljava/lang/ref/WeakReference<Landroid/service/notification/StatusBarNotification;>;>;"
    .end local v2    # "r":Ljava/lang/Runnable;
    .end local v3    # "s":Landroid/service/notification/StatusBarNotification;
    :cond_2
    goto :goto_0

    .line 246
    :cond_3
    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfgetWATCHES()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfputticking(Z)V

    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 247
    :cond_4
    return-void
.end method
