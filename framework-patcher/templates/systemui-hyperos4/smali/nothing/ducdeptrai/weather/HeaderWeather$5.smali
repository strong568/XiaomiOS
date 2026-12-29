.class Lnothing/ducdeptrai/weather/HeaderWeather$5;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnothing/ducdeptrai/weather/HeaderWeather;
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
    .line 222
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$5;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 1

    .prologue
    .line 223
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$5;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-static {v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$600(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    const/4 v0, 0x1

    return v0
.end method
