.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView$1;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->springBack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;


# direct methods
.method constructor <init>(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 570
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView$1;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 573
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView$1;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F
    invoke-static {v0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->access$802(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;F)F

    .line 574
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView$1;->this$0:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;

    invoke-virtual {p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->invalidate()V

    .line 575
    return-void
.end method
