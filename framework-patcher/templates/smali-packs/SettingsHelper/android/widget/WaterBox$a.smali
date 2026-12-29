.class public Landroid/widget/WaterBox$a;
.super Ljava/lang/Object;
.source "WaterBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/WaterBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private endPoint:Landroid/graphics/PointF;

.field private lHa:Landroid/graphics/PointF;


# direct methods
.method public constructor <init>(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 3
    .param p1, "pointF"  # Landroid/graphics/PointF;
    .param p2, "pointF2"  # Landroid/graphics/PointF;

    .prologue
    .line 277
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    iput-object p1, p0, Landroid/widget/WaterBox$a;->lHa:Landroid/graphics/PointF;

    .line 279
    iput-object p2, p0, Landroid/widget/WaterBox$a;->endPoint:Landroid/graphics/PointF;

    .line 280
    return-void
.end method


# virtual methods
.method public DD()Landroid/graphics/PointF;
    .registers 2

    .prologue
    .line 283
    iget-object v0, p0, Landroid/widget/WaterBox$a;->endPoint:Landroid/graphics/PointF;

    return-object v0
.end method

.method public ED()Landroid/graphics/PointF;
    .registers 2

    .prologue
    .line 287
    iget-object v0, p0, Landroid/widget/WaterBox$a;->lHa:Landroid/graphics/PointF;

    return-object v0
.end method

.method public hashCode()I
    .registers 6

    .prologue
    .line 291
    iget-object v2, p0, Landroid/widget/WaterBox$a;->lHa:Landroid/graphics/PointF;

    .line 292
    .local v2, "pointF":Landroid/graphics/PointF;
    const/4 v1, 0x0

    .line 293
    .local v1, "i":I
    if-eqz v2, :cond_16

    invoke-virtual {v2}, Landroid/graphics/PointF;->hashCode()I

    move-result v4

    :goto_9
    mul-int/lit8 v0, v4, 0x1f

    .line 294
    .local v0, "hashCode":I
    iget-object v3, p0, Landroid/widget/WaterBox$a;->endPoint:Landroid/graphics/PointF;

    .line 295
    .local v3, "pointF2":Landroid/graphics/PointF;
    if-eqz v3, :cond_13

    .line 296
    invoke-virtual {v3}, Landroid/graphics/PointF;->hashCode()I

    move-result v1

    .line 298
    :cond_13
    add-int v4, v0, v1

    return v4

    .line 293
    .end local v0  # "hashCode":I
    .end local v3  # "pointF2":Landroid/graphics/PointF;
    :cond_16
    const/4 v4, 0x0

    goto :goto_9
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .prologue
    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LineEndPoints(startPoint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/WaterBox$a;->lHa:Landroid/graphics/PointF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", endPoint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/WaterBox$a;->endPoint:Landroid/graphics/PointF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
