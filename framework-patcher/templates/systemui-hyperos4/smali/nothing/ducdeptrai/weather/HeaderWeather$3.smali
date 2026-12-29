.class Lnothing/ducdeptrai/weather/HeaderWeather$3;
.super Landroid/content/BroadcastReceiver;
.source "HeaderWeather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnothing/ducdeptrai/weather/HeaderWeather;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 71
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 73
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 74
    if-eqz v0, :cond_0

    const-string v1, "com.miui.weather2"

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$100()V

    .line 75
    :cond_0
    return-void
.end method
