.class public Landroid/preference/ColorPickerView;
.super Landroid/view/View;
.source "ColorPickerView.java"

# interfaces
.implements Landroid/preference/PresetView$OnPresetClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/preference/ColorPickerView$OnColorChangedListener;
    }
.end annotation


# static fields
.field private static final BORDER_WIDTH_PX:F = 1.0f

.field private static final PANEL_ALPHA:I = 0x2

.field private static final PANEL_HUE:I = 0x1

.field private static final PANEL_SAT_VAL:I


# instance fields
.field private ALPHA_PANEL_HEIGHT:F

.field private HUE_PANEL_WIDTH:F

.field private PALETTE_CIRCLE_TRACKER_RADIUS:F

.field private PANEL_SPACING:F

.field private RECTANGLE_TRACKER_OFFSET:F

.field private mAlpha:I

.field private mAlphaPaint:Landroid/graphics/Paint;

.field private mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

.field private mAlphaRect:Landroid/graphics/RectF;

.field private mAlphaShader:Landroid/graphics/Shader;

.field private mAlphaSliderText:Ljava/lang/String;

.field private mAlphaTextPaint:Landroid/graphics/Paint;

.field private mBorderColor:I

.field private mBorderPaint:Landroid/graphics/Paint;

.field private mDensity:F

.field private mDrawingOffset:F

.field private mDrawingRect:Landroid/graphics/RectF;

.field private mHue:F

.field private mHuePaint:Landroid/graphics/Paint;

.field private mHueRect:Landroid/graphics/RectF;

.field private mHueShader:Landroid/graphics/Shader;

.field private mHueTrackerPaint:Landroid/graphics/Paint;

.field private mLastTouchedPanel:I

.field private mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

.field private mSat:F

.field private mSatShader:Landroid/graphics/Shader;

.field private mSatValPaint:Landroid/graphics/Paint;

.field private mSatValRect:Landroid/graphics/RectF;

.field private mSatValTrackerPaint:Landroid/graphics/Paint;

.field private mShowAlphaPanel:Z

.field private mSliderTrackerColor:I

.field private mStartTouchPoint:Landroid/graphics/Point;

.field private mVal:F

.field private mValShader:Landroid/graphics/Shader;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 146
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/preference/ColorPickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 147
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    .line 150
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/preference/ColorPickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 151
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;
    .param p3, "defStyle"  # I

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 154
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 60
    const/high16 v0, 0x41f00000  # 30.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    .line 64
    const/high16 v0, 0x41a00000  # 20.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    .line 69
    const/high16 v0, 0x41200000  # 10.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    .line 73
    const/high16 v0, 0x40a00000  # 5.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->PALETTE_CIRCLE_TRACKER_RADIUS:F

    .line 78
    const/high16 v0, 0x40000000  # 2.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    .line 81
    const/high16 v0, 0x3f800000  # 1.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->mDensity:F

    .line 101
    const/16 v0, 0xff

    iput v0, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    .line 102
    const/high16 v0, 0x43b40000  # 360.0f

    iput v0, p0, Landroid/preference/ColorPickerView;->mHue:F

    .line 103
    iput v1, p0, Landroid/preference/ColorPickerView;->mSat:F

    .line 104
    iput v1, p0, Landroid/preference/ColorPickerView;->mVal:F

    .line 106
    const-string v0, ""

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaSliderText:Ljava/lang/String;

    .line 107
    const v0, -0xe3e3e4

    iput v0, p0, Landroid/preference/ColorPickerView;->mSliderTrackerColor:I

    .line 108
    const v0, -0x919192

    iput v0, p0, Landroid/preference/ColorPickerView;->mBorderColor:I

    .line 109
    iput-boolean v2, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    .line 115
    iput v2, p0, Landroid/preference/ColorPickerView;->mLastTouchedPanel:I

    .line 137
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mStartTouchPoint:Landroid/graphics/Point;

    .line 155
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->init()V

    .line 156
    return-void
.end method

.method private alphaToPoint(I)Landroid/graphics/Point;
    .registers 7
    .param p1, "alpha"  # I

    .prologue
    .line 390
    iget-object v1, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    .line 391
    .local v1, "rect":Landroid/graphics/RectF;
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    .line 393
    .local v2, "width":F
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 395
    .local v0, "p":Landroid/graphics/Point;
    int-to-float v3, p1

    mul-float/2addr v3, v2

    const/high16 v4, 0x437f0000  # 255.0f

    div-float/2addr v3, v4

    sub-float v3, v2, v3

    iget v4, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v0, Landroid/graphics/Point;->x:I

    .line 396
    iget v3, v1, Landroid/graphics/RectF;->top:F

    float-to-int v3, v3

    iput v3, v0, Landroid/graphics/Point;->y:I

    .line 398
    return-object v0
.end method

.method private buildHueColorArray()[I
    .registers 8

    .prologue
    const/high16 v6, 0x3f800000  # 1.0f

    .line 213
    const/16 v3, 0x169

    new-array v1, v3, [I

    .line 215
    .local v1, "hue":[I
    const/4 v0, 0x0

    .line 216
    .local v0, "count":I
    array-length v3, v1

    add-int/lit8 v2, v3, -0x1

    .local v2, "i":I
    :goto_a
    if-ltz v2, :cond_24

    .line 217
    const/4 v3, 0x3

    new-array v3, v3, [F

    const/4 v4, 0x0

    int-to-float v5, v2

    aput v5, v3, v4

    const/4 v4, 0x1

    aput v6, v3, v4

    const/4 v4, 0x2

    aput v6, v3, v4

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    aput v3, v1, v0

    .line 216
    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 220
    :cond_24
    return-object v1
.end method

.method private calculateRequiredOffset()F
    .registers 4

    .prologue
    .line 205
    iget v1, p0, Landroid/preference/ColorPickerView;->PALETTE_CIRCLE_TRACKER_RADIUS:F

    iget v2, p0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 206
    .local v0, "offset":F
    const/high16 v1, 0x3f800000  # 1.0f

    iget v2, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 208
    const/high16 v1, 0x3fc00000  # 1.5f

    mul-float/2addr v1, v0

    return v1
.end method

.method private chooseHeight(II)I
    .registers 4
    .param p1, "mode"  # I
    .param p2, "size"  # I

    .prologue
    .line 699
    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_8

    const/high16 v0, 0x40000000  # 2.0f

    if-ne p1, v0, :cond_9

    .line 702
    .end local p2  # "size":I
    :cond_8
    :goto_8
    return p2

    .restart local p2  # "size":I
    :cond_9
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->getPrefferedHeight()I

    move-result p2

    goto :goto_8
.end method

.method private chooseWidth(II)I
    .registers 4
    .param p1, "mode"  # I
    .param p2, "size"  # I

    .prologue
    .line 691
    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_8

    const/high16 v0, 0x40000000  # 2.0f

    if-ne p1, v0, :cond_9

    .line 694
    .end local p2  # "size":I
    :cond_8
    :goto_8
    return p2

    .restart local p2  # "size":I
    :cond_9
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->getPrefferedWidth()I

    move-result p2

    goto :goto_8
.end method

.method private drawAlphaPanel(Landroid/graphics/Canvas;)V
    .registers 18
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 312
    move-object/from16 v0, p0

    iget-boolean v1, v0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eqz v1, :cond_12

    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    if-eqz v1, :cond_12

    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    if-nez v1, :cond_13

    .line 358
    :cond_12
    :goto_12
    return-void

    .line 314
    :cond_13
    move-object/from16 v0, p0

    iget-object v12, v0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    .line 317
    .local v12, "rect":Landroid/graphics/RectF;
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->mBorderColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 318
    new-instance v13, Landroid/graphics/Rect;

    iget v1, v12, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x3f800000  # 1.0f

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, v12, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x3f800000  # 1.0f

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iget v3, v12, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x3f800000  # 1.0f

    add-float/2addr v3, v4

    float-to-int v3, v3

    iget v4, v12, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x3f800000  # 1.0f

    add-float/2addr v4, v5

    float-to-int v4, v4

    invoke-direct {v13, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 322
    .local v13, "rect1":Landroid/graphics/Rect;
    new-instance v14, Landroid/graphics/RectF;

    invoke-direct {v14, v13}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 323
    .local v14, "rectF":Landroid/graphics/RectF;
    const/high16 v1, 0x41c80000  # 25.0f

    const/high16 v2, 0x41c80000  # 25.0f

    move-object/from16 v0, p0

    iget-object v3, v0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 328
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    move-object/from16 v0, p1

    invoke-virtual {v1, v0}, Landroid/preference/AlphaPatternDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 330
    const/4 v1, 0x3

    new-array v9, v1, [F

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->mHue:F

    aput v2, v9, v1

    const/4 v1, 0x1

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->mSat:F

    aput v2, v9, v1

    const/4 v1, 0x2

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->mVal:F

    aput v2, v9, v1

    .line 331
    .local v9, "hsv":[F
    invoke-static {v9}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v6

    .line 332
    .local v6, "color":I
    const/4 v1, 0x0

    invoke-static {v1, v9}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v7

    .line 334
    .local v7, "acolor":I
    new-instance v1, Landroid/graphics/LinearGradient;

    iget v2, v12, Landroid/graphics/RectF;->left:F

    iget v3, v12, Landroid/graphics/RectF;->top:F

    iget v4, v12, Landroid/graphics/RectF;->right:F

    iget v5, v12, Landroid/graphics/RectF;->top:F

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v0, p0

    iput-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaShader:Landroid/graphics/Shader;

    .line 338
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/preference/ColorPickerView;->mAlphaShader:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 340
    const/high16 v1, 0x41c80000  # 25.0f

    const/high16 v2, 0x41c80000  # 25.0f

    move-object/from16 v0, p0

    iget-object v3, v0, Landroid/preference/ColorPickerView;->mAlphaPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 342
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaSliderText:Ljava/lang/String;

    if-eqz v1, :cond_d1

    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaSliderText:Ljava/lang/String;

    const-string v2, ""

    if-eq v1, v2, :cond_d1

    .line 343
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/preference/ColorPickerView;->mAlphaSliderText:Ljava/lang/String;

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x40800000  # 4.0f

    move-object/from16 v0, p0

    iget v5, v0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 346
    :cond_d1
    const/high16 v1, 0x40800000  # 4.0f

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000  # 2.0f

    div-float v15, v1, v2

    .line 348
    .local v15, "rectWidth":F
    move-object/from16 v0, p0

    iget v1, v0, Landroid/preference/ColorPickerView;->mAlpha:I

    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Landroid/preference/ColorPickerView;->alphaToPoint(I)Landroid/graphics/Point;

    move-result-object v10

    .line 350
    .local v10, "p":Landroid/graphics/Point;
    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11}, Landroid/graphics/RectF;-><init>()V

    .line 351
    .local v11, "r":Landroid/graphics/RectF;
    iget v1, v10, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    sub-float/2addr v1, v15

    iput v1, v11, Landroid/graphics/RectF;->left:F

    .line 352
    iget v1, v10, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    add-float/2addr v1, v15

    iput v1, v11, Landroid/graphics/RectF;->right:F

    .line 353
    iget v1, v12, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    sub-float/2addr v1, v2

    iput v1, v11, Landroid/graphics/RectF;->top:F

    .line 354
    iget v1, v12, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget v2, v0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    add-float/2addr v1, v2

    iput v1, v11, Landroid/graphics/RectF;->bottom:F

    .line 356
    const/high16 v1, 0x41200000  # 10.0f

    const/high16 v2, 0x41200000  # 10.0f

    move-object/from16 v0, p0

    iget-object v3, v0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_12
.end method

.method private drawHuePanel(Landroid/graphics/Canvas;)V
    .registers 16
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 270
    iget-object v10, p0, Landroid/preference/ColorPickerView;->mHueRect:Landroid/graphics/RectF;

    .line 273
    .local v10, "rect":Landroid/graphics/RectF;
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    iget v1, p0, Landroid/preference/ColorPickerView;->mBorderColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 279
    new-instance v11, Landroid/graphics/Rect;

    iget v0, v10, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x3f800000  # 1.0f

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iget v1, v10, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x3f800000  # 1.0f

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, v10, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x3f800000  # 1.0f

    add-float/2addr v2, v3

    float-to-int v2, v2

    iget v3, v10, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x3f800000  # 1.0f

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-direct {v11, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 283
    .local v11, "rect1":Landroid/graphics/Rect;
    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12, v11}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 284
    .local v12, "rectF":Landroid/graphics/RectF;
    const/high16 v0, 0x41f00000  # 30.0f

    const/high16 v1, 0x41f00000  # 30.0f

    iget-object v2, p0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v12, v0, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 288
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHueShader:Landroid/graphics/Shader;

    if-nez v0, :cond_55

    .line 289
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, v10, Landroid/graphics/RectF;->left:F

    iget v2, v10, Landroid/graphics/RectF;->top:F

    iget v3, v10, Landroid/graphics/RectF;->left:F

    iget v4, v10, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0}, Landroid/preference/ColorPickerView;->buildHueColorArray()[I

    move-result-object v5

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mHueShader:Landroid/graphics/Shader;

    .line 290
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHuePaint:Landroid/graphics/Paint;

    iget-object v1, p0, Landroid/preference/ColorPickerView;->mHueShader:Landroid/graphics/Shader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 293
    :cond_55
    const/high16 v0, 0x41f00000  # 30.0f

    const/high16 v1, 0x41f00000  # 30.0f

    iget-object v2, p0, Landroid/preference/ColorPickerView;->mHuePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v0, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 295
    const/high16 v0, 0x40800000  # 4.0f

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x40000000  # 2.0f

    div-float v13, v0, v1

    .line 297
    .local v13, "rectHeight":F
    iget v0, p0, Landroid/preference/ColorPickerView;->mHue:F

    invoke-direct {p0, v0}, Landroid/preference/ColorPickerView;->hueToPoint(F)Landroid/graphics/Point;

    move-result-object v8

    .line 299
    .local v8, "p":Landroid/graphics/Point;
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9}, Landroid/graphics/RectF;-><init>()V

    .line 300
    .local v9, "r":Landroid/graphics/RectF;
    iget v0, v10, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    sub-float/2addr v0, v1

    iput v0, v9, Landroid/graphics/RectF;->left:F

    .line 301
    iget v0, v10, Landroid/graphics/RectF;->right:F

    iget v1, p0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    add-float/2addr v0, v1

    iput v0, v9, Landroid/graphics/RectF;->right:F

    .line 302
    iget v0, v8, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    sub-float/2addr v0, v13

    iput v0, v9, Landroid/graphics/RectF;->top:F

    .line 303
    iget v0, v8, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    add-float/2addr v0, v13

    iput v0, v9, Landroid/graphics/RectF;->bottom:F

    .line 306
    const/high16 v0, 0x41200000  # 10.0f

    const/high16 v1, 0x41200000  # 10.0f

    iget-object v2, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v0, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 308
    return-void
.end method

.method private drawSatValPanel(Landroid/graphics/Canvas;)V
    .registers 13
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 237
    iget-object v10, p0, Landroid/preference/ColorPickerView;->mSatValRect:Landroid/graphics/RectF;

    .line 240
    .local v10, "rect":Landroid/graphics/RectF;
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    iget v1, p0, Landroid/preference/ColorPickerView;->mBorderColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->top:F

    iget v0, v10, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x3f800000  # 1.0f

    add-float/2addr v3, v0

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x3f800000  # 1.0f

    add-float/2addr v4, v0

    iget-object v5, p0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 244
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mValShader:Landroid/graphics/Shader;

    if-nez v0, :cond_39

    .line 245
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, v10, Landroid/graphics/RectF;->left:F

    iget v2, v10, Landroid/graphics/RectF;->top:F

    iget v3, v10, Landroid/graphics/RectF;->left:F

    iget v4, v10, Landroid/graphics/RectF;->bottom:F

    const/4 v5, -0x1

    const/high16 v6, -0x1000000

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mValShader:Landroid/graphics/Shader;

    .line 249
    :cond_39
    const/4 v0, 0x3

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Landroid/preference/ColorPickerView;->mHue:F

    aput v2, v0, v1

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000  # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x2

    const/high16 v2, 0x3f800000  # 1.0f

    aput v2, v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v6

    .line 251
    .local v6, "rgb":I
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, v10, Landroid/graphics/RectF;->left:F

    iget v2, v10, Landroid/graphics/RectF;->top:F

    iget v3, v10, Landroid/graphics/RectF;->right:F

    iget v4, v10, Landroid/graphics/RectF;->top:F

    const/4 v5, -0x1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mSatShader:Landroid/graphics/Shader;

    .line 253
    new-instance v8, Landroid/graphics/ComposeShader;

    iget-object v0, p0, Landroid/preference/ColorPickerView;->mValShader:Landroid/graphics/Shader;

    iget-object v1, p0, Landroid/preference/ColorPickerView;->mSatShader:Landroid/graphics/Shader;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v8, v0, v1, v2}, Landroid/graphics/ComposeShader;-><init>(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V

    .line 254
    .local v8, "mShader":Landroid/graphics/ComposeShader;
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 256
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 258
    iget v0, p0, Landroid/preference/ColorPickerView;->mSat:F

    iget v1, p0, Landroid/preference/ColorPickerView;->mVal:F

    invoke-direct {p0, v0, v1}, Landroid/preference/ColorPickerView;->satValToPoint(FF)Landroid/graphics/Point;

    move-result-object v9

    .line 260
    .local v9, "p":Landroid/graphics/Point;
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 261
    iget v0, v9, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget v1, v9, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    iget v2, p0, Landroid/preference/ColorPickerView;->PALETTE_CIRCLE_TRACKER_RADIUS:F

    const/high16 v3, 0x3f800000  # 1.0f

    iget v4, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 263
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    const v1, -0x222223

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 264
    iget v0, v9, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget v1, v9, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    iget v2, p0, Landroid/preference/ColorPickerView;->PALETTE_CIRCLE_TRACKER_RADIUS:F

    iget-object v3, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 266
    return-void
.end method

.method private getPrefferedHeight()I
    .registers 5

    .prologue
    .line 721
    const/high16 v1, 0x43480000  # 200.0f

    iget v2, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v1, v2

    float-to-int v0, v1

    .line 723
    .local v0, "height":I
    iget-boolean v1, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eqz v1, :cond_12

    .line 724
    int-to-float v1, v0

    iget v2, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    iget v3, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    add-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-int v0, v1

    .line 727
    :cond_12
    return v0
.end method

.method private getPrefferedWidth()I
    .registers 5

    .prologue
    .line 708
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->getPrefferedHeight()I

    move-result v0

    .line 710
    .local v0, "width":I
    iget-boolean v1, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eqz v1, :cond_10

    .line 711
    int-to-float v1, v0

    iget v2, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    iget v3, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    add-float/2addr v2, v3

    sub-float/2addr v1, v2

    float-to-int v0, v1

    .line 715
    :cond_10
    int-to-float v1, v0

    iget v2, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    add-float/2addr v1, v2

    iget v2, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    return v1
.end method

.method private hueToPoint(F)Landroid/graphics/Point;
    .registers 7
    .param p1, "hue"  # F

    .prologue
    .line 363
    iget-object v2, p0, Landroid/preference/ColorPickerView;->mHueRect:Landroid/graphics/RectF;

    .line 364
    .local v2, "rect":Landroid/graphics/RectF;
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v0

    .line 366
    .local v0, "height":F
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 368
    .local v1, "p":Landroid/graphics/Point;
    mul-float v3, p1, v0

    const/high16 v4, 0x43b40000  # 360.0f

    div-float/2addr v3, v4

    sub-float v3, v0, v3

    iget v4, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v1, Landroid/graphics/Point;->y:I

    .line 369
    iget v3, v2, Landroid/graphics/RectF;->left:F

    float-to-int v3, v3

    iput v3, v1, Landroid/graphics/Point;->x:I

    .line 371
    return-object v1
.end method

.method private init()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 159
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Landroid/preference/ColorPickerView;->mDensity:F

    .line 160
    iget v0, p0, Landroid/preference/ColorPickerView;->PALETTE_CIRCLE_TRACKER_RADIUS:F

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v0, v1

    iput v0, p0, Landroid/preference/ColorPickerView;->PALETTE_CIRCLE_TRACKER_RADIUS:F

    .line 161
    iget v0, p0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v0, v1

    iput v0, p0, Landroid/preference/ColorPickerView;->RECTANGLE_TRACKER_OFFSET:F

    .line 162
    iget v0, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v0, v1

    iput v0, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    .line 163
    iget v0, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v0, v1

    iput v0, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    .line 164
    iget v0, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v0, v1

    iput v0, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    .line 166
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->calculateRequiredOffset()F

    move-result v0

    iput v0, p0, Landroid/preference/ColorPickerView;->mDrawingOffset:F

    .line 168
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->initPaintTools()V

    .line 171
    invoke-virtual {p0, v2}, Landroid/preference/ColorPickerView;->setFocusable(Z)V

    .line 172
    invoke-virtual {p0, v2}, Landroid/preference/ColorPickerView;->setFocusableInTouchMode(Z)V

    .line 173
    return-void
.end method

.method private initPaintTools()V
    .registers 5

    .prologue
    const/high16 v2, 0x40000000  # 2.0f

    const/4 v3, 0x1

    .line 177
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mSatValPaint:Landroid/graphics/Paint;

    .line 178
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    .line 179
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mHuePaint:Landroid/graphics/Paint;

    .line 180
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    .line 181
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaPaint:Landroid/graphics/Paint;

    .line 182
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    .line 183
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mBorderPaint:Landroid/graphics/Paint;

    .line 186
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 187
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 188
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mSatValTrackerPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 190
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    iget v1, p0, Landroid/preference/ColorPickerView;->mSliderTrackerColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 191
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 192
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    iget v1, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 193
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 195
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    const v1, -0xe3e3e4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 196
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41600000  # 14.0f

    iget v2, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 197
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 198
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 199
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 202
    return-void
.end method

.method private moveTrackersIfNeeded(Landroid/view/MotionEvent;)Z
    .registers 11
    .param p1, "event"  # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, 0x1

    const/4 v4, 0x0

    .line 611
    iget-object v5, p0, Landroid/preference/ColorPickerView;->mStartTouchPoint:Landroid/graphics/Point;

    if-nez v5, :cond_8

    move v3, v4

    .line 645
    :cond_7
    :goto_7
    return v3

    .line 613
    :cond_8
    const/4 v3, 0x0

    .line 615
    .local v3, "update":Z
    iget-object v5, p0, Landroid/preference/ColorPickerView;->mStartTouchPoint:Landroid/graphics/Point;

    iget v1, v5, Landroid/graphics/Point;->x:I

    .line 616
    .local v1, "startX":I
    iget-object v5, p0, Landroid/preference/ColorPickerView;->mStartTouchPoint:Landroid/graphics/Point;

    iget v2, v5, Landroid/graphics/Point;->y:I

    .line 619
    .local v2, "startY":I
    iget-object v5, p0, Landroid/preference/ColorPickerView;->mHueRect:Landroid/graphics/RectF;

    int-to-float v6, v1

    int-to-float v7, v2

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 620
    iput v8, p0, Landroid/preference/ColorPickerView;->mLastTouchedPanel:I

    .line 622
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-direct {p0, v4}, Landroid/preference/ColorPickerView;->pointToHue(F)F

    move-result v4

    iput v4, p0, Landroid/preference/ColorPickerView;->mHue:F

    .line 624
    const/4 v3, 0x1

    goto :goto_7

    .line 625
    :cond_29
    iget-object v5, p0, Landroid/preference/ColorPickerView;->mSatValRect:Landroid/graphics/RectF;

    int-to-float v6, v1

    int-to-float v7, v2

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 627
    iput v4, p0, Landroid/preference/ColorPickerView;->mLastTouchedPanel:I

    .line 629
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-direct {p0, v5, v6}, Landroid/preference/ColorPickerView;->pointToSatVal(FF)[F

    move-result-object v0

    .line 631
    .local v0, "result":[F
    aget v4, v0, v4

    iput v4, p0, Landroid/preference/ColorPickerView;->mSat:F

    .line 632
    aget v4, v0, v8

    iput v4, p0, Landroid/preference/ColorPickerView;->mVal:F

    .line 634
    const/4 v3, 0x1

    .line 635
    goto :goto_7

    .end local v0  # "result":[F
    :cond_4b
    iget-object v4, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    if-eqz v4, :cond_7

    iget-object v4, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    int-to-float v5, v1

    int-to-float v6, v2

    invoke-virtual {v4, v5, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 637
    const/4 v4, 0x2

    iput v4, p0, Landroid/preference/ColorPickerView;->mLastTouchedPanel:I

    .line 639
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    invoke-direct {p0, v4}, Landroid/preference/ColorPickerView;->pointToAlpha(I)I

    move-result v4

    iput v4, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    .line 641
    const/4 v3, 0x1

    goto :goto_7
.end method

.method private pointToAlpha(I)I
    .registers 6
    .param p1, "x"  # I

    .prologue
    .line 452
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    .line 453
    .local v0, "rect":Landroid/graphics/RectF;
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    float-to-int v1, v2

    .line 455
    .local v1, "width":I
    int-to-float v2, p1

    iget v3, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_15

    .line 456
    const/4 p1, 0x0

    .line 463
    :goto_f
    mul-int/lit16 v2, p1, 0xff

    div-int/2addr v2, v1

    rsub-int v2, v2, 0xff

    return v2

    .line 457
    :cond_15
    int-to-float v2, p1

    iget v3, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1e

    .line 458
    move p1, v1

    goto :goto_f

    .line 460
    :cond_1e
    iget v2, v0, Landroid/graphics/RectF;->left:F

    float-to-int v2, v2

    sub-int/2addr p1, v2

    goto :goto_f
.end method

.method private pointToHue(F)F
    .registers 6
    .param p1, "y"  # F

    .prologue
    const/high16 v3, 0x43b40000  # 360.0f

    .line 435
    iget-object v1, p0, Landroid/preference/ColorPickerView;->mHueRect:Landroid/graphics/RectF;

    .line 437
    .local v1, "rect":Landroid/graphics/RectF;
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v0

    .line 439
    .local v0, "height":F
    iget v2, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v2, p1, v2

    if-gez v2, :cond_15

    .line 440
    const/4 p1, 0x0

    .line 447
    :goto_f
    mul-float v2, p1, v3

    div-float/2addr v2, v0

    sub-float v2, v3, v2

    return v2

    .line 441
    :cond_15
    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v2, p1, v2

    if-lez v2, :cond_1d

    .line 442
    move p1, v0

    goto :goto_f

    .line 444
    :cond_1d
    iget v2, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v2

    goto :goto_f
.end method

.method private pointToSatVal(FF)[F
    .registers 10
    .param p1, "x"  # F
    .param p2, "y"  # F

    .prologue
    const/high16 v6, 0x3f800000  # 1.0f

    .line 404
    iget-object v1, p0, Landroid/preference/ColorPickerView;->mSatValRect:Landroid/graphics/RectF;

    .line 405
    .local v1, "rect":Landroid/graphics/RectF;
    const/4 v4, 0x2

    new-array v2, v4, [F

    .line 407
    .local v2, "result":[F
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 408
    .local v3, "width":F
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v0

    .line 410
    .local v0, "height":F
    iget v4, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v4, p1, v4

    if-gez v4, :cond_2c

    .line 411
    const/4 p1, 0x0

    .line 418
    :goto_16
    iget v4, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v4, p2, v4

    if-gez v4, :cond_38

    .line 419
    const/4 p2, 0x0

    .line 427
    :goto_1d
    const/4 v4, 0x0

    div-float v5, v6, v3

    mul-float/2addr v5, p1

    aput v5, v2, v4

    .line 428
    const/4 v4, 0x1

    div-float v5, v6, v0

    mul-float/2addr v5, p2

    sub-float v5, v6, v5

    aput v5, v2, v4

    .line 430
    return-object v2

    .line 412
    :cond_2c
    iget v4, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v4, p1, v4

    if-lez v4, :cond_34

    .line 413
    move p1, v3

    goto :goto_16

    .line 415
    :cond_34
    iget v4, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v4

    goto :goto_16

    .line 420
    :cond_38
    iget v4, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v4, p2, v4

    if-lez v4, :cond_40

    .line 421
    move p2, v0

    goto :goto_1d

    .line 423
    :cond_40
    iget v4, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, v4

    goto :goto_1d
.end method

.method private satValToPoint(FF)Landroid/graphics/Point;
    .registers 9
    .param p1, "sat"  # F
    .param p2, "val"  # F

    .prologue
    .line 376
    iget-object v2, p0, Landroid/preference/ColorPickerView;->mSatValRect:Landroid/graphics/RectF;

    .line 377
    .local v2, "rect":Landroid/graphics/RectF;
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v0

    .line 378
    .local v0, "height":F
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 380
    .local v3, "width":F
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 382
    .local v1, "p":Landroid/graphics/Point;
    mul-float v4, p1, v3

    iget v5, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v1, Landroid/graphics/Point;->x:I

    .line 383
    const/high16 v4, 0x3f800000  # 1.0f

    sub-float/2addr v4, p2

    mul-float/2addr v4, v0

    iget v5, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v1, Landroid/graphics/Point;->y:I

    .line 385
    return-object v1
.end method

.method private setUpAlphaRect()V
    .registers 11

    .prologue
    const/high16 v7, 0x3f800000  # 1.0f

    .line 776
    iget-boolean v5, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-nez v5, :cond_7

    .line 795
    :goto_6
    return-void

    .line 778
    :cond_7
    iget-object v1, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    .line 780
    .local v1, "dRect":Landroid/graphics/RectF;
    iget v5, v1, Landroid/graphics/RectF;->left:F

    add-float v2, v5, v7

    .line 781
    .local v2, "left":F
    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget v6, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    sub-float/2addr v5, v6

    add-float v4, v5, v7

    .line 782
    .local v4, "top":F
    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v0, v5, v7

    .line 783
    .local v0, "bottom":F
    iget v5, v1, Landroid/graphics/RectF;->right:F

    sub-float v3, v5, v7

    .line 785
    .local v3, "right":F
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v2, v4, v3, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v5, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    .line 787
    new-instance v5, Landroid/preference/AlphaPatternDrawable;

    const/high16 v6, 0x40a00000  # 5.0f

    iget v7, p0, Landroid/preference/ColorPickerView;->mDensity:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    invoke-direct {v5, v6}, Landroid/preference/AlphaPatternDrawable;-><init>(I)V

    iput-object v5, p0, Landroid/preference/ColorPickerView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    .line 788
    iget-object v5, p0, Landroid/preference/ColorPickerView;->mAlphaPattern:Landroid/preference/AlphaPatternDrawable;

    iget-object v6, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    .line 789
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget-object v7, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    .line 790
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget-object v8, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    .line 791
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget-object v9, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    .line 792
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 788
    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/preference/AlphaPatternDrawable;->setBounds(IIII)V

    goto :goto_6
.end method

.method private setUpHueRect()V
    .registers 10

    .prologue
    const/high16 v8, 0x3f800000  # 1.0f

    .line 764
    iget-object v1, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    .line 766
    .local v1, "dRect":Landroid/graphics/RectF;
    iget v5, v1, Landroid/graphics/RectF;->right:F

    iget v6, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    sub-float/2addr v5, v6

    add-float v2, v5, v8

    .line 767
    .local v2, "left":F
    iget v5, v1, Landroid/graphics/RectF;->top:F

    add-float v4, v5, v8

    .line 768
    .local v4, "top":F
    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v5, v8

    iget-boolean v5, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eqz v5, :cond_2a

    iget v5, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    iget v7, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    add-float/2addr v5, v7

    :goto_1c
    sub-float v0, v6, v5

    .line 769
    .local v0, "bottom":F
    iget v5, v1, Landroid/graphics/RectF;->right:F

    sub-float v3, v5, v8

    .line 771
    .local v3, "right":F
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v2, v4, v3, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v5, p0, Landroid/preference/ColorPickerView;->mHueRect:Landroid/graphics/RectF;

    .line 772
    return-void

    .line 768
    .end local v0  # "bottom":F
    .end local v3  # "right":F
    :cond_2a
    const/4 v5, 0x0

    goto :goto_1c
.end method

.method private setUpSatValRect()V
    .registers 10

    .prologue
    const/high16 v8, 0x3f800000  # 1.0f

    .line 748
    iget-object v1, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    .line 749
    .local v1, "dRect":Landroid/graphics/RectF;
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/high16 v7, 0x40000000  # 2.0f

    sub-float v3, v6, v7

    .line 751
    .local v3, "panelSide":F
    iget-boolean v6, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eqz v6, :cond_16

    .line 752
    iget v6, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    iget v7, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    add-float/2addr v6, v7

    sub-float/2addr v3, v6

    .line 755
    :cond_16
    iget v6, v1, Landroid/graphics/RectF;->left:F

    add-float v2, v6, v8

    .line 756
    .local v2, "left":F
    iget v6, v1, Landroid/graphics/RectF;->top:F

    add-float v5, v6, v8

    .line 757
    .local v5, "top":F
    add-float v0, v5, v3

    .line 758
    .local v0, "bottom":F
    add-float v4, v2, v3

    .line 760
    .local v4, "right":F
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v2, v5, v4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v6, p0, Landroid/preference/ColorPickerView;->mSatValRect:Landroid/graphics/RectF;

    .line 761
    return-void
.end method


# virtual methods
.method public getAlphaSliderText()Ljava/lang/String;
    .registers 2

    .prologue
    .line 955
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mAlphaSliderText:Ljava/lang/String;

    return-object v0
.end method

.method public getAlphaSliderVisible()Z
    .registers 2

    .prologue
    .line 910
    iget-boolean v0, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    return v0
.end method

.method public getBorderColor()I
    .registers 2

    .prologue
    .line 822
    iget v0, p0, Landroid/preference/ColorPickerView;->mBorderColor:I

    return v0
.end method

.method public getColor()I
    .registers 5

    .prologue
    .line 831
    iget v0, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x0

    iget v3, p0, Landroid/preference/ColorPickerView;->mHue:F

    aput v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Landroid/preference/ColorPickerView;->mSat:F

    aput v3, v1, v2

    const/4 v2, 0x2

    iget v3, p0, Landroid/preference/ColorPickerView;->mVal:F

    aput v3, v1, v2

    invoke-static {v0, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0
.end method

.method public getDrawingOffset()F
    .registers 2

    .prologue
    .line 880
    iget v0, p0, Landroid/preference/ColorPickerView;->mDrawingOffset:F

    return v0
.end method

.method public getSliderTrackerColor()I
    .registers 2

    .prologue
    .line 922
    iget v0, p0, Landroid/preference/ColorPickerView;->mSliderTrackerColor:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    const/4 v1, 0x0

    .line 227
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_15

    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_16

    .line 233
    :cond_15
    :goto_15
    return-void

    .line 229
    :cond_16
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerView;->drawSatValPanel(Landroid/graphics/Canvas;)V

    .line 230
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerView;->drawHuePanel(Landroid/graphics/Canvas;)V

    .line 231
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerView;->drawAlphaPanel(Landroid/graphics/Canvas;)V

    goto :goto_15
.end method

.method protected onMeasure(II)V
    .registers 11
    .param p1, "widthMeasureSpec"  # I
    .param p2, "heightMeasureSpec"  # I

    .prologue
    .line 651
    const/4 v3, 0x0

    .line 652
    .local v3, "width":I
    const/4 v0, 0x0

    .line 654
    .local v0, "height":I
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    .line 655
    .local v5, "widthMode":I
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 657
    .local v2, "heightMode":I
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    .line 658
    .local v4, "widthAllowed":I
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 660
    .local v1, "heightAllowed":I
    invoke-direct {p0, v5, v4}, Landroid/preference/ColorPickerView;->chooseWidth(II)I

    move-result v4

    .line 661
    invoke-direct {p0, v2, v1}, Landroid/preference/ColorPickerView;->chooseHeight(II)I

    move-result v1

    .line 663
    iget-boolean v6, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-nez v6, :cond_43

    .line 665
    int-to-float v6, v4

    iget v7, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    sub-float/2addr v6, v7

    iget v7, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    sub-float/2addr v6, v7

    float-to-int v0, v6

    .line 668
    if-gt v0, v1, :cond_34

    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getTag()Ljava/lang/Object;

    move-result-object v6

    const-string v7, "landscape"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_41

    .line 669
    :cond_34
    move v0, v1

    .line 670
    int-to-float v6, v0

    iget v7, p0, Landroid/preference/ColorPickerView;->PANEL_SPACING:F

    add-float/2addr v6, v7

    iget v7, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    add-float/2addr v6, v7

    float-to-int v3, v6

    .line 687
    :goto_3d
    invoke-virtual {p0, v3, v0}, Landroid/preference/ColorPickerView;->setMeasuredDimension(II)V

    .line 688
    return-void

    .line 672
    :cond_41
    move v3, v4

    goto :goto_3d

    .line 676
    :cond_43
    int-to-float v6, v1

    iget v7, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    sub-float/2addr v6, v7

    iget v7, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    add-float/2addr v6, v7

    float-to-int v3, v6

    .line 678
    if-le v3, v4, :cond_57

    .line 679
    move v3, v4

    .line 680
    int-to-float v6, v4

    iget v7, p0, Landroid/preference/ColorPickerView;->HUE_PANEL_WIDTH:F

    sub-float/2addr v6, v7

    iget v7, p0, Landroid/preference/ColorPickerView;->ALPHA_PANEL_HEIGHT:F

    add-float/2addr v6, v7

    float-to-int v0, v6

    goto :goto_3d

    .line 682
    :cond_57
    move v0, v1

    goto :goto_3d
.end method

.method public onPresetClick(I)V
    .registers 3
    .param p1, "color"  # I

    .prologue
    .line 960
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/preference/ColorPickerView;->setColor(IZ)V

    .line 961
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 8
    .param p1, "w"  # I
    .param p2, "h"  # I
    .param p3, "oldw"  # I
    .param p4, "oldh"  # I

    .prologue
    .line 733
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 735
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    .line 736
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    iget v1, p0, Landroid/preference/ColorPickerView;->mDrawingOffset:F

    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getPaddingLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 737
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    int-to-float v1, p1

    iget v2, p0, Landroid/preference/ColorPickerView;->mDrawingOffset:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getPaddingRight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 738
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    iget v1, p0, Landroid/preference/ColorPickerView;->mDrawingOffset:F

    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 739
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mDrawingRect:Landroid/graphics/RectF;

    int-to-float v1, p2

    iget v2, p0, Landroid/preference/ColorPickerView;->mDrawingOffset:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getPaddingBottom()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 741
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->setUpSatValRect()V

    .line 742
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->setUpHueRect()V

    .line 743
    invoke-direct {p0}, Landroid/preference/ColorPickerView;->setUpAlphaRect()V

    .line 744
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9
    .param p1, "event"  # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 567
    const/4 v0, 0x0

    .line 569
    .local v0, "update":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_58

    .line 595
    :goto_9
    if-eqz v0, :cond_52

    .line 597
    iget-object v2, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    if-eqz v2, :cond_2b

    .line 598
    iget-object v2, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    iget v3, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    const/4 v4, 0x3

    new-array v4, v4, [F

    const/4 v5, 0x0

    iget v6, p0, Landroid/preference/ColorPickerView;->mHue:F

    aput v6, v4, v5

    iget v5, p0, Landroid/preference/ColorPickerView;->mSat:F

    aput v5, v4, v1

    const/4 v5, 0x2

    iget v6, p0, Landroid/preference/ColorPickerView;->mVal:F

    aput v6, v4, v5

    invoke-static {v3, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/preference/ColorPickerView$OnColorChangedListener;->onColorChanged(I)V

    .line 601
    :cond_2b
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->invalidate()V

    .line 606
    :goto_2e
    return v1

    .line 573
    :pswitch_2f  #0x0
    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    iput-object v2, p0, Landroid/preference/ColorPickerView;->mStartTouchPoint:Landroid/graphics/Point;

    .line 575
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerView;->moveTrackersIfNeeded(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 577
    goto :goto_9

    .line 581
    :pswitch_45  #0x2
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerView;->moveTrackersIfNeeded(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 583
    goto :goto_9

    .line 587
    :pswitch_4a  #0x1
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/preference/ColorPickerView;->mStartTouchPoint:Landroid/graphics/Point;

    .line 589
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerView;->moveTrackersIfNeeded(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_9

    .line 606
    :cond_52
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    goto :goto_2e

    nop

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_2f  #00000000
        :pswitch_4a  #00000001
        :pswitch_45  #00000002
    .end packed-switch
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .registers 16
    .param p1, "event"  # Landroid/view/MotionEvent;

    .prologue
    const/4 v7, 0x1

    const/high16 v13, 0x42480000  # 50.0f

    const/high16 v12, 0x41200000  # 10.0f

    const/high16 v11, 0x3f800000  # 1.0f

    const/4 v10, 0x0

    .line 471
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    .line 472
    .local v5, "x":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    .line 474
    .local v6, "y":F
    const/4 v3, 0x0

    .line 477
    .local v3, "update":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_1d

    .line 479
    iget v8, p0, Landroid/preference/ColorPickerView;->mLastTouchedPanel:I

    packed-switch v8, :pswitch_data_aa

    .line 550
    :cond_1d
    :goto_1d
    if-eqz v3, :cond_a4

    .line 552
    iget-object v8, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    if-eqz v8, :cond_3f

    .line 553
    iget-object v8, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    iget v9, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    const/4 v10, 0x3

    new-array v10, v10, [F

    const/4 v11, 0x0

    iget v12, p0, Landroid/preference/ColorPickerView;->mHue:F

    aput v12, v10, v11

    iget v11, p0, Landroid/preference/ColorPickerView;->mSat:F

    aput v11, v10, v7

    const/4 v11, 0x2

    iget v12, p0, Landroid/preference/ColorPickerView;->mVal:F

    aput v12, v10, v11

    invoke-static {v9, v10}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v9

    invoke-interface {v8, v9}, Landroid/preference/ColorPickerView$OnColorChangedListener;->onColorChanged(I)V

    .line 556
    :cond_3f
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->invalidate()V

    .line 561
    :goto_42
    return v7

    .line 485
    :pswitch_43  #0x0
    iget v8, p0, Landroid/preference/ColorPickerView;->mSat:F

    div-float v9, v5, v13

    add-float v2, v8, v9

    .line 486
    .local v2, "sat":F
    iget v8, p0, Landroid/preference/ColorPickerView;->mVal:F

    div-float v9, v6, v13

    sub-float v4, v8, v9

    .line 488
    .local v4, "val":F
    cmpg-float v8, v2, v10

    if-gez v8, :cond_5f

    .line 489
    const/4 v2, 0x0

    .line 494
    :cond_54
    :goto_54
    cmpg-float v8, v4, v10

    if-gez v8, :cond_66

    .line 495
    const/4 v4, 0x0

    .line 500
    :cond_59
    :goto_59
    iput v2, p0, Landroid/preference/ColorPickerView;->mSat:F

    .line 501
    iput v4, p0, Landroid/preference/ColorPickerView;->mVal:F

    .line 503
    const/4 v3, 0x1

    .line 505
    goto :goto_1d

    .line 490
    :cond_5f
    cmpl-float v8, v2, v11

    if-lez v8, :cond_54

    .line 491
    const/high16 v2, 0x3f800000  # 1.0f

    goto :goto_54

    .line 496
    :cond_66
    cmpl-float v8, v4, v11

    if-lez v8, :cond_59

    .line 497
    const/high16 v4, 0x3f800000  # 1.0f

    goto :goto_59

    .line 509
    .end local v2  # "sat":F
    .end local v4  # "val":F
    :pswitch_6d  #0x1
    iget v8, p0, Landroid/preference/ColorPickerView;->mHue:F

    mul-float v9, v6, v12

    sub-float v1, v8, v9

    .line 511
    .local v1, "hue":F
    cmpg-float v8, v1, v10

    if-gez v8, :cond_7c

    .line 512
    const/4 v1, 0x0

    .line 517
    :cond_78
    :goto_78
    iput v1, p0, Landroid/preference/ColorPickerView;->mHue:F

    .line 519
    const/4 v3, 0x1

    .line 521
    goto :goto_1d

    .line 513
    :cond_7c
    const/high16 v8, 0x43b40000  # 360.0f

    cmpl-float v8, v1, v8

    if-lez v8, :cond_78

    .line 514
    const/high16 v1, 0x43b40000  # 360.0f

    goto :goto_78

    .line 525
    .end local v1  # "hue":F
    :pswitch_85  #0x2
    iget-boolean v8, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eqz v8, :cond_8d

    iget-object v8, p0, Landroid/preference/ColorPickerView;->mAlphaRect:Landroid/graphics/RectF;

    if-nez v8, :cond_8f

    .line 526
    :cond_8d
    const/4 v3, 0x0

    goto :goto_1d

    .line 529
    :cond_8f
    iget v8, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    int-to-float v8, v8

    mul-float v9, v5, v12

    sub-float/2addr v8, v9

    float-to-int v0, v8

    .line 531
    .local v0, "alpha":I
    if-gez v0, :cond_9d

    .line 532
    const/4 v0, 0x0

    .line 537
    :cond_99
    :goto_99
    iput v0, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    .line 540
    const/4 v3, 0x1

    goto :goto_1d

    .line 533
    :cond_9d
    const/16 v8, 0xff

    if-le v0, v8, :cond_99

    .line 534
    const/16 v0, 0xff

    goto :goto_99

    .line 561
    .end local v0  # "alpha":I
    :cond_a4
    invoke-super {p0, p1}, Landroid/view/View;->onTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result v7

    goto :goto_42

    nop

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_43  #00000000
        :pswitch_6d  #00000001
        :pswitch_85  #00000002
    .end packed-switch
.end method

.method public setAlphaSliderText(I)V
    .registers 4
    .param p1, "res"  # I

    .prologue
    .line 932
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 933
    .local v0, "text":Ljava/lang/String;
    invoke-virtual {p0, v0}, Landroid/preference/ColorPickerView;->setAlphaSliderText(Ljava/lang/String;)V

    .line 934
    return-void
.end method

.method public setAlphaSliderText(Ljava/lang/String;)V
    .registers 2
    .param p1, "text"  # Ljava/lang/String;

    .prologue
    .line 943
    iput-object p1, p0, Landroid/preference/ColorPickerView;->mAlphaSliderText:Ljava/lang/String;

    .line 944
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->invalidate()V

    .line 945
    return-void
.end method

.method public setAlphaSliderVisible(Z)V
    .registers 4
    .param p1, "visible"  # Z

    .prologue
    const/4 v1, 0x0

    .line 891
    iget-boolean v0, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    if-eq v0, p1, :cond_12

    .line 892
    iput-boolean p1, p0, Landroid/preference/ColorPickerView;->mShowAlphaPanel:Z

    .line 899
    iput-object v1, p0, Landroid/preference/ColorPickerView;->mValShader:Landroid/graphics/Shader;

    .line 900
    iput-object v1, p0, Landroid/preference/ColorPickerView;->mSatShader:Landroid/graphics/Shader;

    .line 901
    iput-object v1, p0, Landroid/preference/ColorPickerView;->mHueShader:Landroid/graphics/Shader;

    .line 902
    iput-object v1, p0, Landroid/preference/ColorPickerView;->mAlphaShader:Landroid/graphics/Shader;

    .line 904
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->requestLayout()V

    .line 907
    :cond_12
    return-void
.end method

.method public setBorderColor(I)V
    .registers 2
    .param p1, "color"  # I

    .prologue
    .line 814
    iput p1, p0, Landroid/preference/ColorPickerView;->mBorderColor:I

    .line 815
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->invalidate()V

    .line 816
    return-void
.end method

.method public setColor(I)V
    .registers 3
    .param p1, "color"  # I

    .prologue
    .line 840
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/preference/ColorPickerView;->setColor(IZ)V

    .line 841
    return-void
.end method

.method public setColor(IZ)V
    .registers 12
    .param p1, "color"  # I
    .param p2, "callback"  # Z

    .prologue
    const/4 v4, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 852
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    .line 854
    .local v0, "alpha":I
    new-array v1, v4, [F

    .line 856
    .local v1, "hsv":[F
    invoke-static {p1, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 858
    iput v0, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    .line 859
    aget v2, v1, v6

    iput v2, p0, Landroid/preference/ColorPickerView;->mHue:F

    .line 860
    aget v2, v1, v7

    iput v2, p0, Landroid/preference/ColorPickerView;->mSat:F

    .line 861
    aget v2, v1, v8

    iput v2, p0, Landroid/preference/ColorPickerView;->mVal:F

    .line 863
    if-eqz p2, :cond_3a

    iget-object v2, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    if-eqz v2, :cond_3a

    .line 864
    iget-object v2, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    iget v3, p0, Landroid/preference/ColorPickerView;->mAlpha:I

    new-array v4, v4, [F

    iget v5, p0, Landroid/preference/ColorPickerView;->mHue:F

    aput v5, v4, v6

    iget v5, p0, Landroid/preference/ColorPickerView;->mSat:F

    aput v5, v4, v7

    iget v5, p0, Landroid/preference/ColorPickerView;->mVal:F

    aput v5, v4, v8

    invoke-static {v3, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/preference/ColorPickerView$OnColorChangedListener;->onColorChanged(I)V

    .line 867
    :cond_3a
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->invalidate()V

    .line 868
    return-void
.end method

.method public setOnColorChangedListener(Landroid/preference/ColorPickerView$OnColorChangedListener;)V
    .registers 2
    .param p1, "listener"  # Landroid/preference/ColorPickerView$OnColorChangedListener;

    .prologue
    .line 805
    iput-object p1, p0, Landroid/preference/ColorPickerView;->mListener:Landroid/preference/ColorPickerView$OnColorChangedListener;

    .line 806
    return-void
.end method

.method public setSliderTrackerColor(I)V
    .registers 4
    .param p1, "color"  # I

    .prologue
    .line 914
    iput p1, p0, Landroid/preference/ColorPickerView;->mSliderTrackerColor:I

    .line 916
    iget-object v0, p0, Landroid/preference/ColorPickerView;->mHueTrackerPaint:Landroid/graphics/Paint;

    iget v1, p0, Landroid/preference/ColorPickerView;->mSliderTrackerColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 918
    invoke-virtual {p0}, Landroid/preference/ColorPickerView;->invalidate()V

    .line 919
    return-void
.end method
