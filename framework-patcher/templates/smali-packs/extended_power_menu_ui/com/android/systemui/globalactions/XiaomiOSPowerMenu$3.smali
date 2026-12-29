.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;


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

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$root:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/widget/FrameLayout;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$root:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBottomTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
    .registers 4

    .line 176
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$2;-><init>(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;)V

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dismissAndExec(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
    invoke-static {p1, v0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$300(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 182
    return-void
.end method

.method public onTopTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
    .registers 4

    .line 166
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$1;-><init>(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;)V

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dismissAndExec(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
    invoke-static {p1, v0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$300(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 172
    return-void
.end method
