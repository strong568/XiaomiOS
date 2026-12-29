.class public Lcom/android/systemui/statusbar/WeatherIcons;
.super Landroid/widget/ImageView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/statusbar/WeatherIcons$WeatherContentObserver;
    }
.end annotation


# instance fields
.field private SUNRISE:J

.field private SUNSET:J

.field private WEATHER_TYPE:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field mHandler:Landroid/os/Handler;

.field private final mWeatherObserver:Landroid/database/ContentObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/statusbar/WeatherIcons;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, -0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/systemui/statusbar/WeatherIcons;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p1, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mContext:Landroid/content/Context;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/statusbar/WeatherIcons$WeatherContentObserver;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/statusbar/WeatherIcons$WeatherContentObserver;-><init>(Lcom/android/systemui/statusbar/WeatherIcons;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mWeatherObserver:Landroid/database/ContentObserver;

    return-void
.end method

.method static synthetic access$500(Lcom/android/systemui/statusbar/WeatherIcons;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/statusbar/WeatherIcons;->updateWeatherInfo()V

    return-void
.end method

.method private isWeatherInstalled()Z
    .locals 7

    const-string v0, "com.miui.weather2"

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-boolean v4, v4, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v4

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private updateWeatherInfo()V
    .locals 9

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "content://weather/weather"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "weather_type"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/statusbar/WeatherIcons;->WEATHER_TYPE:Ljava/lang/String;

    const-string v2, "sunrise"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/android/systemui/statusbar/WeatherIcons;->SUNRISE:J

    const-string v2, "sunset"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/android/systemui/statusbar/WeatherIcons;->SUNSET:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_0
    if-eqz v1, :cond_1

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/WeatherIcons;->getImageFromAssets(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getCurrentMinuteTime(Lcom/android/systemui/statusbar/WeatherIcons;)I
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 p0, 0x3e8

    div-long v0, v0, p0

    const-wide/16 p0, 0x3c

    div-long v0, v0, p0

    const-wide/16 p0, 0x5a0

    rem-long v0, v0, p0

    long-to-int v0, v0

    return v0
.end method

.method public getImageFromAssets(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "weather/weather_icon_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherIcons;->WEATHER_TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/WeatherIcons;->isNight()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "_night.png"

    goto :goto_0

    :cond_0
    const-string v1, "_day.png"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public getSunriseMinuteTime(Lcom/android/systemui/statusbar/WeatherIcons;)I
    .locals 2

    iget-wide v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->SUNRISE:J

    const-wide/16 p0, 0x3e8

    div-long v0, v0, p0

    const-wide/16 p0, 0x3c

    div-long v0, v0, p0

    const-wide/16 p0, 0x5a0

    rem-long v0, v0, p0

    long-to-int v0, v0

    return v0
.end method

.method public getSunsetMinuteTime(Lcom/android/systemui/statusbar/WeatherIcons;)I
    .locals 2

    iget-wide v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->SUNSET:J

    const-wide/16 p0, 0x3e8

    div-long v0, v0, p0

    const-wide/16 p0, 0x3c

    div-long v0, v0, p0

    const-wide/16 p0, 0x5a0

    rem-long v0, v0, p0

    long-to-int v0, v0

    return v0
.end method

.method public isNight()Z
    .locals 5

    invoke-virtual {p0, p0}, Lcom/android/systemui/statusbar/WeatherIcons;->getCurrentMinuteTime(Lcom/android/systemui/statusbar/WeatherIcons;)I

    move-result v1

    invoke-virtual {p0, p0}, Lcom/android/systemui/statusbar/WeatherIcons;->getSunriseMinuteTime(Lcom/android/systemui/statusbar/WeatherIcons;)I

    move-result v2

    invoke-virtual {p0, p0}, Lcom/android/systemui/statusbar/WeatherIcons;->getSunsetMinuteTime(Lcom/android/systemui/statusbar/WeatherIcons;)I

    move-result v3

    if-lt v2, v3, :cond_1

    const/4 v0, 0x0

    if-gt v1, v2, :cond_0

    if-lt v1, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-lt v1, v2, :cond_2

    if-gt v1, v3, :cond_2

    const/4 v0, 0x0

    :cond_2
    :goto_0
    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 5

    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mContext:Landroid/content/Context;

    invoke-direct {p0}, Lcom/android/systemui/statusbar/WeatherIcons;->isWeatherInstalled()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/WeatherIcons;->getImageFromAssets(Landroid/content/Context;)V

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://weather/weather"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mWeatherObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-direct {p0}, Lcom/android/systemui/statusbar/WeatherIcons;->updateWeatherInfo()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherIcons;->mWeatherObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
