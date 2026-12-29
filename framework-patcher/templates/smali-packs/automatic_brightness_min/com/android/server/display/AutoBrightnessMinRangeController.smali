.class public Lcom/android/server/display/AutoBrightnessMinRangeController;
.super Ljava/lang/Object;
.source "AutoBrightnessMinRangeController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;
    }
.end annotation


# instance fields
.field private brightnessController:Lcom/android/server/display/AutomaticBrightnessController;

.field private context:Landroid/content/Context;

.field private handler:Landroid/os/Handler;

.field private stokValue:F

.field private updateRunable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/android/server/display/AutomaticBrightnessController;)V
    .registers 4
    .param p1, "brightnessController"  # Lcom/android/server/display/AutomaticBrightnessController;

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lcom/android/server/display/AutoBrightnessMinRangeController$1;

    invoke-direct {v0, p0}, Lcom/android/server/display/AutoBrightnessMinRangeController$1;-><init>(Lcom/android/server/display/AutoBrightnessMinRangeController;)V

    iput-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->updateRunable:Ljava/lang/Runnable;

    .line 39
    iput-object p1, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->brightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 40
    invoke-virtual {p1}, Lcom/android/server/display/AutomaticBrightnessController;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->context:Landroid/content/Context;

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/android/server/display/AutomaticBrightnessController;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->handler:Landroid/os/Handler;

    .line 42
    invoke-virtual {p1}, Lcom/android/server/display/AutomaticBrightnessController;->getScreenBrightnessRangeMinimum()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->stokValue:F

    .line 43
    new-instance v0, Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;

    invoke-direct {v0, p0}, Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;-><init>(Lcom/android/server/display/AutoBrightnessMinRangeController;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;->onChange(Z)V

    .line 44
    return-void
.end method

.method static synthetic access$000(Lcom/android/server/display/AutoBrightnessMinRangeController;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"  # Lcom/android/server/display/AutoBrightnessMinRangeController;

    .prologue
    .line 10
    iget-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/server/display/AutoBrightnessMinRangeController;)Landroid/content/Context;
    .registers 2
    .param p0, "x0"  # Lcom/android/server/display/AutoBrightnessMinRangeController;

    .prologue
    .line 10
    iget-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->context:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method onSettingsChange()V
    .registers 5

    .prologue
    .line 48
    iget-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->updateRunable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 49
    iget-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->updateRunable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 50
    return-void
.end method

.method updateMinValue()V
    .registers 9

    .prologue
    .line 54
    const-string v5, "auto_brightnes_min_value"

    invoke-static {v5}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v4

    .line 55
    .local v4, "val":I
    iget v3, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->stokValue:F

    .line 56
    .local v3, "updateValue":F
    iget-object v5, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->brightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v5}, Lcom/android/server/display/AutomaticBrightnessController;->getBrightnessRangeController()Lcom/android/server/display/BrightnessRangeController;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v1

    .line 57
    .local v1, "max":F
    iget-object v5, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->brightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v5}, Lcom/android/server/display/AutomaticBrightnessController;->getBrightnessRangeController()Lcom/android/server/display/BrightnessRangeController;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMin()F

    move-result v2

    .line 58
    .local v2, "min":F
    sub-float v5, v1, v2

    const/high16 v6, 0x42c80000  # 100.0f

    div-float/2addr v5, v6

    int-to-float v6, v4

    const/high16 v7, 0x40800000  # 4.0f

    div-float/2addr v6, v7

    mul-float v0, v5, v6

    .line 60
    .local v0, "f":F
    const/16 v5, 0xa

    if-le v4, v5, :cond_36

    iget v5, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->stokValue:F

    cmpl-float v5, v0, v5

    if-ltz v5, :cond_36

    cmpg-float v5, v0, v1

    if-gtz v5, :cond_36

    .line 61
    move v3, v0

    .line 62
    :cond_36
    iget-object v5, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->brightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v5, v3}, Lcom/android/server/display/AutomaticBrightnessController;->setScreenBrightnessRangeMinimum(F)V

    .line 65
    iget-object v5, p0, Lcom/android/server/display/AutoBrightnessMinRangeController;->brightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v5}, Lcom/android/server/display/AutomaticBrightnessController;->getHandler()Landroid/os/Handler;

    move-result-object v5

    const/4 v6, 0x6

    invoke-virtual {v5, v6}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 66
    return-void
.end method
