.class public final Lcom/miui/systemui/mi17/ShadeNotificationPolicy;
.super Ljava/lang/Object;
.source "ShadeNotificationPolicy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static useOriginalCard(Landroid/app/Notification;)Z
    .locals 3
    .param p0, "notification"    # Landroid/app/Notification;

    .line 11
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "mi17.native.generated"

    .line 12
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "mi17.native.keepNotification"

    .line 13
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 14
    :catch_0
    move-exception v1

    .local v1, "ignored":Ljava/lang/RuntimeException;
    return v0

    .line 13
    .end local v1    # "ignored":Ljava/lang/RuntimeException;
    :cond_0
    nop

    .line 11
    :goto_0
    return v0
.end method
