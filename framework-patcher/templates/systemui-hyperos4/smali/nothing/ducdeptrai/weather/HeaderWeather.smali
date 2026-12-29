.class public final Lnothing/ducdeptrai/weather/HeaderWeather;
.super Ljava/lang/Object;
.source "HeaderWeather.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnothing/ducdeptrai/weather/HeaderWeather$Listener;,
        Lnothing/ducdeptrai/weather/HeaderWeather$Info;
    }
.end annotation


# static fields
.field private static final GAP_DP:F = 6.0f

.field public static final KEY:Ljava/lang/String; = "status_bar_show_weather"

.field private static final PKG:Ljava/lang/String; = "com.android.systemui"

.field private static final WEATHER_PKG:Ljava/lang/String; = "com.miui.weather2"

.field private static sBg:Landroid/os/Handler;

.field private static sCtx:Landroid/content/Context;

.field private static sEnabled:Z

.field private static final sEnabledObserver:Landroid/database/ContentObserver;

.field private static sInfo:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

.field private static final sListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lnothing/ducdeptrai/weather/HeaderWeather$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private static final sMain:Landroid/os/Handler;

.field private static sObservingWeather:Z

.field private static final sPkgReceiver:Landroid/content/BroadcastReceiver;

.field private static sRegistered:Z

.field private static sUri:Landroid/net/Uri;

.field private static final sWeatherObserver:Landroid/database/ContentObserver;


# instance fields
.field private available:Z

.field private final bigTime:Landroid/view/View;

.field private final box:Landroid/widget/LinearLayout;

.field private final city:Landroid/widget/TextView;

.field private final date:Landroid/widget/TextView;

.field private final glyph:Landroid/graphics/Rect;

.field private final header:Landroid/view/ViewGroup;

.field private final preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private syncPosted:Z

.field private final temp:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sMain:Landroid/os/Handler;

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    .line 60
    const/4 v0, 0x1

    sput-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabled:Z

    .line 65
    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$1;

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sMain:Landroid/os/Handler;

    invoke-direct {v0, v1}, Lnothing/ducdeptrai/weather/HeaderWeather$1;-><init>(Landroid/os/Handler;)V

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabledObserver:Landroid/database/ContentObserver;

    .line 68
    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$2;

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sMain:Landroid/os/Handler;

    invoke-direct {v0, v1}, Lnothing/ducdeptrai/weather/HeaderWeather$2;-><init>(Landroid/os/Handler;)V

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sWeatherObserver:Landroid/database/ContentObserver;

    .line 71
    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$3;

    invoke-direct {v0}, Lnothing/ducdeptrai/weather/HeaderWeather$3;-><init>()V

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sPkgReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private constructor <init>(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 7

    .prologue
    const/16 v6, 0x10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->glyph:Landroid/graphics/Rect;

    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$5;

    invoke-direct {v0, p0}, Lnothing/ducdeptrai/weather/HeaderWeather$5;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    iput-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->header:Landroid/view/ViewGroup;

    iput-object p4, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->date:Landroid/widget/TextView;

    iput-object p3, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->bigTime:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setId(I)V

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    instance-of v2, p2, Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const-string v3, "qs_control_header_button_margin_bottom"

    invoke-static {v0, v3}, Lnothing/ducdeptrai/weather/HeaderWeather;->dimen(Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_1

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_1
    :goto_0
    iget-object v3, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->makeText(Landroid/content/Context;Landroid/content/res/Resources;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->makeText(Landroid/content/Context;Landroid/content/res/Resources;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setId(I)V

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setId(I)V

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$6;

    invoke-direct {v0, p0}, Lnothing/ducdeptrai/weather/HeaderWeather$6;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    if-ltz v0, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_1
    invoke-virtual {p2, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$7;

    invoke-direct {v0, p0}, Lnothing/ducdeptrai/weather/HeaderWeather$7;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    new-instance v2, Lnothing/ducdeptrai/weather/HeaderWeather$8;

    invoke-direct {v2, p0, v0}, Lnothing/ducdeptrai/weather/HeaderWeather$8;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {v1, v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->addListener(Landroid/content/Context;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_3
    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$9;

    invoke-direct {v0, p0}, Lnothing/ducdeptrai/weather/HeaderWeather$9;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .prologue
    .line 40
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->readEnabled()V

    return-void
.end method

.method static synthetic access$100()V
    .locals 0

    .prologue
    .line 40
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->updateState()V

    return-void
.end method

.method static synthetic access$1000(Lnothing/ducdeptrai/weather/HeaderWeather;)Landroid/view/ViewTreeObserver$OnPreDrawListener;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    return-object v0
.end method

.method static synthetic access$1100(Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V
    .locals 0

    .prologue
    .line 40
    invoke-static {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->removeListener(Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V

    return-void
.end method

.method static synthetic access$1200(Lnothing/ducdeptrai/weather/HeaderWeather;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->syncLater()V

    return-void
.end method

.method static synthetic access$1302(Lnothing/ducdeptrai/weather/HeaderWeather;Z)Z
    .locals 0

    .prologue
    .line 40
    iput-boolean p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->syncPosted:Z

    return p1
.end method

.method static synthetic access$1400(Lnothing/ducdeptrai/weather/HeaderWeather;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->sync()V

    return-void
.end method

.method static synthetic access$200()V
    .locals 0

    .prologue
    .line 40
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->startQuery()V

    return-void
.end method

.method static synthetic access$302(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)Lnothing/ducdeptrai/weather/HeaderWeather$Info;
    .locals 0

    .prologue
    .line 40
    sput-object p0, Lnothing/ducdeptrai/weather/HeaderWeather;->sInfo:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    return-object p0
.end method

.method static synthetic access$400()V
    .locals 0

    .prologue
    .line 40
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->notifyListeners()V

    return-void
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 40
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sMain:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600(Lnothing/ducdeptrai/weather/HeaderWeather;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->syncAlpha()V

    return-void
.end method

.method static synthetic access$700(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 40
    invoke-static {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->openWeatherApp(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$800(Lnothing/ducdeptrai/weather/HeaderWeather;Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0, p1}, Lnothing/ducdeptrai/weather/HeaderWeather;->bind(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V

    return-void
.end method

.method static synthetic access$900(Landroid/content/Context;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V
    .locals 0

    .prologue
    .line 40
    invoke-static {p0, p1}, Lnothing/ducdeptrai/weather/HeaderWeather;->addListener(Landroid/content/Context;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V

    return-void
.end method

.method private static addListener(Landroid/content/Context;Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V
    .locals 1

    .prologue
    .line 79
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_0
    sput-object p0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    .line 80
    :cond_1
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->register()V

    .line 81
    :cond_2
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    :cond_3
    sget-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabled:Z

    if-eqz v0, :cond_4

    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sInfo:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    :goto_0
    invoke-interface {p1, v0}, Lnothing/ducdeptrai/weather/HeaderWeather$Listener;->onWeather(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V

    .line 83
    return-void

    .line 82
    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private alignToClock()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/high16 v6, 0x40000000    # 2.0f

    .line 355
    invoke-direct {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->syncAlpha()V

    .line 356
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->bigTime:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/TextView;

    if-nez v0, :cond_1

    .line 376
    :cond_0
    :goto_0
    return-void

    .line 357
    :cond_1
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->bigTime:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    .line 358
    invoke-virtual {v0}, Landroid/widget/TextView;->getBaseline()I

    move-result v1

    .line 359
    if-lez v1, :cond_0

    .line 360
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    const-string v3, "0"

    const/4 v4, 0x1

    iget-object v5, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->glyph:Landroid/graphics/Rect;

    invoke-virtual {v2, v3, v7, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 361
    invoke-virtual {v0}, Landroid/widget/TextView;->getTop()I

    move-result v2

    int-to-float v2, v2

    int-to-float v1, v1

    iget-object v3, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->glyph:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    sub-float/2addr v1, v3

    add-float/2addr v1, v2

    .line 362
    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getTop()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    add-float/2addr v2, v3

    .line 363
    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    .line 364
    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 367
    :cond_2
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 368
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 369
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 370
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->glyph:Landroid/graphics/Rect;

    invoke-virtual {v2, v1, v7, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 371
    invoke-virtual {v0}, Landroid/widget/TextView;->getLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/TextView;->getCompoundPaddingLeft()I

    move-result v0

    add-int/2addr v0, v1

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->glyph:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 372
    const/high16 v1, 0x40c00000    # 6.0f

    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    .line 373
    add-float/2addr v0, v1

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    .line 374
    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v1

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    goto/16 :goto_0
.end method

.method public static attach(Landroid/view/View;)V
    .locals 4

    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "big_time"

    invoke-static {v1, v2}, Lnothing/ducdeptrai/weather/HeaderWeather;->id(Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v0, "HeaderWeather"

    const-string v1, "big_time not found, weather skipped"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string v0, "notification_header_clock_container"

    invoke-static {v1, v0}, Lnothing/ducdeptrai/weather/HeaderWeather;->id(Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v3, v0, Landroid/view/ViewGroup;

    if-nez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v3, v0, Landroid/view/ViewGroup;

    if-nez v3, :cond_2

    const-string v0, "HeaderWeather"

    const-string v1, "clock container not found, weather skipped"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    check-cast v0, Landroid/view/ViewGroup;

    const-string v3, "date_time"

    invoke-static {v1, v3}, Lnothing/ducdeptrai/weather/HeaderWeather;->id(Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    new-instance v3, Lnothing/ducdeptrai/weather/HeaderWeather;

    invoke-direct {v3, p0, v0, v2, v1}, Lnothing/ducdeptrai/weather/HeaderWeather;-><init>(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/TextView;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private bind(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 299
    if-eqz p1, :cond_5

    .line 300
    iput-boolean v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->available:Z

    .line 301
    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    iget-object v3, p1, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->city:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->header:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v2

    if-ne v2, v0, :cond_3

    .line 303
    :goto_0
    iget v1, p1, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->unit:I

    if-nez v1, :cond_4

    const-string v1, "\u2109"

    .line 304
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 305
    iget-object v3, p1, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->desc:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, p1, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->desc:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    :cond_0
    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 307
    if-nez v0, :cond_1

    iget v3, p1, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->temp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 308
    :cond_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    if-eqz v0, :cond_2

    iget v0, p1, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->temp:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 310
    :cond_2
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    :goto_2
    invoke-direct {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->sync()V

    .line 317
    return-void

    :cond_3
    move v0, v1

    .line 302
    goto :goto_0

    .line 303
    :cond_4
    const-string v1, "\u2103"

    goto :goto_1

    .line 312
    :cond_5
    iput-boolean v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->available:Z

    .line 313
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2
.end method

.method private static dimen(Landroid/content/res/Resources;Ljava/lang/String;)I
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 398
    :try_start_0
    const-string v1, "dimen"

    const-string v2, "com.android.systemui"

    invoke-virtual {p0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 399
    if-eqz v1, :cond_0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 400
    :cond_0
    :goto_0
    return v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static id(Landroid/content/res/Resources;Ljava/lang/String;)I
    .locals 2

    .prologue
    .line 394
    const-string v0, "id"

    const-string v1, "com.android.systemui"

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static makeText(Landroid/content/Context;Landroid/content/res/Resources;)Landroid/widget/TextView;
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, -0x2

    .line 285
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 286
    const-string v0, "TextAppearance.QSControl.Date"

    const-string v2, "style"

    const-string v3, "com.android.systemui"

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 287
    if-nez v0, :cond_0

    const-string v0, "TextAppearance_QSControl_Date"

    const-string v2, "style"

    const-string v3, "com.android.systemui"

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 288
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 289
    :cond_1
    const/high16 v0, 0x41800000    # 16.0f

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 290
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 291
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 292
    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 293
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSelected(Z)V

    .line 294
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    return-object v1
.end method

.method private static notifyListeners()V
    .locals 3

    .prologue
    .line 197
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnothing/ducdeptrai/weather/HeaderWeather$Listener;

    sget-boolean v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabled:Z

    if-eqz v1, :cond_0

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sInfo:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    :goto_1
    invoke-interface {v0, v1}, Lnothing/ducdeptrai/weather/HeaderWeather$Listener;->onWeather(Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    .line 198
    :cond_1
    return-void
.end method

.method private static openWeatherApp(Landroid/content/Context;)V
    .locals 7

    .prologue
    .line 379
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 380
    const-string v1, "com.miui.weather2"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 381
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 382
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 384
    :try_start_0
    const-string v1, "com.android.systemui.plugins.ActivityStarter"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 385
    const-string v2, "com.miui.systemui.interfacesmanager.InterfacesImplManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getImpl"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/Class;

    aput-object v6, v4, v5

    .line 386
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 387
    const/4 v3, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 388
    const-string v3, "startActivity"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/content/Intent;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 392
    :goto_0
    return-void

    .line 390
    :catch_0
    move-exception v1

    .line 391
    :try_start_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private static readEnabled()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    .line 118
    :try_start_0
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "status_bar_show_weather"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    :goto_0
    sput-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabled:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    :goto_1
    return-void

    .line 118
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 119
    :catch_0
    move-exception v0

    sput-boolean v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabled:Z

    goto :goto_1
.end method

.method private static register()V
    .locals 4

    .prologue
    .line 91
    sget-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sRegistered:Z

    if-eqz v0, :cond_0

    .line 107
    :goto_0
    return-void

    .line 92
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sRegistered:Z

    .line 94
    :try_start_0
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "status_bar_show_weather"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    sget-object v3, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabledObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 97
    :goto_1
    :try_start_1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 98
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 99
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 101
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 102
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 103
    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    sget-object v2, Lnothing/ducdeptrai/weather/HeaderWeather;->sPkgReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 105
    :goto_2
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->readEnabled()V

    .line 106
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->updateState()V

    goto :goto_0

    .line 104
    :catch_0
    move-exception v0

    goto :goto_2

    .line 95
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method private static removeListener(Lnothing/ducdeptrai/weather/HeaderWeather$Listener;)V
    .locals 1

    .prologue
    .line 86
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 87
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->unregister()V

    .line 88
    :cond_0
    return-void
.end method

.method private static startQuery()V
    .locals 4

    .prologue
    .line 161
    sget-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sObservingWeather:Z

    if-nez v0, :cond_0

    .line 194
    :goto_0
    return-void

    .line 162
    :cond_0
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sBg:Landroid/os/Handler;

    if-nez v0, :cond_1

    .line 163
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "HeaderWeather"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 165
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sBg:Landroid/os/Handler;

    .line 167
    :cond_1
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 168
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->weatherUri()Landroid/net/Uri;

    move-result-object v1

    .line 169
    sget-object v2, Lnothing/ducdeptrai/weather/HeaderWeather;->sBg:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 170
    sget-object v2, Lnothing/ducdeptrai/weather/HeaderWeather;->sBg:Landroid/os/Handler;

    new-instance v3, Lnothing/ducdeptrai/weather/HeaderWeather$4;

    invoke-direct {v3, v0, v1}, Lnothing/ducdeptrai/weather/HeaderWeather$4;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method private sync()V
    .locals 3

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 330
    iget-object v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->header:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v0, :cond_3

    .line 331
    :goto_0
    iget-boolean v2, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->available:Z

    if-eqz v2, :cond_4

    if-eqz v0, :cond_4

    .line 332
    :goto_1
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 333
    :cond_0
    invoke-direct {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->alignToClock()V

    .line 334
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->date:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 335
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 336
    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    if-eq v1, v0, :cond_1

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->city:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 337
    :cond_1
    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    if-eq v1, v0, :cond_2

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->temp:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 339
    :cond_2
    return-void

    :cond_3
    move v0, v1

    .line 330
    goto :goto_0

    .line 331
    :cond_4
    const/16 v1, 0x8

    goto :goto_1
.end method

.method private syncAlpha()V
    .locals 3

    .prologue
    .line 346
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->date:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    .line 352
    :cond_0
    :goto_0
    return-void

    .line 347
    :cond_1
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getAlpha()F

    move-result v0

    .line 348
    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->date:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    move v2, v0

    :goto_1
    instance-of v0, v1, Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->header:Landroid/view/ViewGroup;

    if-eq v1, v0, :cond_2

    move-object v0, v1

    .line 349
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    mul-float/2addr v0, v2

    .line 348
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    move v2, v0

    goto :goto_1

    .line 351
    :cond_2
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    goto :goto_0
.end method

.method private syncLater()V
    .locals 2

    .prologue
    .line 322
    iget-boolean v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->syncPosted:Z

    if-eqz v0, :cond_0

    .line 327
    :goto_0
    return-void

    .line 323
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->syncPosted:Z

    .line 324
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather;->header:Landroid/view/ViewGroup;

    new-instance v1, Lnothing/ducdeptrai/weather/HeaderWeather$10;

    invoke-direct {v1, p0}, Lnothing/ducdeptrai/weather/HeaderWeather$10;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method private static unregister()V
    .locals 2

    .prologue
    .line 110
    sget-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sRegistered:Z

    if-nez v0, :cond_0

    .line 115
    :goto_0
    return-void

    .line 111
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sRegistered:Z

    .line 112
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->unregisterWeatherObserver()V

    .line 113
    :try_start_0
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabledObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 114
    :goto_1
    :try_start_1
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sPkgReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    .line 113
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method private static unregisterWeatherObserver()V
    .locals 2

    .prologue
    .line 155
    sget-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sObservingWeather:Z

    if-nez v0, :cond_0

    .line 158
    :goto_0
    return-void

    .line 156
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sObservingWeather:Z

    .line 157
    :try_start_0
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sWeatherObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static updateState()V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 133
    sget-boolean v2, Lnothing/ducdeptrai/weather/HeaderWeather;->sEnabled:Z

    if-eqz v2, :cond_0

    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->weatherUri()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 135
    :try_start_0
    sget-object v2, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 136
    const-string v3, "com.miui.weather2"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 137
    if-eqz v3, :cond_0

    iget-boolean v3, v3, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v3, :cond_0

    const-string v3, "weather"

    const v4, 0xc0e00

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v2

    if-eqz v2, :cond_0

    move v0, v1

    .line 140
    :cond_0
    :goto_0
    if-eqz v0, :cond_2

    .line 141
    sget-boolean v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sObservingWeather:Z

    if-nez v0, :cond_1

    .line 142
    sput-boolean v1, Lnothing/ducdeptrai/weather/HeaderWeather;->sObservingWeather:Z

    .line 143
    :try_start_1
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->weatherUri()Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    sget-object v3, Lnothing/ducdeptrai/weather/HeaderWeather;->sWeatherObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 146
    :cond_1
    :goto_1
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->startQuery()V

    .line 152
    :goto_2
    return-void

    .line 148
    :cond_2
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->unregisterWeatherObserver()V

    .line 149
    const/4 v0, 0x0

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sInfo:Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    .line 150
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->notifyListeners()V

    goto :goto_2

    .line 144
    :catch_0
    move-exception v0

    goto :goto_1

    .line 138
    :catch_1
    move-exception v2

    goto :goto_0
.end method

.method private static weatherUri()Landroid/net/Uri;
    .locals 2

    .prologue
    .line 123
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sUri:Landroid/net/Uri;

    if-eqz v0, :cond_1

    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sUri:Landroid/net/Uri;

    .line 128
    :cond_0
    :goto_0
    return-object v0

    .line 125
    :cond_1
    :try_start_0
    const-string v0, "miui.provider.Weather$LocalWeather"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 126
    const-string v1, "CONTENT_URI"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sUri:Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    :goto_1
    sget-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sUri:Landroid/net/Uri;

    if-nez v0, :cond_0

    const-string v0, "content://weather/actualWeatherData/1"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lnothing/ducdeptrai/weather/HeaderWeather;->sUri:Landroid/net/Uri;

    goto :goto_0

    .line 127
    :catch_0
    move-exception v0

    goto :goto_1
.end method
