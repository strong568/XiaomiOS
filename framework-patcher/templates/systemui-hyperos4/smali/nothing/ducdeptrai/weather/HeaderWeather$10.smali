.class Lnothing/ducdeptrai/weather/HeaderWeather$10;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnothing/ducdeptrai/weather/HeaderWeather;->syncLater()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnothing/ducdeptrai/weather/HeaderWeather;


# direct methods
.method constructor <init>(Lnothing/ducdeptrai/weather/HeaderWeather;)V
    .locals 0

    .prologue
    .line 324
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$10;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 325
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$10;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$1302(Lnothing/ducdeptrai/weather/HeaderWeather;Z)Z

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$10;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-static {v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$1400(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    return-void
.end method
