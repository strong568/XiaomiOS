.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4$2;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;->onBottomTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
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

    .line 205
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4$2;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 208
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4$2;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;

    iget-object v0, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    const/4 v1, 0x0

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->rebootMode(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V
    invoke-static {v0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$200(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V

    .line 209
    return-void
.end method
