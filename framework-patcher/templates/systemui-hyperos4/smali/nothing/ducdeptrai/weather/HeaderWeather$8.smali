.class Lnothing/ducdeptrai/weather/HeaderWeather$8;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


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

.field final synthetic val$listener:Lnothing/ducdeptrai/weather/HeaderWeather$Listener;


# direct methods
.method constructor <init>(Lnothing/ducdeptrai/weather/HeaderWeather;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 261
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$8;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    iput-object p2, p0, Lnothing/ducdeptrai/weather/HeaderWeather$8;->val$listener:Lnothing/ducdeptrai/weather/HeaderWeather$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 263
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$8;->val$listener:Lnothing/ducdeptrai/weather/HeaderWeather$Listener;

    invoke-static {v0, v1}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$900(Landroid/content/Context;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V

    .line 264
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$8;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-static {v1}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$1000(Lnothing/ducdeptrai/weather/HeaderWeather;)Landroid/view/ViewTreeObserver$OnPreDrawListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 265
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 267
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$8;->val$listener:Lnothing/ducdeptrai/weather/HeaderWeather$Listener;

    invoke-static {v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$1100(Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V

    .line 268
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$8;->this$0:Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-static {v1}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$1000(Lnothing/ducdeptrai/weather/HeaderWeather;)Landroid/view/ViewTreeObserver$OnPreDrawListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 269
    return-void
.end method
