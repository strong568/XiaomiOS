.class public Landroid/widget/ColorTextView;
.super Landroid/widget/TextView;
.source "ColorTextView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/widget/ColorTextView$Sovereign;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;

.field private static final sSovereign:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Landroid/widget/ColorTextView$Sovereign;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final color:I

.field private final division:I

.field private mColorSet:I

.field private mFactor:F

.field public mNameKey:[Ljava/lang/String;

.field private mPaint:Landroid/graphics/Paint;

.field public mValueKey:[I

.field private final typeFase:I

.field private final typeFaseStyle:I

.field private final zoom:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 20
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Landroid/widget/ColorTextView;->sSovereign:Ljava/lang/ThreadLocal;

    .line 21
    const-class v0, Landroid/widget/ColorTextView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/widget/ColorTextView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 36
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/ColorTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 11
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x4

    const/4 v3, 0x0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 22
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    iput-object v1, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    .line 24
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "none"

    aput-object v2, v1, v3

    const-string v2, "none"

    aput-object v2, v1, v5

    const-string v2, "none"

    aput-object v2, v1, v6

    const-string v2, "none"

    aput-object v2, v1, v7

    const-string v2, "none"

    aput-object v2, v1, v4

    iput-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    .line 25
    new-array v1, v4, [I

    fill-array-data v1, :array_56

    iput-object v1, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    .line 26
    iput v3, p0, Landroid/widget/ColorTextView;->color:I

    .line 27
    iput v4, p0, Landroid/widget/ColorTextView;->typeFase:I

    .line 28
    iput v6, p0, Landroid/widget/ColorTextView;->typeFaseStyle:I

    .line 29
    iput v5, p0, Landroid/widget/ColorTextView;->division:I

    .line 30
    iput v7, p0, Landroid/widget/ColorTextView;->zoom:I

    .line 31
    const/high16 v1, 0x3f800000  # 1.0f

    iput v1, p0, Landroid/widget/ColorTextView;->mFactor:F

    .line 41
    if-eqz p2, :cond_4e

    .line 42
    const/4 v1, 0x0

    const-string v2, "settingsKey"

    invoke-interface {p2, v1, v2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 43
    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_4b

    .line 44
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aput-object v0, v1, v3

    .line 45
    :cond_4b
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->setKey()V

    .line 47
    .end local v0  # "s":Ljava/lang/String;
    :cond_4e
    const/4 v1, -0x1

    iput v1, p0, Landroid/widget/ColorTextView;->mColorSet:I

    .line 48
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->updateSettings()V

    .line 49
    return-void

    nop

    :array_56
    .array-data 4
        0x0
        0x13
        0x1
        0xf
    .end array-data
.end method

.method private getTypeFace(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 6
    .param p1, "name"  # Ljava/lang/String;

    .prologue
    .line 86
    const/4 v1, 0x0

    .line 88
    .local v1, "typeface":Landroid/graphics/Typeface;
    :try_start_1
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4} :catch_6

    move-result-object v1

    .line 92
    :goto_5
    return-object v1

    .line 89
    :catch_6
    move-exception v0

    .line 90
    .local v0, "e":Ljava/lang/RuntimeException;
    sget-object v2, Landroid/widget/ColorTextView;->TAG:Ljava/lang/String;

    const-string v3, "getTypeFase : fonts not found"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5
.end method

.method private updateTyperface()V
    .registers 7

    .prologue
    const/4 v5, 0x4

    const/4 v4, 0x2

    .line 73
    iget-object v2, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v2, v2, v5

    const-string v3, "none_typefase"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    .line 74
    iget-object v2, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v2, v2, v5

    invoke-static {v2}, Landroid/preference/SettingsHelper;->getStringofSettings(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 75
    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_26

    .line 76
    invoke-direct {p0, v0}, Landroid/widget/ColorTextView;->getTypeFace(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 77
    .local v1, "typeface":Landroid/graphics/Typeface;
    if-eqz v1, :cond_26

    .line 78
    iget-object v2, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v2, v2, v4

    invoke-virtual {p0, v1, v2}, Landroid/widget/ColorTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 84
    .end local v0  # "s":Ljava/lang/String;
    .end local v1  # "typeface":Landroid/graphics/Typeface;
    :cond_25
    :goto_25
    return-void

    .line 82
    .restart local v0  # "s":Ljava/lang/String;
    :cond_26
    iget-object v2, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v2, v2, v4

    invoke-static {v2}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/ColorTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_25
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 3

    .prologue
    .line 177
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 178
    sget-object v1, Landroid/widget/ColorTextView;->sSovereign:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ColorTextView$Sovereign;

    .line 179
    .local v0, "localSovereign":Landroid/widget/ColorTextView$Sovereign;
    if-nez v0, :cond_18

    .line 180
    new-instance v0, Landroid/widget/ColorTextView$Sovereign;

    .end local v0  # "localSovereign":Landroid/widget/ColorTextView$Sovereign;
    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/widget/ColorTextView$Sovereign;-><init>(Landroid/widget/ColorTextView$1;)V

    .line 181
    .restart local v0  # "localSovereign":Landroid/widget/ColorTextView$Sovereign;
    sget-object v1, Landroid/widget/ColorTextView;->sSovereign:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 183
    :cond_18
    invoke-virtual {v0, p0}, Landroid/widget/ColorTextView$Sovereign;->addView(Landroid/widget/ColorTextView;)V

    .line 184
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    .line 187
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 188
    sget-object v1, Landroid/widget/ColorTextView;->sSovereign:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ColorTextView$Sovereign;

    .line 189
    .local v0, "localSovereign":Landroid/widget/ColorTextView$Sovereign;
    if-eqz v0, :cond_10

    .line 190
    invoke-virtual {v0, p0}, Landroid/widget/ColorTextView$Sovereign;->removeView(Landroid/widget/ColorTextView;)V

    .line 192
    :cond_10
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    const/4 v3, 0x0

    .line 166
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    iput-object v1, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    .line 167
    iget-object v2, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v1, v1, v3

    if-nez v1, :cond_47

    iget v1, p0, Landroid/widget/ColorTextView;->mColorSet:I

    :goto_11
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 169
    iget-object v1, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x41200000  # 10.0f

    div-float v0, v1, v2

    .line 171
    .local v0, "mDivisionFactor":F
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 172
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000  # 2.0f

    div-float/2addr v3, v4

    iget-object v4, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v4

    iget-object v5, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v0

    sub-float/2addr v3, v4

    iget-object v4, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    .line 171
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 173
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 174
    return-void

    .line 167
    .end local v0  # "mDivisionFactor":F
    :cond_47
    iget-object v1, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v1, v1, v3

    goto :goto_11
.end method

.method protected onMeasure(II)V
    .registers 8
    .param p1, "widthMeasureSpec"  # I
    .param p2, "heightMeasureSpec"  # I

    .prologue
    .line 96
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 97
    iget-object v2, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    const/4 v3, 0x2

    aget v2, v2, v3

    const/4 v3, 0x1

    if-le v2, v3, :cond_31

    const-string v1, " "

    .line 98
    .local v1, "s":Ljava/lang/String;
    :goto_d
    iget-object v2, p0, Landroid/widget/ColorTextView;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/widget/ColorTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    float-to-int v0, v2

    .line 101
    .local v0, "mWidth":I
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->getMeasuredHeight()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Landroid/widget/ColorTextView;->setMeasuredDimension(II)V

    .line 102
    return-void

    .line 97
    .end local v0  # "mWidth":I
    .end local v1  # "s":Ljava/lang/String;
    :cond_31
    const-string v1, ""

    goto :goto_d
.end method

.method public onScreenStateChange(Z)V
    .registers 2
    .param p1, "screenOn"  # Z

    .prologue
    .line 69
    return-void
.end method

.method public setKey()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 54
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v0, v1, v5

    .line 55
    .local v0, "s":Ljava/lang/String;
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_division"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 56
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v2, 0x4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_typefase"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 57
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v2, 0x2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_typefasestyle"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 58
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v2, 0x3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_zoom"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 59
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_color"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    .line 60
    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v5

    invoke-virtual {p0, v1}, Landroid/widget/ColorTextView;->update(Ljava/lang/String;)V

    .line 61
    return-void
.end method

.method public setKey(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "key"  # Ljava/lang/String;
    .param p2, "key2"  # Ljava/lang/String;

    .prologue
    .line 139
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    if-eqz v0, :cond_11

    .line 140
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 141
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v1, 0x3

    aput-object p2, v0, v1

    .line 143
    invoke-virtual {p0, p1}, Landroid/widget/ColorTextView;->update(Ljava/lang/String;)V

    .line 145
    :cond_11
    return-void
.end method

.method public setKeyTypeFase(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "s"  # Ljava/lang/String;
    .param p2, "s1"  # Ljava/lang/String;

    .prologue
    .line 64
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v1, 0x2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_typefase"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 65
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v1, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_typefasestyle"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 66
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/widget/ColorTextView;->update(Ljava/lang/String;)V

    .line 67
    return-void
.end method

.method public setScaleFactor(F)V
    .registers 2
    .param p1, "factor"  # F

    .prologue
    .line 128
    iput p1, p0, Landroid/widget/ColorTextView;->mFactor:F

    .line 129
    return-void
.end method

.method public setTextColor()V
    .registers 2

    .prologue
    .line 116
    const/4 v0, 0x0

    invoke-super {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->invalidate()V

    .line 118
    return-void
.end method

.method public setTextColor(I)V
    .registers 3
    .param p1, "color"  # I

    .prologue
    .line 109
    const/4 v0, 0x0

    invoke-super {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 110
    if-eqz p1, :cond_8

    .line 111
    iput p1, p0, Landroid/widget/ColorTextView;->mColorSet:I

    .line 112
    :cond_8
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->setTextColor()V

    .line 113
    return-void
.end method

.method public setTextSize(F)V
    .registers 4
    .param p1, "size"  # F

    .prologue
    const/4 v1, 0x3

    .line 122
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v0, v0, v1

    if-eqz v0, :cond_10

    .line 123
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v0, v0, v1

    int-to-float v0, v0

    iget v1, p0, Landroid/widget/ColorTextView;->mFactor:F

    mul-float p1, v0, v1

    .line 124
    :cond_10
    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 125
    return-void
.end method

.method public setTextSize(IF)V
    .registers 5
    .param p1, "unit"  # I
    .param p2, "size"  # F

    .prologue
    const/4 v1, 0x3

    .line 133
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v0, v0, v1

    if-eqz v0, :cond_10

    .line 134
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v0, v0, v1

    int-to-float v0, v0

    iget v1, p0, Landroid/widget/ColorTextView;->mFactor:F

    mul-float p2, v0, v1

    .line 135
    :cond_10
    const/4 v0, 0x2

    invoke-super {p0, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 136
    return-void
.end method

.method public update(Ljava/lang/String;)V
    .registers 5
    .param p1, "s"  # Ljava/lang/String;

    .prologue
    const/4 v2, 0x3

    .line 148
    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 149
    :cond_16
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->updateSettings()V

    .line 150
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->setTextColor()V

    .line 151
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v0, v0, v2

    if-eqz v0, :cond_2a

    .line 152
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    aget v0, v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/widget/ColorTextView;->setTextSize(F)V

    .line 153
    :cond_2a
    invoke-direct {p0}, Landroid/widget/ColorTextView;->updateTyperface()V

    .line 154
    invoke-virtual {p0}, Landroid/widget/ColorTextView;->invalidate()V

    .line 156
    :cond_30
    return-void
.end method

.method public updateSettings()V
    .registers 8

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 158
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v3

    const/4 v2, -0x1

    invoke-static {v1, v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    aput v1, v0, v3

    .line 159
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v6

    const/16 v2, 0x1e

    invoke-static {v1, v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    aput v1, v0, v6

    .line 160
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v5

    invoke-static {v1, v3}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    aput v1, v0, v5

    .line 161
    iget-object v0, p0, Landroid/widget/ColorTextView;->mValueKey:[I

    iget-object v1, p0, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    aget-object v1, v1, v4

    const/16 v2, 0x13

    invoke-static {v1, v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    aput v1, v0, v4

    .line 162
    return-void
.end method
