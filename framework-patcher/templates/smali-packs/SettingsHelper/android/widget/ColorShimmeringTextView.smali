.class public Landroid/widget/ColorShimmeringTextView;
.super Landroid/widget/ColorTextView;
.source "ColorShimmeringTextView.java"


# instance fields
.field private isScreenOn:Z

.field private mEnableKey:Ljava/lang/String;

.field private mEnableShimmeng:Z

.field private mGradientMatrix:Landroid/graphics/Matrix;

.field private mLinearGradient:Landroid/graphics/LinearGradient;

.field private mPaint:Landroid/graphics/Paint;

.field private mShimmengColor:I

.field private mShimmengKey:Ljava/lang/String;

.field private mTranslate:I

.field private mViewWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 25
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/ColorShimmeringTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    .line 29
    invoke-direct {p0, p1, p2}, Landroid/widget/ColorTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 22
    invoke-virtual {p0}, Landroid/widget/ColorShimmeringTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mPaint:Landroid/graphics/Paint;

    .line 23
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/widget/ColorShimmeringTextView;->isScreenOn:Z

    .line 30
    return-void
.end method

.method private sizeChanged()V
    .registers 12

    .prologue
    const/4 v4, 0x3

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 78
    invoke-virtual {p0}, Landroid/widget/ColorShimmeringTextView;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Landroid/widget/ColorShimmeringTextView;->mViewWidth:I

    .line 79
    iget v0, p0, Landroid/widget/ColorShimmeringTextView;->mViewWidth:I

    if-lez v0, :cond_43

    .line 80
    iget v0, p0, Landroid/widget/ColorShimmeringTextView;->mViewWidth:I

    neg-int v0, v0

    int-to-float v1, v0

    .line 81
    .local v1, "n2":F
    iget-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mValueKey:[I

    aget v9, v0, v3

    .line 82
    .local v9, "keyParam2":I
    iget v8, p0, Landroid/widget/ColorShimmeringTextView;->mShimmengColor:I

    .line 83
    .local v8, "keyParam":I
    iget-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mValueKey:[I

    aget v10, v0, v3

    .line 84
    .local v10, "keyParam3":I
    new-instance v0, Landroid/graphics/LinearGradient;

    new-array v5, v4, [I

    aput v9, v5, v3

    const/4 v3, 0x1

    aput v8, v5, v3

    const/4 v3, 0x2

    aput v10, v5, v3

    new-array v6, v4, [F

    fill-array-data v6, :array_44

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v2

    move v4, v2

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mLinearGradient:Landroid/graphics/LinearGradient;

    .line 85
    iget-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Landroid/widget/ColorShimmeringTextView;->mLinearGradient:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 86
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mGradientMatrix:Landroid/graphics/Matrix;

    .line 88
    .end local v1  # "n2":F
    .end local v8  # "keyParam":I
    .end local v9  # "keyParam2":I
    .end local v10  # "keyParam3":I
    :cond_43
    return-void

    .line 84
    :array_44
    .array-data 4
        0x0
        0x3f000000  # 0.5f
        0x3f800000  # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 62
    invoke-super {p0, p1}, Landroid/widget/ColorTextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 63
    invoke-virtual {p0}, Landroid/widget/ColorShimmeringTextView;->isShown()Z

    move-result v2

    if-eqz v2, :cond_3c

    iget-boolean v2, p0, Landroid/widget/ColorShimmeringTextView;->isScreenOn:Z

    if-eqz v2, :cond_3c

    iget-boolean v2, p0, Landroid/widget/ColorShimmeringTextView;->mEnableShimmeng:Z

    if-eqz v2, :cond_3c

    iget-object v2, p0, Landroid/widget/ColorShimmeringTextView;->mGradientMatrix:Landroid/graphics/Matrix;

    if-eqz v2, :cond_3c

    .line 64
    iget v0, p0, Landroid/widget/ColorShimmeringTextView;->mTranslate:I

    .line 65
    .local v0, "mTranslate":I
    iget v1, p0, Landroid/widget/ColorShimmeringTextView;->mViewWidth:I

    .line 66
    .local v1, "mViewWidth":I
    div-int/lit8 v2, v1, 0xa

    add-int/2addr v2, v0

    iput v2, p0, Landroid/widget/ColorShimmeringTextView;->mTranslate:I

    .line 67
    iget v2, p0, Landroid/widget/ColorShimmeringTextView;->mTranslate:I

    mul-int/lit8 v3, v1, 0x2

    if-le v2, v3, :cond_27

    .line 68
    neg-int v2, v1

    iput v2, p0, Landroid/widget/ColorShimmeringTextView;->mTranslate:I

    .line 70
    :cond_27
    iget-object v2, p0, Landroid/widget/ColorShimmeringTextView;->mGradientMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Landroid/widget/ColorShimmeringTextView;->mTranslate:I

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 71
    iget-object v2, p0, Landroid/widget/ColorShimmeringTextView;->mLinearGradient:Landroid/graphics/LinearGradient;

    iget-object v3, p0, Landroid/widget/ColorShimmeringTextView;->mGradientMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 72
    const-wide/16 v2, 0x32

    invoke-virtual {p0, v2, v3}, Landroid/widget/ColorShimmeringTextView;->postInvalidateDelayed(J)V

    .line 75
    .end local v0  # "mTranslate":I
    .end local v1  # "mViewWidth":I
    :cond_3c
    return-void
.end method

.method public onScreenStateChange(Z)V
    .registers 2
    .param p1, "screenOn"  # Z

    .prologue
    .line 54
    invoke-super {p0, p1}, Landroid/widget/ColorTextView;->onScreenStateChange(Z)V

    .line 55
    iput-boolean p1, p0, Landroid/widget/ColorShimmeringTextView;->isScreenOn:Z

    .line 56
    if-eqz p1, :cond_a

    .line 57
    invoke-virtual {p0}, Landroid/widget/ColorShimmeringTextView;->invalidate()V

    .line 58
    :cond_a
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5
    .param p1, "keyParam"  # I
    .param p2, "keyParam2"  # I
    .param p3, "keyParam3"  # I
    .param p4, "n"  # I

    .prologue
    .line 92
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ColorTextView;->onSizeChanged(IIII)V

    .line 93
    invoke-direct {p0}, Landroid/widget/ColorShimmeringTextView;->sizeChanged()V

    .line 94
    return-void
.end method

.method public setKey()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/widget/ColorShimmeringTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_color_shimm"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mShimmengKey:Ljava/lang/String;

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/widget/ColorShimmeringTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_enable_shim"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mEnableKey:Ljava/lang/String;

    .line 37
    invoke-super {p0}, Landroid/widget/ColorTextView;->setKey()V

    .line 38
    return-void
.end method

.method public setKeyTypeFase(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "s"  # Ljava/lang/String;
    .param p2, "s1"  # Ljava/lang/String;

    .prologue
    .line 100
    invoke-super {p0, p1, p2}, Landroid/widget/ColorTextView;->setKeyTypeFase(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string v0, "_color"

    const-string v1, "_color_shimm"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mShimmengKey:Ljava/lang/String;

    .line 102
    const-string v0, "_color"

    const-string v1, "_enable_shim"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mEnableKey:Ljava/lang/String;

    .line 104
    return-void
.end method

.method public updateSettings()V
    .registers 2

    .prologue
    .line 42
    invoke-super {p0}, Landroid/widget/ColorTextView;->updateSettings()V

    .line 43
    iget-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mShimmengKey:Ljava/lang/String;

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/widget/ColorShimmeringTextView;->mShimmengColor:I

    .line 44
    iget-object v0, p0, Landroid/widget/ColorShimmeringTextView;->mEnableKey:Ljava/lang/String;

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getBoolofSettings(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/widget/ColorShimmeringTextView;->mEnableShimmeng:Z

    .line 48
    invoke-direct {p0}, Landroid/widget/ColorShimmeringTextView;->sizeChanged()V

    .line 49
    invoke-virtual {p0}, Landroid/widget/ColorShimmeringTextView;->invalidate()V

    .line 50
    return-void
.end method
