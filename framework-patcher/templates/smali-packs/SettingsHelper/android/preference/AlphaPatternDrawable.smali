.class public Landroid/preference/AlphaPatternDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "AlphaPatternDrawable.java"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintGray:Landroid/graphics/Paint;

.field private mPaintWhite:Landroid/graphics/Paint;

.field private mRectangleSize:I

.field private numRectanglesHorizontal:I

.field private numRectanglesVertical:I


# direct methods
.method public constructor <init>(I)V
    .registers 4
    .param p1, "rectangleSize"  # I

    .prologue
    .line 53
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 39
    const/16 v0, 0xa

    iput v0, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/AlphaPatternDrawable;->mPaint:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/AlphaPatternDrawable;->mPaintWhite:Landroid/graphics/Paint;

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/AlphaPatternDrawable;->mPaintGray:Landroid/graphics/Paint;

    .line 54
    iput p1, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    .line 55
    iget-object v0, p0, Landroid/preference/AlphaPatternDrawable;->mPaintWhite:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    iget-object v0, p0, Landroid/preference/AlphaPatternDrawable;->mPaintGray:Landroid/graphics/Paint;

    const v1, -0x343435

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    return-void
.end method

.method private generatePatternBitmap()V
    .registers 12

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 102
    invoke-virtual {p0}, Landroid/preference/AlphaPatternDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    if-lez v6, :cond_16

    invoke-virtual {p0}, Landroid/preference/AlphaPatternDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    if-gtz v6, :cond_17

    .line 133
    :cond_16
    :goto_16
    return-void

    .line 106
    :cond_17
    invoke-virtual {p0}, Landroid/preference/AlphaPatternDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {p0}, Landroid/preference/AlphaPatternDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v9, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 107
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v6, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 109
    .local v0, "canvas":Landroid/graphics/Canvas;
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 112
    .local v4, "r":Landroid/graphics/Rect;
    const/4 v5, 0x1

    .line 113
    .local v5, "verticalStartWhite":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3d
    iget v6, p0, Landroid/preference/AlphaPatternDrawable;->numRectanglesVertical:I

    if-gt v1, v6, :cond_79

    .line 115
    move v2, v5

    .line 116
    .local v2, "isWhite":Z
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_43
    iget v6, p0, Landroid/preference/AlphaPatternDrawable;->numRectanglesHorizontal:I

    if-gt v3, v6, :cond_71

    .line 118
    iget v6, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    mul-int/2addr v6, v1

    iput v6, v4, Landroid/graphics/Rect;->top:I

    .line 119
    iget v6, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    mul-int/2addr v6, v3

    iput v6, v4, Landroid/graphics/Rect;->left:I

    .line 120
    iget v6, v4, Landroid/graphics/Rect;->top:I

    iget v9, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    add-int/2addr v6, v9

    iput v6, v4, Landroid/graphics/Rect;->bottom:I

    .line 121
    iget v6, v4, Landroid/graphics/Rect;->left:I

    iget v9, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    add-int/2addr v6, v9

    iput v6, v4, Landroid/graphics/Rect;->right:I

    .line 123
    if-eqz v2, :cond_6c

    iget-object v6, p0, Landroid/preference/AlphaPatternDrawable;->mPaintWhite:Landroid/graphics/Paint;

    :goto_63
    invoke-virtual {v0, v4, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 125
    if-nez v2, :cond_6f

    move v2, v7

    .line 116
    :goto_69
    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    .line 123
    :cond_6c
    iget-object v6, p0, Landroid/preference/AlphaPatternDrawable;->mPaintGray:Landroid/graphics/Paint;

    goto :goto_63

    :cond_6f
    move v2, v8

    .line 125
    goto :goto_69

    .line 128
    :cond_71
    if-nez v5, :cond_77

    move v5, v7

    .line 113
    :goto_74
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_77
    move v5, v8

    .line 128
    goto :goto_74

    .line 131
    .end local v2  # "isWhite":Z
    .end local v3  # "j":I
    :cond_79
    invoke-direct {p0}, Landroid/preference/AlphaPatternDrawable;->setRoundedCornerBitmap()V

    goto :goto_16
.end method

.method private setRoundedCornerBitmap()V
    .registers 11

    .prologue
    const/high16 v9, 0x41c80000  # 25.0f

    const/4 v8, 0x0

    .line 135
    iget-object v5, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 136
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 135
    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 137
    .local v1, "output":Landroid/graphics/Bitmap;
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 139
    .local v0, "canvas":Landroid/graphics/Canvas;
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 140
    .local v2, "paint":Landroid/graphics/Paint;
    new-instance v3, Landroid/graphics/Rect;

    iget-object v5, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-direct {v3, v8, v8, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 141
    .local v3, "rect":Landroid/graphics/Rect;
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 143
    .local v4, "rectF":Landroid/graphics/RectF;
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 144
    invoke-virtual {v0, v8, v8, v8, v8}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    .line 145
    invoke-virtual {v0, v4, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 147
    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 148
    iget-object v5, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v5, v3, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 150
    iput-object v1, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 151
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 6
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 61
    iget-object v0, p0, Landroid/preference/AlphaPatternDrawable;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/preference/AlphaPatternDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/AlphaPatternDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 62
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 66
    const/4 v0, 0x0

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 6
    .param p1, "bounds"  # Landroid/graphics/Rect;

    .prologue
    .line 81
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 83
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 84
    .local v0, "height":I
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 86
    .local v1, "width":I
    iget v2, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    div-int v2, v1, v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iput v2, p0, Landroid/preference/AlphaPatternDrawable;->numRectanglesHorizontal:I

    .line 87
    iget v2, p0, Landroid/preference/AlphaPatternDrawable;->mRectangleSize:I

    div-int v2, v0, v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iput v2, p0, Landroid/preference/AlphaPatternDrawable;->numRectanglesVertical:I

    .line 89
    invoke-direct {p0}, Landroid/preference/AlphaPatternDrawable;->generatePatternBitmap()V

    .line 91
    return-void
.end method

.method public setAlpha(I)V
    .registers 4
    .param p1, "alpha"  # I

    .prologue
    .line 71
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Alpha is not supported by this drawwable."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 4
    .param p1, "cf"  # Landroid/graphics/ColorFilter;

    .prologue
    .line 76
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "ColorFilter is not supported by this drawwable."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
