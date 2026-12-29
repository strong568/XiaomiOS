.class Lcom/android/systemui/statusbar/WeatherIcons$WeatherContentObserver;
.super Landroid/database/ContentObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/statusbar/WeatherIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WeatherContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/statusbar/WeatherIcons;


# direct methods
.method public constructor <init>(Lcom/android/systemui/statusbar/WeatherIcons;Landroid/os/Handler;)V
    .locals 1

    iput-object p1, p0, Lcom/android/systemui/statusbar/WeatherIcons$WeatherContentObserver;->this$0:Lcom/android/systemui/statusbar/WeatherIcons;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherIcons$WeatherContentObserver;->this$0:Lcom/android/systemui/statusbar/WeatherIcons;

    invoke-static {v0}, Lcom/android/systemui/statusbar/WeatherIcons;->access$500(Lcom/android/systemui/statusbar/WeatherIcons;)V

    return-void
.end method
