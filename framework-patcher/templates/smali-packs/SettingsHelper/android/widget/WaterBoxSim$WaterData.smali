.class public Landroid/widget/WaterBoxSim$WaterData;
.super Ljava/lang/Object;
.source "WaterBoxSim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/WaterBoxSim;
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

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    iput v1, p0, Landroid/widget/WaterBoxSim$WaterData;->edgeRot:F

    .line 147
    iput v1, p0, Landroid/widget/WaterBoxSim$WaterData;->rot:F

    .line 148
    iput v0, p0, Landroid/widget/WaterBoxSim$WaterData;->value:F

    .line 149
    iput v0, p0, Landroid/widget/WaterBoxSim$WaterData;->waterAlpha:F

    return-void
.end method


# virtual methods
.method public getEdgeRot()F
    .registers 2

    .prologue
    .line 152
    iget v0, p0, Landroid/widget/WaterBoxSim$WaterData;->edgeRot:F

    return v0
.end method

.method public getEffectPer()F
    .registers 2

    .prologue
    .line 156
    iget v0, p0, Landroid/widget/WaterBoxSim$WaterData;->effectPer:F

    return v0
.end method

.method public getRot()F
    .registers 2

    .prologue
    .line 160
    iget v0, p0, Landroid/widget/WaterBoxSim$WaterData;->rot:F

    return v0
.end method

.method public getValue()F
    .registers 2

    .prologue
    .line 164
    iget v0, p0, Landroid/widget/WaterBoxSim$WaterData;->value:F

    return v0
.end method

.method public getWaterAlpha()F
    .registers 2

    .prologue
    .line 168
    iget v0, p0, Landroid/widget/WaterBoxSim$WaterData;->waterAlpha:F

    return v0
.end method

.method public setEdgeRot(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 172
    iput p1, p0, Landroid/widget/WaterBoxSim$WaterData;->edgeRot:F

    .line 173
    return-void
.end method

.method public setEffectPer(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 176
    iput p1, p0, Landroid/widget/WaterBoxSim$WaterData;->effectPer:F

    .line 177
    return-void
.end method

.method public setRot(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 180
    iput p1, p0, Landroid/widget/WaterBoxSim$WaterData;->rot:F

    .line 181
    return-void
.end method

.method public setValue(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 184
    iput p1, p0, Landroid/widget/WaterBoxSim$WaterData;->value:F

    .line 185
    return-void
.end method

.method public setWaterAlpha(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 188
    iput p1, p0, Landroid/widget/WaterBoxSim$WaterData;->waterAlpha:F

    .line 189
    return-void
.end method
