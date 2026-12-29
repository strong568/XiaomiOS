.class public Landroid/Utils/BitmapHelper;
.super Ljava/lang/Object;
.source "BitmapHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;,
        Landroid/Utils/BitmapHelper$GraphicalValuesData;,
        Landroid/Utils/BitmapHelper$GradientDirection;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/Utils/BitmapHelper$GraphicalValuesData;",
            ">(TT;)V"
        }
    .end annotation

    .prologue
    .local p0, "data":Landroid/Utils/BitmapHelper$GraphicalValuesData;, "TT;"
    const/4 v2, 0x2

    const/4 v1, 0x1

    .line 402
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    if-ge v0, v1, :cond_8

    .line 403
    iput v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    .line 404
    :cond_8
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    if-ge v0, v1, :cond_e

    .line 405
    iput v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    .line 406
    :cond_e
    return-void
.end method

.method private static createBitmap(II)Landroid/graphics/Bitmap;
    .registers 3
    .param p0, "width"  # I
    .param p1, "height"  # I

    .prologue
    const/4 v0, 0x1

    .line 409
    if-ge p0, v0, :cond_4

    .line 410
    const/4 p0, 0x2

    .line 411
    :cond_4
    if-ge p1, v0, :cond_7

    .line 412
    const/4 p1, 0x2

    .line 413
    :cond_7
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static createRectangleWithRoundedCorners(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Bitmap;
    .registers 11
    .param p0, "data"  # Landroid/Utils/BitmapHelper$GraphicalValuesData;

    .prologue
    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 212
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V

    .line 213
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    invoke-static {v0, v2}, Landroid/Utils/BitmapHelper;->createBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 214
    .local v7, "out":Landroid/graphics/Bitmap;
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 215
    .local v5, "paint":Landroid/graphics/Paint;
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 216
    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_95

    .line 217
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    invoke-static {v0, v2}, Landroid/Utils/BitmapHelper;->createBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    .line 218
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->createShader(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Shader;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 219
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    int-to-float v3, v2

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    int-to-float v4, v2

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 224
    :cond_3b
    :goto_3b
    invoke-virtual {v5}, Landroid/graphics/Paint;->reset()V

    .line 226
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 227
    .local v6, "canvas":Landroid/graphics/Canvas;
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->getPathRectangle(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Path;

    move-result-object v8

    .line 228
    .local v8, "path":Landroid/graphics/Path;
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isFrame()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 229
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 230
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 231
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->createStrokeShader(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Shader;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 232
    invoke-virtual {v6, v8, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 233
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 234
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 235
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->getPathRectangleStroke(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Path;

    move-result-object v8

    .line 236
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 237
    invoke-virtual {v6, v8, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 238
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 239
    invoke-virtual {v5}, Landroid/graphics/Paint;->reset()V

    .line 241
    :cond_7a
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 242
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 243
    invoke-virtual {v6, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 244
    iget-boolean v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isNeedScaledBitmap:Z

    if-eqz v0, :cond_ba

    .line 245
    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->getRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v6, v0, v1, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 248
    :goto_91
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 249
    return-object v7

    .line 221
    .end local v6  # "canvas":Landroid/graphics/Canvas;
    .end local v8  # "path":Landroid/graphics/Path;
    :cond_95
    iget-boolean v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isNeedScaledBitmap:Z

    if-eqz v0, :cond_3b

    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    if-ne v0, v2, :cond_ad

    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    if-eq v0, v2, :cond_3b

    .line 222
    :cond_ad
    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    iget v3, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    invoke-static {v0, v2, v3, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    goto :goto_3b

    .line 247
    .restart local v6  # "canvas":Landroid/graphics/Canvas;
    .restart local v8  # "path":Landroid/graphics/Path;
    :cond_ba
    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v0, v1, v1, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_91
.end method

.method private static createShader(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Shader;
    .registers 9
    .param p0, "data"  # Landroid/Utils/BitmapHelper$GraphicalValuesData;

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 277
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isTripleGradient()Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v0, 0x3

    new-array v5, v0, [I

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    aput v0, v5, v2

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    aput v0, v5, v3

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_three:I

    aput v0, v5, v4

    .line 281
    .local v5, "colors":[I
    :goto_19
    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    sget-object v3, Landroid/Utils/BitmapHelper$GradientDirection;->Vertical:Landroid/Utils/BitmapHelper$GradientDirection;

    if-eq v2, v3, :cond_51

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    int-to-float v3, v2

    :goto_24
    iget-object v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    sget-object v4, Landroid/Utils/BitmapHelper$GradientDirection;->Horizontal:Landroid/Utils/BitmapHelper$GradientDirection;

    if-eq v2, v4, :cond_53

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    int-to-float v4, v2

    :goto_2d
    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move v2, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0

    .line 279
    .end local v5  # "colors":[I
    :cond_35
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isDoubleGradient()Z

    move-result v0

    if-eqz v0, :cond_46

    new-array v5, v4, [I

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    aput v0, v5, v2

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    aput v0, v5, v3

    goto :goto_19

    :cond_46
    new-array v5, v4, [I

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    aput v0, v5, v2

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    aput v0, v5, v3

    goto :goto_19

    .restart local v5  # "colors":[I
    :cond_51
    move v3, v1

    .line 281
    goto :goto_24

    :cond_53
    move v4, v1

    goto :goto_2d
.end method

.method public static createShape(Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;)Landroid/graphics/Bitmap;
    .registers 11
    .param p0, "data"  # Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;

    .prologue
    const/4 v1, 0x0

    const/4 v9, 0x1

    .line 300
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V

    .line 301
    iget v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->width:I

    iget v2, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    invoke-static {v0, v2}, Landroid/Utils/BitmapHelper;->createBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 302
    .local v7, "out":Landroid/graphics/Bitmap;
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 303
    .local v5, "paint":Landroid/graphics/Paint;
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 304
    iget-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_91

    .line 305
    iget v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->width:I

    iget v2, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    invoke-static {v0, v2}, Landroid/Utils/BitmapHelper;->createBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    .line 306
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->createShader(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Shader;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 307
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v2, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->width:I

    int-to-float v3, v2

    iget v2, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    int-to-float v4, v2

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 312
    :cond_3b
    :goto_3b
    invoke-virtual {v5}, Landroid/graphics/Paint;->reset()V

    .line 314
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 315
    .local v6, "canvas":Landroid/graphics/Canvas;
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->getPath(Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;)Landroid/graphics/Path;

    move-result-object v8

    .line 316
    .local v8, "path":Landroid/graphics/Path;
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->isFrame()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 317
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 318
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 319
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->createStrokeShader(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Shader;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 320
    invoke-virtual {v6, v8, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 321
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 322
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 323
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->getPathStroke(Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;)Landroid/graphics/Path;

    move-result-object v8

    .line 324
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 325
    invoke-virtual {v6, v8, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 326
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 327
    invoke-virtual {v5}, Landroid/graphics/Paint;->reset()V

    .line 329
    :cond_7a
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 330
    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 331
    invoke-virtual {v6, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 332
    iget-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->getRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v6, v0, v1, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 333
    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    .line 334
    return-object v7

    .line 309
    .end local v6  # "canvas":Landroid/graphics/Canvas;
    .end local v8  # "path":Landroid/graphics/Path;
    :cond_91
    iget-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v1, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    if-ne v0, v1, :cond_a5

    iget-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v1, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->width:I

    if-eq v0, v1, :cond_3b

    .line 310
    :cond_a5
    iget-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->width:I

    iget v2, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    goto :goto_3b
.end method

.method private static createStrokeShader(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Shader;
    .registers 9
    .param p0, "data"  # Landroid/Utils/BitmapHelper$GraphicalValuesData;

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 289
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color_two:I

    if-eqz v0, :cond_2e

    new-array v5, v4, [I

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color:I

    aput v0, v5, v2

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color_two:I

    aput v0, v5, v3

    .line 292
    .local v5, "colors":[I
    :goto_12
    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    sget-object v3, Landroid/Utils/BitmapHelper$GradientDirection;->Vertical:Landroid/Utils/BitmapHelper$GradientDirection;

    if-eq v2, v3, :cond_39

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    int-to-float v3, v2

    :goto_1d
    iget-object v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    sget-object v4, Landroid/Utils/BitmapHelper$GradientDirection;->Horizontal:Landroid/Utils/BitmapHelper$GradientDirection;

    if-eq v2, v4, :cond_3b

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    int-to-float v4, v2

    :goto_26
    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move v2, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0

    .line 289
    .end local v5  # "colors":[I
    :cond_2e
    new-array v5, v4, [I

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color:I

    aput v0, v5, v2

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color:I

    aput v0, v5, v3

    goto :goto_12

    .restart local v5  # "colors":[I
    :cond_39
    move v3, v1

    .line 292
    goto :goto_1d

    :cond_3b
    move v4, v1

    goto :goto_26
.end method

.method private static getCircle(FI)Landroid/graphics/Path;
    .registers 6
    .param p0, "mRadius"  # F
    .param p1, "strokeWidth"  # I

    .prologue
    .line 395
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 396
    .local v0, "path":Landroid/graphics/Path;
    int-to-float v1, p1

    add-float/2addr v1, p0

    int-to-float v2, p1

    add-float/2addr v2, p0

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, p0, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 397
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 398
    return-object v0
.end method

.method public static getPath(Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;)Landroid/graphics/Path;
    .registers 11
    .param p0, "data"  # Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;

    .prologue
    const/4 v8, 0x4

    const/4 v5, 0x1

    const/high16 v9, 0x40000000  # 2.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    .line 356
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V

    .line 357
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    int-to-float v7, v7

    div-float v4, v7, v9

    .line 358
    .local v4, "mRadius":F
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    if-nez v7, :cond_17

    .line 359
    invoke-static {v4, v6}, Landroid/Utils/BitmapHelper;->getCircle(FI)Landroid/graphics/Path;

    move-result-object v5

    .line 369
    :goto_16
    return-object v5

    .line 360
    :cond_17
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    if-ne v7, v8, :cond_20

    .line 361
    invoke-static {v3, v3, v8, v4}, Landroid/Utils/BitmapHelper;->getShape(FFIF)Landroid/graphics/Path;

    move-result-object v5

    goto :goto_16

    .line 363
    :cond_20
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    const/16 v8, 0x14

    if-ne v7, v8, :cond_2b

    .line 364
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->getPathRectangle(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Path;

    move-result-object v5

    goto :goto_16

    .line 365
    :cond_2b
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    rem-int/lit8 v7, v7, 0x2

    if-nez v7, :cond_4e

    move v1, v5

    .line 366
    .local v1, "X":Z
    :goto_32
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    const/16 v8, 0xa

    if-le v7, v8, :cond_50

    move v0, v5

    .line 367
    .local v0, "Rot":Z
    :goto_39
    if-eqz v1, :cond_54

    if-eqz v0, :cond_52

    move v2, v3

    .line 368
    .local v2, "dX":F
    :goto_3e
    if-eqz v1, :cond_56

    if-eqz v0, :cond_43

    move v3, v4

    .line 369
    .local v3, "dY":F
    :cond_43
    :goto_43
    if-eqz v0, :cond_5b

    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    rem-int/lit8 v5, v5, 0xa

    :goto_49
    invoke-static {v2, v3, v5, v4}, Landroid/Utils/BitmapHelper;->getShape(FFIF)Landroid/graphics/Path;

    move-result-object v5

    goto :goto_16

    .end local v0  # "Rot":Z
    .end local v1  # "X":Z
    .end local v2  # "dX":F
    .end local v3  # "dY":F
    :cond_4e
    move v1, v6

    .line 365
    goto :goto_32

    .restart local v1  # "X":Z
    :cond_50
    move v0, v6

    .line 366
    goto :goto_39

    .restart local v0  # "Rot":Z
    :cond_52
    move v2, v4

    .line 367
    goto :goto_3e

    :cond_54
    move v2, v4

    goto :goto_3e

    .line 368
    .restart local v2  # "dX":F
    :cond_56
    if-eqz v0, :cond_43

    mul-float v3, v4, v9

    goto :goto_43

    .line 369
    .restart local v3  # "dY":F
    :cond_5b
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    goto :goto_49
.end method

.method public static getPathRectangle(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Path;
    .registers 7
    .param p0, "data"  # Landroid/Utils/BitmapHelper$GraphicalValuesData;

    .prologue
    .line 253
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V

    .line 254
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 255
    .local v1, "path":Landroid/graphics/Path;
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isCorner()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 256
    iget v3, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    int-to-float v3, v3

    const/high16 v4, 0x40800000  # 4.0f

    div-float/2addr v3, v4

    iget v4, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_width:I

    int-to-float v4, v4

    const/high16 v5, 0x41200000  # 10.0f

    div-float/2addr v4, v5

    sub-float v0, v3, v4

    .line 257
    .local v0, "k":F
    iget v3, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    int-to-float v3, v3

    iget v4, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    int-to-float v4, v4

    div-float/2addr v4, v0

    add-float v2, v3, v4

    .line 258
    .local v2, "radius":F
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->getRect()Landroid/graphics/Rect;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v3, v2, v2, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 261
    .end local v0  # "k":F
    .end local v2  # "radius":F
    :goto_33
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 262
    return-object v1

    .line 260
    :cond_37
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->getRect()Landroid/graphics/Rect;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto :goto_33
.end method

.method public static getPathRectangleStroke(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Path;
    .registers 6
    .param p0, "data"  # Landroid/Utils/BitmapHelper$GraphicalValuesData;

    .prologue
    .line 266
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V

    .line 267
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 268
    .local v0, "path":Landroid/graphics/Path;
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isCorner()Z

    move-result v1

    if-eqz v1, :cond_26

    .line 269
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->getStrokeRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    int-to-float v2, v2

    iget v3, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    int-to-float v3, v3

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 272
    :goto_22
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 273
    return-object v0

    .line 271
    :cond_26
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->getStrokeRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto :goto_22
.end method

.method public static getPathStroke(Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;)Landroid/graphics/Path;
    .registers 12
    .param p0, "data"  # Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;

    .prologue
    const/4 v10, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/high16 v9, 0x40000000  # 2.0f

    .line 338
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->checkSize(Landroid/Utils/BitmapHelper$GraphicalValuesData;)V

    .line 339
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    int-to-float v7, v7

    div-float/2addr v7, v9

    iget v8, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v8, v8

    sub-float v4, v7, v8

    .line 340
    .local v4, "mRadius":F
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    if-nez v7, :cond_1c

    .line 341
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    invoke-static {v4, v5}, Landroid/Utils/BitmapHelper;->getCircle(FI)Landroid/graphics/Path;

    move-result-object v5

    .line 352
    :goto_1b
    return-object v5

    .line 342
    :cond_1c
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    if-ne v7, v10, :cond_2f

    .line 343
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v5, v5

    iget v6, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v6, v6

    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v7, v7

    add-float/2addr v7, v4

    invoke-static {v5, v6, v10, v7}, Landroid/Utils/BitmapHelper;->getShape(FFIF)Landroid/graphics/Path;

    move-result-object v5

    goto :goto_1b

    .line 345
    :cond_2f
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    const/16 v8, 0x14

    if-ne v7, v8, :cond_3a

    .line 346
    invoke-static {p0}, Landroid/Utils/BitmapHelper;->getPathRectangleStroke(Landroid/Utils/BitmapHelper$GraphicalValuesData;)Landroid/graphics/Path;

    move-result-object v5

    goto :goto_1b

    .line 348
    :cond_3a
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    rem-int/lit8 v7, v7, 0x2

    if-nez v7, :cond_67

    move v1, v5

    .line 349
    .local v1, "X":Z
    :goto_41
    iget v7, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    const/16 v8, 0xa

    if-le v7, v8, :cond_69

    move v0, v5

    .line 350
    .local v0, "Rot":Z
    :goto_48
    if-eqz v1, :cond_71

    if-eqz v0, :cond_6b

    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v2, v5

    .line 351
    .local v2, "dX":F
    :goto_4f
    if-eqz v1, :cond_7b

    if-eqz v0, :cond_77

    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v5, v5

    add-float v3, v4, v5

    .line 352
    .local v3, "dY":F
    :goto_58
    if-eqz v0, :cond_89

    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    rem-int/lit8 v5, v5, 0xa

    :goto_5e
    iget v6, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v6, v6

    add-float/2addr v6, v4

    invoke-static {v2, v3, v5, v6}, Landroid/Utils/BitmapHelper;->getShape(FFIF)Landroid/graphics/Path;

    move-result-object v5

    goto :goto_1b

    .end local v0  # "Rot":Z
    .end local v1  # "X":Z
    .end local v2  # "dX":F
    .end local v3  # "dY":F
    :cond_67
    move v1, v6

    .line 348
    goto :goto_41

    .restart local v1  # "X":Z
    :cond_69
    move v0, v6

    .line 349
    goto :goto_48

    .line 350
    .restart local v0  # "Rot":Z
    :cond_6b
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v5, v5

    add-float v2, v4, v5

    goto :goto_4f

    :cond_71
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v5, v5

    add-float v2, v4, v5

    goto :goto_4f

    .line 351
    .restart local v2  # "dX":F
    :cond_77
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v3, v5

    goto :goto_58

    :cond_7b
    if-eqz v0, :cond_85

    mul-float v5, v4, v9

    iget v6, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v6, v6

    add-float v3, v5, v6

    goto :goto_58

    :cond_85
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    int-to-float v3, v5

    goto :goto_58

    .line 352
    .restart local v3  # "dY":F
    :cond_89
    iget v5, p0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    goto :goto_5e
.end method

.method private static getShape(FFIF)Landroid/graphics/Path;
    .registers 30
    .param p0, "dX"  # F
    .param p1, "dY"  # F
    .param p2, "numbCorners"  # I
    .param p3, "mRadius"  # F

    .prologue
    .line 373
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 374
    .local v3, "path":Landroid/graphics/Path;
    move/from16 v0, p0

    move/from16 v1, p1

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 375
    move/from16 v0, p0

    float-to-double v0, v0

    move-wide/from16 v20, v0

    move/from16 v0, p3

    float-to-double v0, v0

    move-wide/from16 v22, v0

    sub-double v8, v20, v22

    .local v8, "radNextX":D
    move/from16 v0, p1

    float-to-double v0, v0

    move-wide/from16 v20, v0

    move/from16 v0, p3

    float-to-double v0, v0

    move-wide/from16 v22, v0

    sub-double v10, v20, v22

    .line 379
    .local v10, "radNextY":D
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_25
    move/from16 v0, p2

    if-ge v2, v0, :cond_8b

    .line 380
    const-wide/high16 v20, 0x3ff0000000000000L  # 1.0

    const-wide/high16 v22, -0x4010000000000000L  # -1.0

    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->acos(D)D

    move-result-wide v22

    const-wide/high16 v24, 0x4000000000000000L  # 2.0

    mul-double v22, v22, v24

    move/from16 v0, p2

    int-to-double v0, v0

    move-wide/from16 v24, v0

    div-double v22, v22, v24

    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->cos(D)D

    move-result-wide v22

    mul-double v4, v20, v22

    .line 381
    .local v4, "polarX":D
    const-wide/high16 v20, 0x3ff0000000000000L  # 1.0

    const-wide/high16 v22, -0x4010000000000000L  # -1.0

    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->acos(D)D

    move-result-wide v22

    const-wide/high16 v24, 0x4000000000000000L  # 2.0

    mul-double v22, v22, v24

    move/from16 v0, p2

    int-to-double v0, v0

    move-wide/from16 v24, v0

    div-double v22, v22, v24

    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->sin(D)D

    move-result-wide v22

    mul-double v6, v20, v22

    .line 382
    .local v6, "polarY":D
    mul-double v20, v8, v4

    mul-double v22, v10, v6

    sub-double v12, v20, v22

    .line 383
    .local v12, "tempX":D
    mul-double v20, v8, v6

    mul-double v22, v10, v4

    add-double v14, v20, v22

    .line 384
    .local v14, "tempY":D
    move-wide v8, v12

    .line 385
    move-wide v10, v14

    .line 386
    move/from16 v0, p3

    float-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v16, v20, v8

    .line 387
    .local v16, "x":D
    move/from16 v0, p3

    float-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v18, v20, v10

    .line 388
    .local v18, "y":D
    move-wide/from16 v0, v16

    double-to-float v0, v0

    move/from16 v20, v0

    move-wide/from16 v0, v18

    double-to-float v0, v0

    move/from16 v21, v0

    move/from16 v0, v20

    move/from16 v1, v21

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 379
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 390
    .end local v4  # "polarX":D
    .end local v6  # "polarY":D
    .end local v12  # "tempX":D
    .end local v14  # "tempY":D
    .end local v16  # "x":D
    .end local v18  # "y":D
    :cond_8b
    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 391
    return-object v3
.end method
