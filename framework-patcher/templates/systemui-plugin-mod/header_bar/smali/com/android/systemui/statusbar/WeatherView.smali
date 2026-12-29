.class public Lcom/android/systemui/statusbar/WeatherView;
.super Landroid/widget/TextView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/statusbar/WeatherView$WeatherContentObserver;,
        Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;
    }
.end annotation


# static fields
.field private static final WEATHER_URI:Landroid/net/Uri;


# instance fields
.field private final NO_WEATHER:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation
.end field

.field private final mWeatherObserver:Landroid/database/ContentObserver;

.field private mWeatherRunnable:Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "content://weather/weather"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/statusbar/WeatherView;->WEATHER_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/statusbar/WeatherView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, -0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/systemui/statusbar/WeatherView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v0, " "

    iput-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->NO_WEATHER:Ljava/lang/String;

    new-instance v0, Lcom/android/systemui/statusbar/WeatherView$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/WeatherView$1;-><init>(Lcom/android/systemui/statusbar/WeatherView;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/statusbar/WeatherView$WeatherContentObserver;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/statusbar/WeatherView$WeatherContentObserver;-><init>(Lcom/android/systemui/statusbar/WeatherView;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherObserver:Landroid/database/ContentObserver;

    iput-object p1, p0, Lcom/android/systemui/statusbar/WeatherView;->mContext:Landroid/content/Context;

    new-instance v0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;-><init>(Lcom/android/systemui/statusbar/WeatherView;Lcom/android/systemui/statusbar/WeatherView$1;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherRunnable:Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/statusbar/WeatherView;->WEATHER_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    new-instance v0, Lcom/android/systemui/statusbar/WeatherView$OnClickListener;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/WeatherView$OnClickListener;-><init>(Lcom/android/systemui/statusbar/WeatherView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/WeatherView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/android/systemui/statusbar/WeatherView;->updateWeatherInfo()V

    return-void
.end method

.method static synthetic access$100()Landroid/net/Uri;
    .locals 1

    sget-object v0, Lcom/android/systemui/statusbar/WeatherView;->WEATHER_URI:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/systemui/statusbar/WeatherView;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/systemui/statusbar/WeatherView;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->NO_WEATHER:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/android/systemui/statusbar/WeatherView;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/systemui/statusbar/WeatherView;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/statusbar/WeatherView;->updateWeatherInfo()V

    return-void
.end method

.method static synthetic access$600(Lcom/android/systemui/statusbar/WeatherView;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/statusbar/WeatherView;->openWeatherApp()V

    return-void
.end method

.method private openWeatherApp()V
    .locals 7

    const-string v0, "com.miui.weather2"

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/WeatherView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v3, v0, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget-boolean v5, v5, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v5

    goto :goto_0

    :catch_0
    move-exception v5

    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    const-string v6, "com.miui.weather2.ActivityWeatherMain"

    invoke-virtual {v5, v0, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    invoke-virtual {v5, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_0
    const-string v0, "MIUI Weather not installed or disabled"

    invoke-static {v2, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    :goto_1
    return-void
.end method

.method private updateWeatherInfo()V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherRunnable:Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherRunnable:Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView;->mWeatherObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
