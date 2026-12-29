.class Lnothing/ducdeptrai/weather/HeaderWeather$4$1;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnothing/ducdeptrai/weather/HeaderWeather$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnothing/ducdeptrai/weather/HeaderWeather$4;

.field final synthetic val$result:Lnothing/ducdeptrai/weather/HeaderWeather$Info;


# direct methods
.method constructor <init>(Lnothing/ducdeptrai/weather/HeaderWeather$4;Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 189
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4$1;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather$4;

    iput-object p2, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4$1;->val$result:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4$1;->val$result:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    invoke-static {v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$302(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$400()V

    return-void
.end method
