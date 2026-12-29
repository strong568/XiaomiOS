.class public Landroid/preference/ColorPickerPanelView;
.super Landroid/view/View;
.source "ColorPickerPanelView.java"


# static fields
.field private static final BORDER_WIDTH_PX:F = 1.0f


# instance fields
.field private mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

.field private mBorderColor:I

.field private mBorderPaint:Landroid/graphics/Paint;

.field private mColor:I

.field private mColorPaint:Landroid/graphics/Paint;

.field private mColorRect:Landroid/graphics/RectF;

.field private mDensity:F

.field private mDrawingRect:Landroid/graphics/RectF;

.field private mTextBoundRect:Landroid/graphics/Rect;

.field private mTextPaint:Landroid/graphics/Paint;

.field private mXfermode:Landroid/graphics/PorterDuffXfermode;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 64
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/preference/ColorPickerPanelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 65
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    .line 68
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/preference/ColorPickerPanelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 69
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;
    .param p3, "defStyle"  # I

    .prologue
    .line 72
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    const/high16 v0, 0x3f800000  # 1.0f

    iput v0, p0, Landroid/preference/ColorPickerPanelView;->mDensity:F

    .line 48
    const v0, -0x919192

    iput v0, p0, Landroid/preference/ColorPickerPanelView;->mBorderColor:I

    .line 49
    const/high16 v0, -0x1000000

    iput v0, p0, Landroid/preference/ColorPickerPanelView;->mColor:I

    .line 60
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerPanelView;->mTextBoundRect:Landroid/graphics/Rect;

    .line 73
    invoke-direct {p0}, Landroid/preference/ColorPickerPanelView;->init()V

    .line 74
    return-void
.end method

.method private init()V
    .registers 3

    .prologue
    .line 77
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerPanelView;->mBorderPaint:Landroid/graphics/Paint;

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    .line 79
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Landroid/preference/ColorPickerPanelView;->mXfermode:Landroid/graphics/PorterDuffXfermode;

    .line 80
    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Landroid/preference/ColorPickerPanelView;->mDensity:F

    .line 81
    return-void
.end method

.method private setUpColorRect()V
    .registers 11

    .prologue
    const/high16 v6, 0x3f800000  # 1.0f

    .line 136
    iget-object v1, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    .line 138
    .local v1, "dRect":Landroid/graphics/RectF;
    iget v5, v1, Landroid/graphics/RectF;->left:F

    add-float v2, v5, v6

    .line 139
    .local v2, "left":F
    iget v5, v1, Landroid/graphics/RectF;->top:F

    add-float v4, v5, v6

    .line 140
    .local v4, "top":F
    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v0, v5, v6

    .line 141
    .local v0, "bottom":F
    iget v5, v1, Landroid/graphics/RectF;->right:F

    sub-float v3, v5, v6

    .line 143
    .local v3, "right":F
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v2, v4, v3, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v5, p0, Landroid/preference/ColorPickerPanelView;->mColorRect:Landroid/graphics/RectF;

    .line 145
    new-instance v5, Landroid/preference/AlphaPatternDrawable;

    const/high16 v6, 0x40a00000  # 5.0f

    iget v7, p0, Landroid/preference/ColorPickerPanelView;->mDensity:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    invoke-direct {v5, v6}, Landroid/preference/AlphaPatternDrawable;-><init>(I)V

    iput-object v5, p0, Landroid/preference/ColorPickerPanelView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    .line 147
    iget-object v5, p0, Landroid/preference/ColorPickerPanelView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    iget-object v6, p0, Landroid/preference/ColorPickerPanelView;->mColorRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    .line 148
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget-object v7, p0, Landroid/preference/ColorPickerPanelView;->mColorRect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    .line 149
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget-object v8, p0, Landroid/preference/ColorPickerPanelView;->mColorRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    .line 150
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget-object v9, p0, Landroid/preference/ColorPickerPanelView;->mColorRect:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    .line 151
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 147
    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/preference/AlphaPatternDrawable;->setBounds(IIII)V

    .line 154
    return-void
.end method


# virtual methods
.method public getBorderColor()I
    .registers 2

    .prologue
    .line 189
    iget v0, p0, Landroid/preference/ColorPickerPanelView;->mBorderColor:I

    return v0
.end method

.method public getColor()I
    .registers 2

    .prologue
    .line 172
    iget v0, p0, Landroid/preference/ColorPickerPanelView;->mColor:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    const/high16 v6, 0x41c80000  # 25.0f

    .line 90
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mBorderPaint:Landroid/graphics/Paint;

    iget v5, p0, Landroid/preference/ColorPickerPanelView;->mBorderColor:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 91
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    iget-object v5, p0, Landroid/preference/ColorPickerPanelView;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 94
    iget-object v1, p0, Landroid/preference/ColorPickerPanelView;->mColorRect:Landroid/graphics/RectF;

    .line 95
    .local v1, "rect":Landroid/graphics/RectF;
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    if-eqz v4, :cond_1b

    .line 96
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    invoke-virtual {v4, p1}, Landroid/preference/AlphaPatternDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 98
    :cond_1b
    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v4

    const-string v5, "new"

    if-ne v4, v5, :cond_7f

    const-string/jumbo v0, "Готово"

    .line 99
    .local v0, "name":Ljava/lang/String;
    :goto_26
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    iget v5, p0, Landroid/preference/ColorPickerPanelView;->mColor:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 100
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v6, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 102
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x42700000  # 60.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 103
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Landroid/preference/ColorPickerPanelView;->mTextBoundRect:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v5, v6, v7}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 105
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    float-to-int v3, v4

    .line 106
    .local v3, "textWidth":I
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mTextBoundRect:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 107
    .local v2, "textHeight":I
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Landroid/preference/ColorPickerPanelView;->mXfermode:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 108
    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    div-int/lit8 v5, v3, 0x2

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    div-int/lit8 v6, v2, 0x2

    add-int/2addr v5, v6

    int-to-float v5, v5

    iget-object v6, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 109
    iget-object v4, p0, Landroid/preference/ColorPickerPanelView;->mColorPaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 110
    return-void

    .line 98
    .end local v0  # "name":Ljava/lang/String;
    .end local v2  # "textHeight":I
    .end local v3  # "textWidth":I
    :cond_7f
    const-string/jumbo v0, "Отмена"

    goto :goto_26
.end method

.method protected onMeasure(II)V
    .registers 5
    .param p1, "widthMeasureSpec"  # I
    .param p2, "heightMeasureSpec"  # I

    .prologue
    .line 115
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 116
    .local v1, "width":I
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 118
    .local v0, "height":I
    invoke-virtual {p0, v1, v0}, Landroid/preference/ColorPickerPanelView;->setMeasuredDimension(II)V

    .line 119
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7
    .param p1, "w"  # I
    .param p2, "h"  # I
    .param p3, "oldw"  # I
    .param p4, "oldh"  # I

    .prologue
    .line 123
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 125
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    .line 126
    iget-object v0, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 127
    iget-object v0, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getPaddingRight()I

    move-result v1

    sub-int v1, p1, v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 128
    iget-object v0, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 129
    iget-object v0, p0, Landroid/preference/ColorPickerPanelView;->mDrawingRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->getPaddingBottom()I

    move-result v1

    sub-int v1, p2, v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 131
    invoke-direct {p0}, Landroid/preference/ColorPickerPanelView;->setUpColorRect()V

    .line 133
    return-void
.end method

.method public setBorderColor(I)V
    .registers 2
    .param p1, "color"  # I

    .prologue
    .line 181
    iput p1, p0, Landroid/preference/ColorPickerPanelView;->mBorderColor:I

    .line 182
    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->invalidate()V

    .line 183
    return-void
.end method

.method public setColor(I)V
    .registers 2
    .param p1, "color"  # I

    .prologue
    .line 162
    iput p1, p0, Landroid/preference/ColorPickerPanelView;->mColor:I

    .line 163
    invoke-virtual {p0}, Landroid/preference/ColorPickerPanelView;->invalidate()V

    .line 164
    return-void
.end method
