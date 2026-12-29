.class public Landroid/widget/ImageDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ImageDrawable.java"

# interfaces
.implements Landroid/preference/CustomUpdater$CustomReceiver;


# static fields
.field private static TAG:Ljava/lang/String;


# instance fields
.field private countUpdate:I

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mColor:I

.field private mImageName:Ljava/lang/String;

.field private mName:Ljava/lang/String;

.field private mResources:Landroid/content/res/Resources;

.field private mTypeImage:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 35
    const-class v0, Landroid/widget/ImageDrawable;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/widget/ImageDrawable;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 86
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 31
    const-string v0, ""

    iput-object v0, p0, Landroid/widget/ImageDrawable;->mName:Ljava/lang/String;

    .line 32
    const-string v0, ""

    iput-object v0, p0, Landroid/widget/ImageDrawable;->mImageName:Ljava/lang/String;

    .line 37
    const/4 v0, 0x0

    iput v0, p0, Landroid/widget/ImageDrawable;->countUpdate:I

    .line 87
    return-void
.end method

.method private isValidateName()Z
    .registers 4

    .prologue
    .line 67
    iget v0, p0, Landroid/widget/ImageDrawable;->mTypeImage:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1c

    iget-object v0, p0, Landroid/widget/ImageDrawable;->mName:Ljava/lang/String;

    const-string/jumbo v1, "window_bg_"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/Utils/ImageDrawableHelper;->getCurentNameOfTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/ImageDrawable;->mImageName:Ljava/lang/String;

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_1c
    const/4 v0, 0x1

    .line 67
    :goto_1d
    return v0

    .line 68
    :cond_1e
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method private update()V
    .registers 8

    .prologue
    .line 106
    const/4 v3, 0x0

    iput-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 107
    const-string v3, "image_drawable_type"

    invoke-static {v3}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v2

    .line 108
    .local v2, "type":I
    iput v2, p0, Landroid/widget/ImageDrawable;->mTypeImage:I

    if-lez v2, :cond_42

    .line 110
    const/4 v3, 0x2

    if-ne v2, v3, :cond_46

    .line 111
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mName:Ljava/lang/String;

    const-string/jumbo v4, "window_bg_"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/Utils/ImageDrawableHelper;->getCurentNameOfTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 114
    .local v1, "name":Ljava/lang/String;
    :goto_1f
    iput-object v1, p0, Landroid/widget/ImageDrawable;->mImageName:Ljava/lang/String;

    .line 115
    invoke-static {v1}, Landroid/preference/MyPictureSelectionPreference;->getDrawableFromPath(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 116
    .local v0, "drawable":Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_42

    .line 117
    invoke-static {v0}, Landroid/Utils/ImageUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 118
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_42

    .line 119
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-static {}, Landroid/Utils/Utils;->getRealWidth()I

    move-result v4

    invoke-static {}, Landroid/Utils/Utils;->getRealHeight()I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v3, v4, v5, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 123
    .end local v0  # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v1  # "name":Ljava/lang/String;
    :cond_42
    invoke-virtual {p0}, Landroid/widget/ImageDrawable;->invalidateSelf()V

    .line 124
    return-void

    .line 113
    :cond_46
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "image_drawable_0_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/widget/ImageDrawable;->mName:Ljava/lang/String;

    const-string/jumbo v5, "window_bg_"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .restart local v1  # "name":Ljava/lang/String;
    goto :goto_1f
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 10
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 41
    if-eqz p1, :cond_52

    .line 42
    invoke-direct {p0}, Landroid/widget/ImageDrawable;->isValidateName()Z

    move-result v3

    if-eqz v3, :cond_59

    .line 43
    iget v3, p0, Landroid/widget/ImageDrawable;->mTypeImage:I

    if-lez v3, :cond_53

    iget-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_53

    .line 44
    iget-object v0, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 45
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    if-eq v3, v7, :cond_48

    .line 46
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 47
    .local v2, "width":I
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 48
    .local v1, "height":I
    iget-object v3, p0, Landroid/widget/ImageDrawable;->mBitmap:Landroid/graphics/Bitmap;

    mul-int v4, v2, v2

    div-int/2addr v4, v1

    invoke-static {v3, v5, v5, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 50
    invoke-virtual {p0}, Landroid/widget/ImageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {p0}, Landroid/widget/ImageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v0, v3, v4, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 52
    .end local v1  # "height":I
    .end local v2  # "width":I
    :cond_48
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p1, v0, v6, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 56
    .end local v0  # "bitmap":Landroid/graphics/Bitmap;
    :goto_50
    iput v5, p0, Landroid/widget/ImageDrawable;->countUpdate:I

    .line 64
    :cond_52
    :goto_52
    return-void

    .line 54
    :cond_53
    iget v3, p0, Landroid/widget/ImageDrawable;->mColor:I

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_50

    .line 58
    :cond_59
    iget v3, p0, Landroid/widget/ImageDrawable;->countUpdate:I

    const/4 v4, 0x3

    if-ge v3, v4, :cond_52

    .line 59
    iget v3, p0, Landroid/widget/ImageDrawable;->countUpdate:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Landroid/widget/ImageDrawable;->countUpdate:I

    .line 60
    invoke-direct {p0}, Landroid/widget/ImageDrawable;->update()V

    goto :goto_52
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 83
    const/4 v0, 0x0

    return v0
.end method

.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .registers 9
    .param p1, "r"  # Landroid/content/res/Resources;
    .param p2, "parser"  # Lorg/xmlpull/v1/XmlPullParser;
    .param p3, "attrs"  # Landroid/util/AttributeSet;
    .param p4, "theme"  # Landroid/content/res/Resources$Theme;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .prologue
    .line 91
    iput-object p1, p0, Landroid/widget/ImageDrawable;->mResources:Landroid/content/res/Resources;

    .line 93
    const-string v0, "http://schemas.android.com/apk/res/android"

    .line 94
    .local v0, "ANDROID_RESOURCE_TAG":Ljava/lang/String;
    if-eqz p3, :cond_25

    .line 95
    const-string v2, "name"

    invoke-interface {p3, v0, v2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 96
    .local v1, "s":Ljava/lang/String;
    if-eqz v1, :cond_25

    .line 97
    iput-object v1, p0, Landroid/widget/ImageDrawable;->mName:Ljava/lang/String;

    .line 98
    const-string v2, "color"

    const/4 v3, 0x0

    invoke-interface {p3, v0, v2, v3}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroid/widget/ImageDrawable;->mColor:I

    .line 99
    invoke-static {}, Landroid/preference/CustomUpdater;->getInstance()Landroid/preference/CustomUpdater;

    move-result-object v2

    const-string v3, "image_drawable_type"

    invoke-virtual {v2, p0, v3}, Landroid/preference/CustomUpdater;->addCustomReceiver(Landroid/preference/CustomUpdater$CustomReceiver;Ljava/lang/String;)V

    .line 100
    invoke-direct {p0}, Landroid/widget/ImageDrawable;->update()V

    .line 103
    .end local v1  # "s":Ljava/lang/String;
    :cond_25
    return-void
.end method

.method public onCustomChanged(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"  # Ljava/lang/String;

    .prologue
    .line 129
    const-string v0, "image_drawable_type"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 130
    invoke-direct {p0}, Landroid/widget/ImageDrawable;->update()V

    .line 132
    :cond_b
    return-void
.end method

.method public setAlpha(I)V
    .registers 2
    .param p1, "alpha"  # I

    .prologue
    .line 74
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2
    .param p1, "colorFilter"  # Landroid/graphics/ColorFilter;

    .prologue
    .line 79
    return-void
.end method
