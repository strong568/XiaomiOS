.class public Landroid/widget/WaterBox$WaterData;
.super Ljava/lang/Object;
.source "WaterBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/WaterBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WaterData"
.end annotation


# instance fields
.field private edgeRot:F

.field private effectPer:F

.field private rot:F

.field private value:F

.field private waterAlpha:F


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/high16 v1, 0x42b40000  # 90.0f

    const/high16 v0, 0x3f800000  # 1.0f

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput v1, p0, Landroid/widget/WaterBox$WaterData;->edgeRot:F

    .line 228
    iput v1, p0, Landroid/widget/WaterBox$WaterData;->rot:F

    .line 229
    iput v0, p0, Landroid/widget/WaterBox$WaterData;->value:F

    .line 230
    iput v0, p0, Landroid/widget/WaterBox$WaterData;->waterAlpha:F

    return-void
.end method


# virtual methods
.method public getEdgeRot()F
    .registers 2

    .prologue
    .line 233
    iget v0, p0, Landroid/widget/WaterBox$WaterData;->edgeRot:F

    return v0
.end method

.method public getEffectPer()F
    .registers 2

    .prologue
    .line 237
    iget v0, p0, Landroid/widget/WaterBox$WaterData;->effectPer:F

    return v0
.end method

.method public getRot()F
    .registers 2

    .prologue
    .line 241
    iget v0, p0, Landroid/widget/WaterBox$WaterData;->rot:F

    return v0
.end method

.method public getValue()F
    .registers 2

    .prologue
    .line 245
    iget v0, p0, Landroid/widget/WaterBox$WaterData;->value:F

    return v0
.end method

.method public getWaterAlpha()F
    .registers 2

    .prologue
    .line 249
    iget v0, p0, Landroid/widget/WaterBox$WaterData;->waterAlpha:F

    return v0
.end method

.method public setEdgeRot(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 253
    iput p1, p0, Landroid/widget/WaterBox$WaterData;->edgeRot:F

    .line 254
    return-void
.end method

.method public setEffectPer(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 257
    iput p1, p0, Landroid/widget/WaterBox$WaterData;->effectPer:F

    .line 258
    return-void
.end method

.method public setRot(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 261
    iput p1, p0, Landroid/widget/WaterBox$WaterData;->rot:F

    .line 262
    return-void
.end method

.method public setValue(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 265
    iput p1, p0, Landroid/widget/WaterBox$WaterData;->value:F

    .line 266
    return-void
.end method

.method public setWaterAlpha(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 269
    iput p1, p0, Landroid/widget/WaterBox$WaterData;->waterAlpha:F

    .line 270
    return-void
.end method
