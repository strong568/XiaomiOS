.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$2;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->onBottomTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;


# direct methods
.method constructor <init>(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 176
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$2;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 179
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3$2;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;

    iget-object v0, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    const/4 v1, 0x2

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->rebootMode(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V
    invoke-static {v0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$200(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V

    .line 180
    return-void
.end method
