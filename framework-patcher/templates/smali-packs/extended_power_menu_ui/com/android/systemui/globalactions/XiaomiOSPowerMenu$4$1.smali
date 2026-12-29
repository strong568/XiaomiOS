.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4$1;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;->onTopTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;


# direct methods
.method constructor <init>(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4$1;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 198
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4$1;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;

    iget-object v0, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->triggerShutdown(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    invoke-static {v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$400(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    .line 199
    return-void
.end method
