.class Lcom/android/systemui/statusbar/WeatherView$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/statusbar/WeatherView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/statusbar/WeatherView;


# direct methods
.method constructor <init>(Lcom/android/systemui/statusbar/WeatherView;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/statusbar/WeatherView$1;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView$1;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, " "

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    invoke-virtual {v1, v2}, Lcom/android/systemui/statusbar/WeatherView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
