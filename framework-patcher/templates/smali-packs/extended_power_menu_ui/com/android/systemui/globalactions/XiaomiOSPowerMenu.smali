.class public final Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;,
        Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;
    }
.end annotation


# static fields
.field private static final ICON_AIRPLANE:I = 0x5

.field private static final ICON_FASTBOOT:I = 0x1

.field private static final ICON_POWER:I = 0x3

.field private static final ICON_REBOOT:I = 0x4

.field private static final ICON_RECOVERY:I = 0x2

.field private static final ICON_SILENT:I = 0x6

.field private static sActiveDialog:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->showOnMainThread(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dismissAnimated(Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V
    .registers 2

    .line 51
    invoke-static {p0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->rebootMode(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 3

    .line 51
    invoke-static {p0, p1, p2}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dismissAndExec(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 1

    .line 51
    invoke-static {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->triggerShutdown(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;)Z
    .registers 1

    .line 51
    invoke-static {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->toggleAirplane(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/content/Context;)Z
    .registers 1

    .line 51
    invoke-static {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->toggleSilent(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$702(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 51
    sput-object p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private static applyWindowBlur(Landroid/view/Window;Landroid/view/WindowManager$LayoutParams;I)V
    .registers 9

    .line 465
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_7

    .line 466
    return-void

    .line 469
    :cond_7
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_9
    const-class v2, Landroid/view/Window;

    const-string v3, "setBackgroundBlurRadius"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 470
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_22
    .catchall {:try_start_9 .. :try_end_22} :catchall_23

    goto :goto_24

    .line 471
    :catchall_23
    move-exception p0

    :goto_24
    nop

    .line 473
    :try_start_25
    const-class p0, Landroid/view/WindowManager$LayoutParams;

    const-string v2, "setBlurBehindRadius"

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v0

    invoke-virtual {p0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 474
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catchall {:try_start_25 .. :try_end_3e} :catchall_3f

    goto :goto_40

    .line 475
    :catchall_3f
    move-exception p0

    :goto_40
    nop

    .line 476
    return-void
.end method

.method private static buildColumn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;II)Landroid/view/View;
    .registers 9

    .line 294
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 295
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 296
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 297
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 298
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 300
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 302
    iput p4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 303
    iput p5, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 304
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    invoke-static {p0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->makeLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    .line 307
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 309
    const/high16 p5, 0x41600000    # 14.0f

    invoke-static {p0, p5}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 310
    invoke-virtual {v0, p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42940000    # 74.0f

    invoke-static {p0, p4}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result p4

    const/high16 v1, 0x43910000    # 290.0f

    invoke-static {p0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {p1, p4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 313
    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    invoke-static {p0, p2}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->makeLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    .line 316
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 318
    invoke-static {p0, p5}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 319
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    return-object v0
.end method

.method private static dismissAndExec(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 5

    .line 358
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 359
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 360
    const-wide/16 v0, 0x8c

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;

    invoke-direct {v0, p0, p2}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    .line 361
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 370
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 376
    goto :goto_26

    .line 371
    :catchall_1c
    move-exception p1

    .line 373
    :try_start_1d
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    .line 374
    :goto_20
    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_20

    .line 375
    :goto_23
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 377
    :goto_26
    return-void
.end method

.method private static dismissAnimated(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 4

    .line 337
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 338
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 339
    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$7;

    invoke-direct {v0, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$7;-><init>(Landroid/app/Dialog;)V

    .line 340
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 348
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 353
    goto :goto_23

    .line 349
    :catchall_1c
    move-exception p1

    .line 351
    :try_start_1d
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    .line 352
    :goto_20
    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_20

    .line 354
    :goto_23
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 479
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 480
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static isAirplaneOn(Landroid/content/Context;)Z
    .registers 3

    .line 403
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "airplane_mode_on"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_f

    if-eqz p0, :cond_e

    const/4 v0, 0x1

    :cond_e
    return v0

    .line 404
    :catchall_f
    move-exception p0

    .line 405
    return v0
.end method

.method private static isSilentOn(Landroid/content/Context;)Z
    .registers 3

    .line 430
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 431
    if-eqz p0, :cond_15

    .line 432
    invoke-virtual {p0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_14

    const/4 v1, 0x2

    if-eq p0, v1, :cond_13

    const/4 v0, 0x1

    :cond_13
    return v0

    .line 434
    :catchall_14
    move-exception p0

    :cond_15
    nop

    .line 435
    return v0
.end method

.method private static makeLabel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 325
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    const p1, -0xf000001

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 328
    const/4 p1, 0x2

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 329
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 330
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 331
    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 v1, -0x80000000

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, p0, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 332
    return-object v0
.end method

.method private static rebootMode(Lcom/android/systemui/globalactions/GlobalActionsComponent;I)V
    .registers 2

    .line 394
    :try_start_0
    iget-object p0, p0, Lcom/android/systemui/globalactions/GlobalActionsComponent;->mBarService:Lcom/android/internal/statusbar/IStatusBarService;

    .line 395
    if-eqz p0, :cond_9

    .line 396
    invoke-interface {p0, p1}, Lcom/android/internal/statusbar/IStatusBarService;->reboot(I)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    goto :goto_9

    .line 398
    :catchall_8
    move-exception p0

    :cond_9
    :goto_9
    nop

    .line 399
    return-void
.end method

.method public static show(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z
    .registers 5

    .line 69
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 70
    return v0

    .line 73
    :cond_4
    :try_start_4
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v1

    .line 74
    if-nez v1, :cond_b

    .line 75
    return v0

    .line 77
    :cond_b
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;

    invoke-direct {v3, v1, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;-><init>(Landroid/app/Application;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1e

    .line 83
    const/4 p0, 0x1

    return p0

    .line 84
    :catchall_1e
    move-exception p0

    .line 85
    return v0
.end method

.method private static showOnMainThread(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 20

    .line 105
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    :try_start_4
    sget-object v1, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_11

    sget-object v1, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Dialog;

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    .line 106
    :goto_12
    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 107
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 110
    :cond_1d
    new-instance v9, Landroid/app/Dialog;

    const v1, 0x1030011

    invoke-direct {v9, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 111
    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 112
    invoke-virtual {v9, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 113
    invoke-virtual {v9, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 115
    invoke-virtual {v9}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v10

    .line 116
    const/4 v1, -0x1

    if-eqz v10, :cond_5a

    .line 117
    const v2, 0x106000d

    invoke-virtual {v10, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 118
    invoke-virtual {v10}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 119
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 120
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 121
    const/16 v3, 0x7d9

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 122
    const v3, 0x80306

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 127
    const v3, 0x3e8f5c29    # 0.28f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 128
    const/16 v3, 0x6e

    invoke-static {v10, v2, v3}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->applyWindowBlur(Landroid/view/Window;Landroid/view/WindowManager$LayoutParams;I)V

    .line 129
    invoke-virtual {v10, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 132
    :cond_5a
    const-string v2, "vi"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    .line 134
    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const v1, 0x5212161e

    invoke-virtual {v12, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 138
    new-instance v1, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;

    invoke-direct {v1, v9, v12}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;-><init>(Landroid/app/Dialog;Landroid/widget/FrameLayout;)V

    invoke-virtual {v12, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    const/16 v2, 0x11

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 148
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 149
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 150
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 152
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dp(Landroid/content/Context;F)I

    move-result v14

    .line 157
    new-instance v15, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;

    new-instance v7, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;

    invoke-direct {v7, v9, v12, v8}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$3;-><init>(Landroid/app/Dialog;Landroid/widget/FrameLayout;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v15

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;-><init>(Landroid/content/Context;IIZZLcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;)V

    .line 186
    new-instance v16, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;

    new-instance v7, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;

    invoke-direct {v7, v9, v12, v8}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$4;-><init>(Landroid/app/Dialog;Landroid/widget/FrameLayout;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    const/4 v3, 0x3

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;-><init>(Landroid/content/Context;IIZZLcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;)V

    .line 215
    new-instance v17, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;

    .line 219
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->isAirplaneOn(Landroid/content/Context;)Z

    move-result v5

    .line 220
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->isSilentOn(Landroid/content/Context;)Z

    move-result v6

    new-instance v7, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$5;

    invoke-direct {v7, v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$5;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x5

    const/4 v4, 0x6

    move-object/from16 v1, v17

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;-><init>(Landroid/content/Context;IIZZLcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;)V

    .line 237
    const-string v2, "Fastboot"

    const-string v3, "Recovery"

    div-int/lit8 v6, v14, 0x2

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-object v4, v15

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->buildColumn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    nop

    .line 240
    if-eqz v11, :cond_f8

    const-string v1, "T\u1eaft ngu\u1ed3n"

    goto :goto_fa

    :cond_f8
    const-string v1, "Power off"

    :goto_fa
    move-object v2, v1

    .line 241
    if-eqz v11, :cond_100

    const-string v1, "Kh\u1edfi \u0111\u1ed9ng l\u1ea1i"

    goto :goto_102

    :cond_100
    const-string v1, "Reboot"

    :goto_102
    move-object v3, v1

    div-int/lit8 v5, v14, 0x2

    div-int/lit8 v6, v14, 0x2

    .line 238
    move-object/from16 v1, p0

    move-object/from16 v4, v16

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->buildColumn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    nop

    .line 247
    if-eqz v11, :cond_118

    const-string v1, "M\u00e1y bay"

    goto :goto_11a

    :cond_118
    const-string v1, "Airplane"

    :goto_11a
    move-object v2, v1

    .line 248
    if-eqz v11, :cond_120

    const-string v1, "Im l\u1eb7ng"

    goto :goto_122

    :cond_120
    const-string v1, "Silent"

    :goto_122
    move-object v3, v1

    div-int/lit8 v5, v14, 0x2

    .line 245
    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v4, v17

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->buildColumn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    invoke-virtual {v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 254
    invoke-virtual {v9, v12}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 256
    new-instance v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$6;

    invoke-direct {v0, v8}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$6;-><init>(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    invoke-virtual {v9, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 267
    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 268
    const v0, 0x3f6b851f    # 0.92f

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 269
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setScaleY(F)V
    :try_end_14c
    .catchall {:try_start_4 .. :try_end_14c} :catchall_1a9

    .line 272
    :try_start_14c
    invoke-virtual {v9}, Landroid/app/Dialog;->show()V
    :try_end_14f
    .catchall {:try_start_14c .. :try_end_14f} :catchall_150

    .line 280
    goto :goto_161

    .line 273
    :catchall_150
    move-exception v0

    .line 274
    if-eqz v10, :cond_15e

    .line 275
    :try_start_153
    invoke-virtual {v10}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 276
    const/16 v1, 0x7d8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 277
    invoke-virtual {v10, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 279
    :cond_15e
    invoke-virtual {v9}, Landroid/app/Dialog;->show()V

    .line 282
    :goto_161
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v9}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;
    :try_end_168
    .catchall {:try_start_153 .. :try_end_168} :catchall_1a9

    .line 284
    :try_start_168
    invoke-virtual/range {p1 .. p1}, Lcom/android/systemui/globalactions/GlobalActionsComponent;->onGlobalActionsShown()V
    :try_end_16b
    .catchall {:try_start_168 .. :try_end_16b} :catchall_16c

    .line 285
    :goto_16b
    goto :goto_16e

    :catchall_16c
    move-exception v0

    goto :goto_16b

    .line 287
    :goto_16e
    :try_start_16e
    invoke-virtual {v12}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 288
    invoke-virtual {v13}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xf0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1a8
    .catchall {:try_start_16e .. :try_end_1a8} :catchall_1a9

    goto :goto_1aa

    .line 289
    :catchall_1a9
    move-exception v0

    :goto_1aa
    nop

    .line 290
    return-void
.end method

.method public static showOrHide(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z
    .registers 3

    .line 94
    :try_start_0
    sget-object v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->sActiveDialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    .line 95
    :goto_e
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 96
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1b

    .line 97
    const/4 p0, 0x1

    return p0

    .line 99
    :catchall_1b
    move-exception v0

    :cond_1c
    nop

    .line 100
    invoke-static {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->show(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z

    move-result p0

    return p0
.end method

.method private static toggleAirplane(Landroid/content/Context;)Z
    .registers 9

    .line 410
    invoke-static {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->isAirplaneOn(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 412
    const/4 v2, 0x0

    :try_start_7
    const-string v3, "connectivity"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 413
    if-eqz v3, :cond_2c

    .line 414
    const-class v4, Landroid/net/ConnectivityManager;

    const-string v5, "setAirplaneMode"

    new-array v6, v1, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 415
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_2b

    .line 416
    return v0

    .line 418
    :catchall_2b
    move-exception v3

    :cond_2c
    nop

    .line 420
    :try_start_2d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "airplane_mode_on"

    if-eqz v0, :cond_36

    goto :goto_37

    :cond_36
    move v1, v2

    :goto_37
    invoke-static {v3, v4, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 421
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 422
    const-string v2, "state"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 423
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_49
    .catchall {:try_start_2d .. :try_end_49} :catchall_4a

    goto :goto_4b

    .line 424
    :catchall_4a
    move-exception p0

    :goto_4b
    nop

    .line 425
    return v0
.end method

.method private static toggleSilent(Landroid/content/Context;)Z
    .registers 10

    .line 440
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 441
    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 442
    return v1

    .line 444
    :cond_c
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v2
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_45

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v2, v3, :cond_16

    move v2, v4

    goto :goto_17

    :cond_16
    move v2, v1

    .line 445
    :goto_17
    if-eqz v2, :cond_1a

    goto :goto_1b

    :cond_1a
    move v3, v1

    .line 447
    :goto_1b
    :try_start_1b
    const-class v5, Landroid/media/AudioManager;

    const-string v6, "setRingerModeInternal"

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v1

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 448
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catchall {:try_start_1b .. :try_end_34} :catchall_37

    .line 449
    xor-int/lit8 p0, v2, 0x1

    return p0

    .line 450
    :catchall_37
    move-exception v1

    .line 452
    :try_start_38
    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->setRingerMode(I)V
    :try_end_3b
    .catch Ljava/lang/SecurityException; {:try_start_38 .. :try_end_3b} :catch_3e
    .catchall {:try_start_38 .. :try_end_3b} :catchall_45

    .line 453
    xor-int/lit8 p0, v2, 0x1

    return p0

    .line 454
    :catch_3e
    move-exception v1

    .line 455
    if-nez v2, :cond_46

    .line 456
    :try_start_41
    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->setRingerMode(I)V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    .line 457
    return v4

    .line 460
    :catchall_45
    move-exception v0

    :cond_46
    nop

    .line 461
    invoke-static {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->isSilentOn(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static triggerShutdown(Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 2

    .line 381
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/GlobalActionsComponent;->shutdown()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 389
    goto :goto_f

    .line 382
    :catchall_4
    move-exception v0

    .line 384
    :try_start_5
    iget-object p0, p0, Lcom/android/systemui/globalactions/GlobalActionsComponent;->mBarService:Lcom/android/internal/statusbar/IStatusBarService;

    .line 385
    if-eqz p0, :cond_e

    .line 386
    invoke-interface {p0}, Lcom/android/internal/statusbar/IStatusBarService;->shutdown()V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    goto :goto_e

    .line 388
    :catchall_d
    move-exception p0

    :cond_e
    :goto_e
    nop

    .line 390
    :goto_f
    return-void
.end method
