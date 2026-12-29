.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$5;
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
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 221
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$5;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBottomTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
    .registers 3

    .line 231
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$5;->val$ctx:Landroid/content/Context;

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->toggleSilent(Landroid/content/Context;)Z
    invoke-static {v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$600(Landroid/content/Context;)Z

    move-result v0

    .line 232
    invoke-virtual {p1, v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->setBottomActive(Z)V

    .line 233
    invoke-virtual {p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->springBack()V

    .line 234
    return-void
.end method

.method public onTopTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
    .registers 3

    .line 224
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$5;->val$ctx:Landroid/content/Context;

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->toggleAirplane(Landroid/content/Context;)Z
    invoke-static {v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$500(Landroid/content/Context;)Z

    move-result v0

    .line 225
    invoke-virtual {p1, v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->setTopActive(Z)V

    .line 226
    invoke-virtual {p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->springBack()V

    .line 227
    return-void
.end method
