.class final Lcom/miui/systemui/mi17/KeyguardCardGate$State;
.super Ljava/lang/Object;
.source "KeyguardCardGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miui/systemui/mi17/KeyguardCardGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final notification:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Notification;",
            ">;"
        }
    .end annotation
.end field

.field final posted:J


# direct methods
.method constructor <init>(Landroid/service/notification/StatusBarNotification;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/miui/systemui/mi17/KeyguardCardGate$State;->posted:J

    .line 24
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/miui/systemui/mi17/KeyguardCardGate$State;->notification:Ljava/lang/ref/WeakReference;

    .line 25
    return-void
.end method
