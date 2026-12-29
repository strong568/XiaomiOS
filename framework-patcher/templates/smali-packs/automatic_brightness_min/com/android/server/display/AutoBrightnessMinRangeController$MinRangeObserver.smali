.class Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;
.super Landroid/database/ContentObserver;
.source "AutoBrightnessMinRangeController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/AutoBrightnessMinRangeController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MinRangeObserver"
.end annotation


# instance fields
.field private controller:Lcom/android/server/display/AutoBrightnessMinRangeController;


# direct methods
.method public constructor <init>(Lcom/android/server/display/AutoBrightnessMinRangeController;)V
    .registers 5
    .param p1, "controller"  # Lcom/android/server/display/AutoBrightnessMinRangeController;

    .prologue
    .line 25
    invoke-static {p1}, Lcom/android/server/display/AutoBrightnessMinRangeController;->access$000(Lcom/android/server/display/AutoBrightnessMinRangeController;)Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 26
    iput-object p1, p0, Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;->controller:Lcom/android/server/display/AutoBrightnessMinRangeController;

    .line 27
    invoke-static {p1}, Lcom/android/server/display/AutoBrightnessMinRangeController;->access$100(Lcom/android/server/display/AutoBrightnessMinRangeController;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "auto_brightnes_min_value"

    .line 28
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    .line 27
    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 30
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3
    .param p1, "selfChange"  # Z

    .prologue
    .line 34
    iget-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController$MinRangeObserver;->controller:Lcom/android/server/display/AutoBrightnessMinRangeController;

    invoke-virtual {v0}, Lcom/android/server/display/AutoBrightnessMinRangeController;->onSettingsChange()V

    .line 35
    return-void
.end method
