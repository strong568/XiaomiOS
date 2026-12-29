.class Lnothing/ducdeptrai/weather/HeaderWeather$2;
.super Landroid/database/ContentObserver;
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
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 68
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 0

    .prologue
    .line 69
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$200()V

    return-void
.end method
