.class public final Lcom/mod/dualsignal/RoundedBarsDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "RoundedBarsDrawable.java"


# static fields
.field private static final GAP_X:F = 1.05f

.field private static final GAP_Y:F = 0.65f

.field private static final HEIGHTS:[F

.field private static final PAD:F = 0.1f

.field private static final U:F = 0.12f


# instance fields
.field private alpha:I

.field private final bottom:I

.field private final color:I

.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private final size:I

.field private final top:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mod/dualsignal/RoundedBarsDrawable;->HEIGHTS:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f99999a    # 1.2f
        0x3feccccd    # 1.85f
        0x401ccccd    # 2.45f
        0x40400000    # 3.0f
    .end array-data
.end method

.method public constructor <init>(IIII)V
    .locals 2

    .line 18
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->paint:Landroid/graphics/Paint;

    .line 16
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->rect:Landroid/graphics/RectF;

    .line 17
    const/16 v0, 0xff

    iput v0, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->alpha:I

    .line 18
    iput p1, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->top:I

    iput p2, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->bottom:I

    iput p3, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->color:I

    iput p4, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->size:I

    return-void
.end method

.method private static bars(I)I
    .locals 1

    .line 20
    const/4 v0, 0x3

    if-lt p0, v0, :cond_0

    add-int/lit8 p0, p0, -0x1

    :cond_0
    const/4 v0, 0x4

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static inkHeightForSize(I)F
    .locals 2

    .line 19
    int-to-float p0, p0

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr p0, v0

    sget-object v0, Lcom/mod/dualsignal/RoundedBarsDrawable;->HEIGHTS:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    const v1, 0x3f266666    # 0.65f

    add-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    mul-float/2addr p0, v0

    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 24
    invoke-virtual {p0}, Lcom/mod/dualsignal/RoundedBarsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_4

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto/16 :goto_3

    .line 25
    :cond_0
    sget-object v3, Lcom/mod/dualsignal/RoundedBarsDrawable;->HEIGHTS:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    const v5, 0x3f266666    # 0.65f

    add-float/2addr v3, v5

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v3, v6

    .line 26
    iget v6, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->size:I

    int-to-float v6, v6

    const v7, 0x3df5c28f    # 0.12f

    mul-float/2addr v6, v7

    div-float v7, v1, v3

    const v8, 0x40e4cccc    # 7.1499996f

    div-float v9, v2, v8

    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 27
    iget v7, v0, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    mul-float/2addr v8, v6

    sub-float/2addr v2, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v2, v8

    add-float/2addr v7, v2

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    mul-float/2addr v3, v6

    sub-float/2addr v1, v3

    div-float/2addr v1, v8

    add-float/2addr v0, v1

    .line 28
    sget-object v1, Lcom/mod/dualsignal/RoundedBarsDrawable;->HEIGHTS:[F

    aget v1, v1, v4

    mul-float/2addr v1, v6

    add-float/2addr v0, v1

    mul-float/2addr v5, v6

    add-float/2addr v5, v0

    div-float v1, v6, v8

    .line 29
    iget v2, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->color:I

    ushr-int/lit8 v2, v2, 0x18

    iget v3, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->alpha:I

    mul-int/2addr v2, v3

    div-int/lit16 v2, v2, 0xff

    iget v3, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->color:I

    const v4, 0xffffff

    and-int/2addr v3, v4

    .line 30
    iget v4, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->top:I

    invoke-static {v4}, Lcom/mod/dualsignal/RoundedBarsDrawable;->bars(I)I

    move-result v4

    iget v8, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->bottom:I

    invoke-static {v8}, Lcom/mod/dualsignal/RoundedBarsDrawable;->bars(I)I

    move-result v8

    .line 31
    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x4

    if-ge v9, v10, :cond_3

    .line 32
    int-to-float v10, v9

    mul-float/2addr v10, v6

    const v11, 0x40033333    # 2.05f

    mul-float/2addr v10, v11

    add-float/2addr v10, v7

    .line 33
    iget-object v11, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->paint:Landroid/graphics/Paint;

    if-ge v9, v4, :cond_1

    move v12, v2

    goto :goto_1

    :cond_1
    mul-int/lit8 v12, v2, 0x26

    div-int/lit8 v12, v12, 0x64

    :goto_1
    shl-int/lit8 v12, v12, 0x18

    or-int/2addr v12, v3

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    iget-object v11, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->rect:Landroid/graphics/RectF;

    sget-object v12, Lcom/mod/dualsignal/RoundedBarsDrawable;->HEIGHTS:[F

    aget v12, v12, v9

    mul-float/2addr v12, v6

    sub-float v12, v0, v12

    add-float v13, v10, v6

    invoke-virtual {v11, v10, v12, v13, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v11, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->rect:Landroid/graphics/RectF;

    iget-object v12, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v1, v1, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 35
    iget-object v11, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->paint:Landroid/graphics/Paint;

    if-ge v9, v8, :cond_2

    move v12, v2

    goto :goto_2

    :cond_2
    mul-int/lit8 v12, v2, 0x26

    div-int/lit8 v12, v12, 0x64

    :goto_2
    shl-int/lit8 v12, v12, 0x18

    or-int/2addr v12, v3

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget-object v11, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->rect:Landroid/graphics/RectF;

    add-float v12, v5, v6

    invoke-virtual {v11, v10, v5, v13, v12}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v10, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->rect:Landroid/graphics/RectF;

    iget-object v11, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v1, v1, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 31
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 38
    :cond_3
    return-void

    .line 24
    :cond_4
    :goto_3
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 2

    .line 22
    iget v0, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->size:I

    int-to-float v0, v0

    const v1, 0x3f876c8b    # 1.058f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 41
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 39
    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->alpha:I

    invoke-virtual {p0}, Lcom/mod/dualsignal/RoundedBarsDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mod/dualsignal/RoundedBarsDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/mod/dualsignal/RoundedBarsDrawable;->invalidateSelf()V

    return-void
.end method
