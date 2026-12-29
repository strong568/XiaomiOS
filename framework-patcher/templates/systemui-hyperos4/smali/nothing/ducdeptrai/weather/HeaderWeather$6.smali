.class Lnothing/ducdeptrai/weather/HeaderWeather$6;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    .line 249
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$6;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 250
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$700(Landroid/content/Context;)V

    return-void
.end method
