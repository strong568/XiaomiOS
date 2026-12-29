.class Lnothing/ducdeptrai/weather/HeaderWeather$7;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Lnothing/ducdeptrai/weather/HeaderWeather$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnothing/ducdeptrai/weather/HeaderWeather;-><init>(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/TextView;)V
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
    .line 258
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$7;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWeather(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V
    .locals 1

    .prologue
    .line 259
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$7;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-static {v0, p1}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$800(Lnothing/ducdeptrai/weather/HeaderWeather;Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V

    return-void
.end method
