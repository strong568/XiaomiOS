.class public Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;
.super Landroid/Utils/BitmapHelper$GraphicalValuesData;
.source "BitmapHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/Utils/BitmapHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShapeGraphicalValuesData"
.end annotation


# instance fields
.field shape:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 153
    invoke-direct {p0}, Landroid/Utils/BitmapHelper$GraphicalValuesData;-><init>()V

    return-void
.end method

.method public static create()Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;
    .registers 1

    .prologue
    .line 157
    new-instance v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;

    invoke-direct {v0}, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;-><init>()V

    return-object v0
.end method

.method public static create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIII)Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;
    .registers 23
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
    .param p10, "shape"  # I

    .prologue
    .line 206
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-static/range {v0 .. v11}, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIIII)Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;

    move-result-object v0

    return-object v0
.end method

.method public static create(Landroid/graphics/Bitmap;IIILandroid/Utils/BitmapHelper$GradientDirection;IIIIIII)Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;
    .registers 13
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
    .param p11, "shape"  # I

    .prologue
    .line 173
    new-instance v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;

    invoke-direct {v0}, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;-><init>()V

    .line 174
    .local v0, "data":Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;
    iput-object p0, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->source_bitmap:Landroid/graphics/Bitmap;

    .line 175
    iput p1, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->color_bg:I

    .line 176
    iput p2, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->color_bg_two:I

    .line 177
    iput p3, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->color_bg_three:I

    .line 178
    if-eqz p4, :cond_11

    .line 179
    iput-object p4, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->direction:Landroid/Utils/BitmapHelper$GradientDirection;

    .line 180
    :cond_11
    iput p5, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_color:I

    .line 181
    iput p6, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_color_two:I

    .line 182
    iput p7, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->stroke_width:I

    .line 183
    if-gtz p8, :cond_1a

    .line 184
    const/4 p8, 0x1

    .line 185
    :cond_1a
    iput p8, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->width:I

    .line 186
    if-gtz p9, :cond_1f

    .line 187
    const/4 p9, 0x1

    .line 188
    :cond_1f
    iput p9, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->height:I

    .line 189
    iput p10, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->corner_radius:I

    .line 190
    iput p11, v0, Landroid/Utils/BitmapHelper$ShapeGraphicalValuesData;->shape:I

    .line 191
    return-object v0
.end method
