.class final Lcom/mod/dualsignal/DualSignal$BarsDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "DualSignal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mod/dualsignal/DualSignal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BarsDrawable"
.end annotation


# static fields
.field private static final BOTTOM_H:F = 1.2f

.field private static final GAP_X:F = 0.75f

.field private static final GAP_Y:F = 0.5f

.field private static final OFFSET_Y_DP:F = -0.2f

.field private static final PAD:F = 0.13f

.field private static final TOP_H:[F

.field private static final U:F = 0.127f


# instance fields
.field private alpha:I

.field private final bottom:I

.field private final color:I

.field private final paint:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final size:I

.field private final top:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 466
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->TOP_H:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3fb00000    # 1.375f
        0x40080000    # 2.125f
        0x40300000    # 2.75f
        0x40600000    # 3.5f
    .end array-data
.end method

.method constructor <init>(IIII)V
    .locals 2

    .prologue
    .line 456
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 452
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->paint:Landroid/graphics/Paint;

    .line 453
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->r:Landroid/graphics/RectF;

    .line 454
    const/16 v0, 0xff

    iput v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->alpha:I

    .line 457
    iput p1, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->top:I

    iput p2, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->bottom:I

    iput p3, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->color:I

    iput p4, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->size:I

    .line 458
    return-void
.end method

.method private static bars(I)I
    .locals 2

    .prologue
    const/4 v0, 0x4

    .line 505
    const/4 v1, 0x3

    if-lt p0, v1, :cond_1

    add-int/lit8 v1, p0, -0x1

    .line 506
    :goto_0
    if-gez v1, :cond_2

    const/4 v0, 0x0

    :cond_0
    :goto_1
    return v0

    :cond_1
    move v1, p0

    .line 505
    goto :goto_0

    .line 506
    :cond_2
    if-gt v1, v0, :cond_0

    move v0, v1

    goto :goto_1
.end method

.method private c(Landroid/graphics/Canvas;F)V
    .locals 2

    .prologue
    .line 501
    iget-object v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .prologue
    .line 475
    invoke-virtual {p0}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 476
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    .line 477
    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-lez v3, :cond_0

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_1

    .line 499
    :cond_0
    return-void

    .line 478
    :cond_1
    iget v3, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->size:I

    int-to-float v3, v3

    const v4, 0x3e020c4a    # 0.127f

    mul-float/2addr v3, v4

    .line 479
    sget-object v4, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->TOP_H:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    const v5, 0x3f99999a    # 1.2f

    add-float/2addr v4, v5

    mul-float/2addr v4, v3

    .line 480
    const/high16 v5, 0x40c80000    # 6.25f

    mul-float/2addr v5, v3

    .line 481
    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    sub-float/2addr v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    add-float/2addr v1, v6

    iget v4, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->size:I

    int-to-float v4, v4

    const v6, -0x41b33333    # -0.2f

    mul-float/2addr v4, v6

    const/high16 v6, 0x41a00000    # 20.0f

    div-float/2addr v4, v6

    add-float/2addr v1, v4

    .line 482
    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    sub-float/2addr v2, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    add-float v4, v0, v2

    .line 483
    const v0, 0x3e99999a    # 0.3f

    mul-float v5, v3, v0

    .line 484
    sget-object v0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->TOP_H:[F

    const/4 v2, 0x3

    aget v0, v0, v2

    mul-float/2addr v0, v3

    add-float v6, v1, v0

    .line 485
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    add-float v7, v6, v0

    .line 487
    iget v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->color:I

    ushr-int/lit8 v0, v0, 0x18

    iget v1, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->alpha:I

    mul-int/2addr v0, v1

    div-int/lit16 v1, v0, 0xff

    .line 488
    iget v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->color:I

    const v2, 0xffffff

    and-int v8, v0, v2

    .line 489
    iget v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->top:I

    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->bars(I)I

    move-result v9

    iget v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->bottom:I

    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->bars(I)I

    move-result v10

    .line 490
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/4 v0, 0x4

    if-ge v2, v0, :cond_0

    .line 491
    int-to-float v0, v2

    mul-float/2addr v0, v3

    const/high16 v11, 0x3fe00000    # 1.75f

    mul-float/2addr v0, v11

    add-float v11, v4, v0

    .line 492
    iget-object v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->r:Landroid/graphics/RectF;

    sget-object v12, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->TOP_H:[F

    aget v12, v12, v2

    mul-float/2addr v12, v3

    sub-float v12, v6, v12

    add-float v13, v11, v3

    invoke-virtual {v0, v11, v12, v13, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 493
    iget-object v12, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->paint:Landroid/graphics/Paint;

    if-ge v2, v9, :cond_2

    move v0, v1

    :goto_1
    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v8

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 494
    invoke-direct {p0, p1, v5}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->c(Landroid/graphics/Canvas;F)V

    .line 495
    iget-object v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->r:Landroid/graphics/RectF;

    add-float v12, v11, v3

    const v13, 0x3f99999a    # 1.2f

    mul-float/2addr v13, v3

    add-float/2addr v13, v7

    invoke-virtual {v0, v11, v7, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 496
    iget-object v11, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->paint:Landroid/graphics/Paint;

    if-ge v2, v10, :cond_3

    move v0, v1

    :goto_2
    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v8

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 497
    invoke-direct {p0, p1, v5}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->c(Landroid/graphics/Canvas;F)V

    .line 490
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    .line 493
    :cond_2
    mul-int/lit8 v0, v1, 0x26

    div-int/lit8 v0, v0, 0x64

    goto :goto_1

    .line 496
    :cond_3
    mul-int/lit8 v0, v1, 0x26

    div-int/lit8 v0, v0, 0x64

    goto :goto_2
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .prologue
    .line 471
    iget v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 2

    .prologue
    .line 472
    iget v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->size:I

    int-to-float v0, v0

    const v1, 0x3f86e148

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 511
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .prologue
    .line 509
    iput p1, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->alpha:I

    invoke-virtual {p0}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .prologue
    .line 510
    iget-object v0, p0, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/mod/dualsignal/DualSignal$BarsDrawable;->invalidateSelf()V

    return-void
.end method
