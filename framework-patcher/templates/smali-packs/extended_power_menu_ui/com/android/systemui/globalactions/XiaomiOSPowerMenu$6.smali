.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$6;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->showOnMainThread(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;


# direct methods
.method constructor <init>(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$6;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 259
    const/4 p1, 0x0

    # setter for: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;
    invoke-static {p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$702(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 261
    :try_start_4
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$6;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    invoke-virtual {p1}, Lcom/android/systemui/globalactions/GlobalActionsComponent;->onGlobalActionsHidden()V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_a

    goto :goto_b

    .line 262
    :catchall_a
    move-exception p1

    :goto_b
    nop

    .line 263
    return-void
.end method
