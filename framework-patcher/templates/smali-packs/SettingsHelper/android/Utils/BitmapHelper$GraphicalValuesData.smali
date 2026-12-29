.class public Landroid/Utils/BitmapHelper$GraphicalValuesData;
.super Ljava/lang/Object;
.source "BitmapHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/Utils/BitmapHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GraphicalValuesData"
.end annotation


# instance fields
.field public color_bg:I

.field public color_bg_three:I

.field public color_bg_two:I

.field public corner_radius:I

.field public direction:Landroid/Utils/BitmapHelper$GradientDirection;

.field public height:I

.field public isNeedScaledBitmap:Z

.field public source_bitmap:Landroid/graphics/Bitmap;

.field public stroke_color:I

.field public stroke_color_two:I

.field public stroke_width:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    .line 27
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    .line 28
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    .line 29
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_three:I

    .line 30
    sget-object v0, Landroid/Utils/BitmapHelper$GradientDirection;->Diagonal:Landroid/Utils/BitmapHelper$GradientDirection;

    iput-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    .line 31
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color:I

    .line 32
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color_two:I

    .line 33
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_width:I

    .line 34
    iput v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    .line 35
    iput v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    .line 36
    iput v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isNeedScaledBitmap:Z

    return-void
.end method

.method public static create()Landroid/Utils/BitmapHelper$GraphicalValuesData;
    .registers 1

    .prologue
    .line 40
    new-instance v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;

    invoke-direct {v0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;-><init>()V

    return-object v0
.end method

.method public static create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIII)Landroid/Utils/BitmapHelper$GraphicalValuesData;
    .registers 21
    .param p0, "source"  # Landroid/graphics/Bitmap;
    .param p1, "colorBg"  # I
    .param p2, "colorBgTwo"  # I
    .param p3, "colorBgThree"  # I
    .param p4, "direction"  # Landroid/Utils/BitmapHelper$GradientDirection;
    .param p5, "strokeColor"  # I
    .param p6, "strokeWidth"  # I
    .param p7, "Width"  # I
    .param p8, "Height"  # I
    .param p9, "cornerRadius"  # I

    .prologue
    .line 86
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-static/range {v0 .. v10}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIII)Landroid/Utils/BitmapHelper$GraphicalValuesData;

    move-result-object v0

    return-object v0
.end method

.method public static create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIII)Landroid/Utils/BitmapHelper$GraphicalValuesData;
    .registers 12
    .param p0, "source"  # Landroid/graphics/Bitmap;
    .param p1, "colorBg"  # I
    .param p2, "colorBgTwo"  # I
    .param p3, "colorBgThree"  # I
    .param p4, "direction"  # Landroid/Utils/BitmapHelper$GradientDirection;
    .param p5, "strokeColor"  # I
    .param p6, "strokeColorTwo"  # I
    .param p7, "strokeWidth"  # I
    .param p8, "Width"  # I
    .param p9, "Height"  # I
    .param p10, "cornerRadius"  # I

    .prologue
    .line 55
    new-instance v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;

    invoke-direct {v0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;-><init>()V

    .line 56
    .local v0, "data":Landroid/Utils/BitmapHelper$GraphicalValuesData;
    iput-object p0, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    .line 57
    iput p1, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    .line 58
    iput p2, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    .line 59
    iput p3, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_three:I

    .line 60
    if-eqz p4, :cond_11

    .line 61
    iput-object p4, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    .line 62
    :cond_11
    iput p5, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color:I

    .line 63
    iput p6, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color_two:I

    .line 64
    iput p7, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_width:I

    .line 65
    if-gtz p8, :cond_1a

    .line 66
    const/4 p8, 0x1

    .line 67
    :cond_1a
    iput p8, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    .line 68
    if-gtz p9, :cond_1f

    .line 69
    const/4 p9, 0x1

    .line 70
    :cond_1f
    iput p9, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    .line 71
    iput p10, v0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    .line 72
    return-object v0
.end method

.method public static create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIIZ)Landroid/Utils/BitmapHelper$GraphicalValuesData;
    .registers 24
    .param p0, "source"  # Landroid/graphics/Bitmap;
    .param p1, "colorBg"  # I
    .param p2, "colorBgTwo"  # I
    .param p3, "colorBgThree"  # I
    .param p4, "direction"  # Landroid/Utils/BitmapHelper$GradientDirection;
    .param p5, "strokeColor"  # I
    .param p6, "strokeWidth"  # I
    .param p7, "Width"  # I
    .param p8, "Height"  # I
    .param p9, "cornerRadius"  # I
    .param p10, "isScaled"  # Z

    .prologue
    .line 101
    const/4 v7, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-static/range {v1 .. v11}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIII)Landroid/Utils/BitmapHelper$GraphicalValuesData;

    move-result-object v12

    .line 102
    .local v12, "data":Landroid/Utils/BitmapHelper$GraphicalValuesData;
    move/from16 v0, p10

    iput-boolean v0, v12, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isNeedScaledBitmap:Z

    .line 103
    return-object v12
.end method


# virtual methods
.method public copy()Landroid/Utils/BitmapHelper$GraphicalValuesData;
    .registers 13

    .prologue
    .line 107
    iget-object v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    iget v3, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_three:I

    iget-object v4, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    iget v5, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color:I

    iget v6, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_color_two:I

    iget v7, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_width:I

    iget v8, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    iget v9, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    iget v10, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    invoke-static/range {v0 .. v10}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIII)Landroid/Utils/BitmapHelper$GraphicalValuesData;

    move-result-object v11

    .line 119
    .local v11, "data":Landroid/Utils/BitmapHelper$GraphicalValuesData;
    iget-boolean v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isNeedScaledBitmap:Z

    iput-boolean v0, v11, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isNeedScaledBitmap:Z

    .line 120
    return-object v11
.end method

.method getRect()Landroid/graphics/Rect;
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 124
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method getStrokeRect()Landroid/graphics/Rect;
    .registers 5

    .prologue
    .line 128
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_width:I

    .line 129
    .local v0, "k":I
    new-instance v1, Landroid/graphics/Rect;

    iget v2, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->width:I

    sub-int/2addr v2, v0

    iget v3, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->height:I

    sub-int/2addr v3, v0

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1
.end method

.method isCorner()Z
    .registers 2

    .prologue
    .line 149
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->corner_radius:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method isDoubleGradient()Z
    .registers 2

    .prologue
    .line 141
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isStok()Z

    move-result v0

    if-nez v0, :cond_10

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_three:I

    if-nez v0, :cond_10

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method isFrame()Z
    .registers 2

    .prologue
    .line 133
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->stroke_width:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method isStok()Z
    .registers 2

    .prologue
    .line 145
    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method isTripleGradient()Z
    .registers 2

    .prologue
    .line 137
    invoke-virtual {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;->isStok()Z

    move-result v0

    if-nez v0, :cond_10

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_two:I

    if-eqz v0, :cond_10

    iget v0, p0, Landroid/Utils/BitmapHelper$GraphicalValuesData;->color_bg_three:I

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method
