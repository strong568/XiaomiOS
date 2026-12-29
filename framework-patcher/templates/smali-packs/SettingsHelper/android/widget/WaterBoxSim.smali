.class public Landroid/widget/WaterBoxSim;
.super Landroid/graphics/drawable/Drawable;
.source "WaterBoxSim.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/widget/WaterBoxSim$a;,
        Landroid/widget/WaterBoxSim$WaterData;
    }
.end annotation


# instance fields
.field private final CornersPath:Landroid/graphics/Path;

.field private CornersRect:Landroid/graphics/RectF;

.field TAG:Ljava/lang/String;

.field private VGa:Lmiui/animation/base/AnimConfig;

.field private WGa:Z

.field private XGa:[[F

.field private YGa:I

.field private ZGa:[F

.field private bHa:Z

.field private final cHa:Landroid/graphics/Paint;

.field private dX:F

.field private final data:Landroid/widget/WaterBoxSim$WaterData;

.field private endPoint:Landroid/graphics/PointF;

.field private final fHa:Landroid/graphics/Paint;

.field private final gHa:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lmiui/animation/base/AnimConfig;",
            ">;"
        }
    .end annotation
.end field

.field private hHa:F

.field private iHa:Landroid/graphics/PointF;

.field private initialized:Z

.field private isCharge:Z

.field private isSensorRegister:Z

.field private jHa:Landroid/graphics/PointF;

.field private kHa:Lmiui/animation/base/AnimConfig;

.field private lHa:Landroid/graphics/PointF;

.field private mBubblePaint:Landroid/graphics/Paint;

.field private mColor:I

.field private mContext:Landroid/content/Context;

.field private mCornerRadius:F

.field private mCount:I

.field private mDefColor:I

.field private mHa:Lmiui/animation/base/AnimConfig;

.field private mHandler:Landroid/os/Handler;

.field private mLastKey:Ljava/lang/String;

.field private mLastRegisterSensor:J

.field private mLevel:I

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mResources:Landroid/content/res/Resources;

.field private mSensor:Landroid/hardware/Sensor;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mSim:I

.field private mValue:F

.field private mValueSet:Z

.field private maxRadius:F

.field private minRadius:F

.field private nHa:Lmiui/animation/base/AnimConfig;

.field private pHa:F

.field private final points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private sleepRunable:Ljava/lang/Runnable;

.field private speed:F


# direct methods
.method public constructor <init>()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 47
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 48
    const-class v0, Landroid/widget/WaterBoxSim;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->TAG:Ljava/lang/String;

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [[F

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->XGa:[[F

    .line 52
    iput v3, p0, Landroid/widget/WaterBoxSim;->YGa:I

    .line 55
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->CornersPath:Landroid/graphics/Path;

    .line 56
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string/jumbo v2, "water_box"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    iput-boolean v0, p0, Landroid/widget/WaterBoxSim;->bHa:Z

    .line 57
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    .line 59
    new-instance v0, Landroid/widget/WaterBoxSim$WaterData;

    invoke-direct {v0}, Landroid/widget/WaterBoxSim$WaterData;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->CornersRect:Landroid/graphics/RectF;

    .line 62
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->fHa:Landroid/graphics/Paint;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->gHa:Ljava/util/List;

    .line 64
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v0}, Landroid/widget/WaterBoxSim$WaterData;->getRot()F

    move-result v0

    iput v0, p0, Landroid/widget/WaterBoxSim;->hHa:F

    .line 70
    const-string v0, "#330084FF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/widget/WaterBoxSim;->mColor:I

    .line 71
    const/high16 v0, 0x42400000  # 48.0f

    iput v0, p0, Landroid/widget/WaterBoxSim;->mCornerRadius:F

    .line 74
    const/high16 v0, 0x3f800000  # 1.0f

    iput v0, p0, Landroid/widget/WaterBoxSim;->mValue:F

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->points:Ljava/util/List;

    .line 79
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Landroid/widget/WaterBoxSim;->mLastRegisterSensor:J

    .line 82
    const/16 v0, 0x32

    iput v0, p0, Landroid/widget/WaterBoxSim;->mLevel:I

    .line 83
    const-string v0, "#ff0d84ff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/widget/WaterBoxSim;->mDefColor:I

    .line 84
    const/16 v0, 0x4b

    iput v0, p0, Landroid/widget/WaterBoxSim;->mCount:I

    .line 85
    const/high16 v0, 0x40a00000  # 5.0f

    iput v0, p0, Landroid/widget/WaterBoxSim;->minRadius:F

    .line 86
    const/high16 v0, 0x41a00000  # 20.0f

    iput v0, p0, Landroid/widget/WaterBoxSim;->maxRadius:F

    .line 87
    const v0, 0x3c23d70a  # 0.01f

    iput v0, p0, Landroid/widget/WaterBoxSim;->speed:F

    .line 88
    const/16 v0, 0x15e

    iget v1, p0, Landroid/widget/WaterBoxSim;->mCount:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Landroid/widget/WaterBoxSim;->dX:F

    .line 89
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->mBubblePaint:Landroid/graphics/Paint;

    .line 90
    iput-boolean v3, p0, Landroid/widget/WaterBoxSim;->isCharge:Z

    .line 91
    const-string v0, ""

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->mLastKey:Ljava/lang/String;

    .line 620
    new-instance v0, Landroid/widget/WaterBoxSim$1;

    invoke-direct {v0, p0}, Landroid/widget/WaterBoxSim$1;-><init>(Landroid/widget/WaterBoxSim;)V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->sleepRunable:Ljava/lang/Runnable;

    .line 626
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->mHandler:Landroid/os/Handler;

    .line 690
    new-instance v0, Landroid/widget/WaterBoxSim$2;

    invoke-direct {v0, p0}, Landroid/widget/WaterBoxSim$2;-><init>(Landroid/widget/WaterBoxSim;)V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private W(F)F
    .registers 4
    .param p1, "f2"  # F

    .prologue
    const/4 v0, 0x0

    .line 238
    cmpl-float v1, p1, v0

    if-nez v1, :cond_6

    :goto_5
    return v0

    :cond_6
    const/high16 v0, 0x3f800000  # 1.0f

    goto :goto_5
.end method

.method private X(F)Z
    .registers 4
    .param p1, "f2"  # F

    .prologue
    .line 242
    iget v0, p0, Landroid/widget/WaterBoxSim;->pHa:F

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41100000  # 9.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private Y(F)F
    .registers 14
    .param p1, "f2"  # F

    .prologue
    .line 246
    const/4 v8, 0x0

    .line 247
    .local v8, "f3":F
    const/4 v9, 0x0

    cmpg-float v9, p1, v9

    if-gez v9, :cond_7

    .line 248
    const/4 p1, 0x0

    .line 250
    :cond_7
    const/high16 v9, 0x3f800000  # 1.0f

    cmpl-float v9, p1, v9

    if-lez v9, :cond_f

    .line 251
    const/high16 p1, 0x3f800000  # 1.0f

    .line 253
    :cond_f
    float-to-double v0, p1

    .line 254
    .local v0, "d2":D
    const-wide/16 v10, 0x0

    cmpg-double v9, v0, v10

    if-ltz v9, :cond_1f

    const-wide v10, 0x3f847ae147ae147bL  # 0.01

    cmpl-double v9, v0, v10

    if-lez v9, :cond_20

    .line 255
    :cond_1f
    move v8, p1

    .line 257
    :cond_20
    float-to-double v2, v8

    .line 258
    .local v2, "d3":D
    const-wide v10, 0x3f847ae147ae147bL  # 0.01

    cmpl-double v9, v2, v10

    if-lez v9, :cond_36

    const-wide v10, 0x3f9eb851eb851eb8L  # 0.03

    cmpg-double v9, v2, v10

    if-gez v9, :cond_36

    .line 259
    const v8, 0x3cf5c28f  # 0.03f

    .line 261
    :cond_36
    float-to-double v4, v8

    .line 262
    .local v4, "d4":D
    const-wide v10, 0x3fef0a3d70a3d70aL  # 0.97

    cmpl-double v9, v4, v10

    if-lez v9, :cond_4c

    const-wide v10, 0x3fefae147ae147aeL  # 0.99

    cmpg-double v9, v4, v10

    if-gez v9, :cond_4c

    .line 263
    const v8, 0x3f7851ec  # 0.97f

    .line 265
    :cond_4c
    float-to-double v6, v8

    .line 266
    .local v6, "d5":D
    const-wide v10, 0x3fefae147ae147aeL  # 0.99

    cmpg-double v9, v6, v10

    if-ltz v9, :cond_5c

    const-wide/high16 v10, 0x3ff0000000000000L  # 1.0

    cmpl-double v9, v6, v10

    if-lez v9, :cond_5d

    .line 269
    .end local v8  # "f3":F
    :cond_5c
    :goto_5c
    return v8

    .restart local v8  # "f3":F
    :cond_5d
    const/high16 v8, 0x3f800000  # 1.0f

    goto :goto_5c
.end method

.method private Z(F)V
    .registers 11
    .param p1, "f2"  # F

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    const/high16 v6, 0x43b40000  # 360.0f

    const/high16 v5, 0x43340000  # 180.0f

    .line 273
    const/high16 v2, 0x43870000  # 270.0f

    cmpl-float v2, p1, v2

    if-lez v2, :cond_4a

    const/16 v2, 0x1c2

    :goto_e
    int-to-float v2, v2

    sub-float v0, p1, v2

    .line 274
    .local v0, "f3":F
    iget-object v2, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v2}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v2

    const/high16 v3, 0x3f800000  # 1.0f

    cmpl-float v2, v2, v3

    if-nez v2, :cond_23

    .line 275
    iget-object v2, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/WaterBoxSim$WaterData;->setEffectPer(F)V

    .line 277
    :cond_23
    iget-object v2, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v2}, Landroid/widget/WaterBoxSim$WaterData;->getEffectPer()F

    move-result v2

    const/high16 v3, 0x420c0000  # 35.0f

    mul-float/2addr v2, v3

    iget-object v3, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v3}, Landroid/widget/WaterBoxSim$WaterData;->getEffectPer()F

    move-result v3

    const/high16 v4, -0x3df40000  # -35.0f

    mul-float/2addr v3, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x42b40000  # 90.0f

    add-float v1, v2, v3

    .line 278
    .local v1, "min":F
    :goto_41
    iget v2, p0, Landroid/widget/WaterBoxSim;->hHa:F

    add-float/2addr v2, v5

    cmpl-float v2, v1, v2

    if-lez v2, :cond_4d

    .line 279
    sub-float/2addr v1, v6

    goto :goto_41

    .line 273
    .end local v0  # "f3":F
    .end local v1  # "min":F
    :cond_4a
    const/16 v2, 0x5a

    goto :goto_e

    .line 281
    .restart local v0  # "f3":F
    .restart local v1  # "min":F
    :cond_4d
    :goto_4d
    iget v2, p0, Landroid/widget/WaterBoxSim;->hHa:F

    sub-float/2addr v2, v5

    cmpg-float v2, v1, v2

    if-gez v2, :cond_56

    .line 282
    add-float/2addr v1, v6

    goto :goto_4d

    .line 284
    :cond_56
    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    aput-object v3, v2, v7

    invoke-static {v2}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "rot"

    aput-object v4, v3, v7

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v8

    const/4 v4, 0x2

    iget-object v5, p0, Landroid/widget/WaterBoxSim;->kHa:Lmiui/animation/base/AnimConfig;

    aput-object v5, v3, v4

    invoke-interface {v2, v3}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 285
    return-void
.end method

.method private a(Landroid/graphics/PointF;)I
    .registers 5
    .param p1, "pointF"  # Landroid/graphics/PointF;

    .prologue
    const/4 v2, 0x0

    .line 288
    iget v0, p1, Landroid/graphics/PointF;->x:F

    invoke-direct {p0, v0, v2}, Landroid/widget/WaterBoxSim;->l(FF)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 289
    const/4 v0, 0x2

    .line 294
    :goto_a
    return v0

    .line 291
    :cond_b
    iget v0, p1, Landroid/graphics/PointF;->x:F

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, v0, v1}, Landroid/widget/WaterBoxSim;->l(FF)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 292
    const/4 v0, 0x4

    goto :goto_a

    .line 294
    :cond_1a
    iget v0, p1, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, v0, v2}, Landroid/widget/WaterBoxSim;->l(FF)Z

    move-result v0

    if-nez v0, :cond_2f

    iget v0, p1, Landroid/graphics/PointF;->y:F

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, v0, v1}, Landroid/widget/WaterBoxSim;->l(FF)Z

    move-result v0

    if-nez v0, :cond_31

    :cond_2f
    const/4 v0, 0x1

    goto :goto_a

    :cond_31
    const/4 v0, 0x3

    goto :goto_a
.end method

.method private a(Landroid/graphics/PointF;FFF)Landroid/graphics/PointF;
    .registers 17
    .param p1, "pointF"  # Landroid/graphics/PointF;
    .param p2, "f2"  # F
    .param p3, "f3"  # F
    .param p4, "f4"  # F

    .prologue
    .line 298
    new-instance v7, Landroid/graphics/PointF;

    iget v8, p1, Landroid/graphics/PointF;->x:F

    invoke-direct {p0, p2}, Landroid/widget/WaterBoxSim;->ba(F)F

    move-result v9

    float-to-double v10, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v9, v10

    const/high16 v10, 0x420c0000  # 35.0f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    iget v9, p1, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, p2}, Landroid/widget/WaterBoxSim;->ba(F)F

    move-result v10

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    const/high16 v11, 0x420c0000  # 35.0f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    invoke-direct {v7, v8, v9}, Landroid/graphics/PointF;-><init>(FF)V

    .line 299
    .local v7, "pointF2":Landroid/graphics/PointF;
    iget v2, v7, Landroid/graphics/PointF;->y:F

    .line 300
    .local v2, "f5":F
    iget v3, p1, Landroid/graphics/PointF;->y:F

    .line 301
    .local v3, "f6":F
    sub-float v4, v2, v3

    .line 302
    .local v4, "f7":F
    iget v5, p1, Landroid/graphics/PointF;->x:F

    .line 303
    .local v5, "f8":F
    iget v6, v7, Landroid/graphics/PointF;->x:F

    .line 304
    .local v6, "f9":F
    sub-float v0, v5, v6

    .line 305
    .local v0, "f10":F
    mul-float v8, v6, v3

    mul-float v9, v5, v2

    sub-float/2addr v8, v9

    neg-float v1, v8

    .line 306
    .local v1, "f11":F
    new-instance v8, Landroid/graphics/PointF;

    mul-float v9, p4, v0

    sub-float v9, v1, v9

    div-float/2addr v9, v4

    mul-float v10, v4, p3

    sub-float v10, v1, v10

    div-float/2addr v10, v0

    invoke-direct {v8, v9, v10}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v8
.end method

.method private a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .registers 8
    .param p1, "pointF"  # Landroid/graphics/PointF;
    .param p2, "pointF2"  # Landroid/graphics/PointF;

    .prologue
    const/high16 v4, 0x40000000  # 2.0f

    .line 310
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget v2, p2, Landroid/graphics/PointF;->x:F

    add-float/2addr v1, v2

    div-float/2addr v1, v4

    iget v2, p1, Landroid/graphics/PointF;->y:F

    iget v3, p2, Landroid/graphics/PointF;->y:F

    add-float/2addr v2, v3

    div-float/2addr v2, v4

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method private a([F)V
    .registers 15
    .param p1, "fArr"  # [F

    .prologue
    const/4 v12, 0x2

    const/high16 v10, 0x41200000  # 10.0f

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 314
    iput-object p1, p0, Landroid/widget/WaterBoxSim;->ZGa:[F

    .line 315
    iget-object v3, p0, Landroid/widget/WaterBoxSim;->ZGa:[F

    .line 316
    .local v3, "fArr2":[F
    aget v7, v3, v12

    div-float v2, v7, v10

    .line 317
    .local v2, "f2":F
    aget v7, v3, v5

    div-float/2addr v7, v10

    neg-float v7, v7

    float-to-double v8, v7

    aget v7, p1, v6

    div-float/2addr v7, v10

    neg-float v7, v7

    float-to-double v10, v7

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    double-to-float v7, v8

    neg-float v7, v7

    invoke-direct {p0, v7}, Landroid/widget/WaterBoxSim;->aa(F)F

    move-result v1

    .line 318
    .local v1, "aa":F
    const/4 v7, 0x0

    cmpg-float v7, v1, v7

    if-gez v7, :cond_29

    .line 319
    const/high16 v7, 0x43b40000  # 360.0f

    add-float/2addr v1, v7

    .line 321
    :cond_29
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->isPeriod()Z

    move-result v7

    if-nez v7, :cond_69

    move v4, v5

    .line 322
    .local v4, "z":Z
    :goto_30
    invoke-direct {p0, v1}, Landroid/widget/WaterBoxSim;->X(F)Z

    move-result v0

    .line 323
    .local v0, "X":Z
    if-nez v4, :cond_38

    if-eqz v0, :cond_68

    .line 324
    :cond_38
    if-eqz v0, :cond_42

    .line 325
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, p0, Landroid/widget/WaterBoxSim;->mLastRegisterSensor:J

    .line 326
    iput v1, p0, Landroid/widget/WaterBoxSim;->pHa:F

    .line 328
    :cond_42
    invoke-direct {p0, v1}, Landroid/widget/WaterBoxSim;->Z(F)V

    .line 329
    new-array v7, v5, [Ljava/lang/Object;

    iget-object v8, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    aput-object v8, v7, v6

    invoke-static {v7}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v7

    new-array v8, v12, [Ljava/lang/Object;

    const-string v9, "effectPer"

    aput-object v9, v8, v6

    const/high16 v6, 0x3f800000  # 1.0f

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v9

    sub-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v8, v5

    invoke-interface {v7, v8}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 330
    invoke-virtual {p0}, Landroid/widget/WaterBoxSim;->invalidateSelf()V

    .line 332
    :cond_68
    return-void

    .end local v0  # "X":Z
    .end local v4  # "z":Z
    :cond_69
    move v4, v6

    .line 321
    goto :goto_30
.end method

.method private aa(F)F
    .registers 6
    .param p1, "f2"  # F

    .prologue
    .line 335
    const/high16 v2, 0x43340000  # 180.0f

    mul-float/2addr v2, p1

    float-to-double v0, v2

    .line 336
    .local v0, "d2":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    .line 337
    const-wide v2, 0x400921fb54442d18L  # Math.PI

    div-double v2, v0, v2

    double-to-float v2, v2

    return v2
.end method

.method static synthetic access$000(Landroid/widget/WaterBoxSim;)V
    .registers 1
    .param p0, "x0"  # Landroid/widget/WaterBoxSim;

    .prologue
    .line 47
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->updateColors()V

    return-void
.end method

.method static synthetic access$100(Landroid/widget/WaterBoxSim;)I
    .registers 2
    .param p0, "x0"  # Landroid/widget/WaterBoxSim;

    .prologue
    .line 47
    iget v0, p0, Landroid/widget/WaterBoxSim;->mSim:I

    return v0
.end method

.method static synthetic access$200(Landroid/widget/WaterBoxSim;F)V
    .registers 2
    .param p0, "x0"  # Landroid/widget/WaterBoxSim;
    .param p1, "x1"  # F

    .prologue
    .line 47
    invoke-direct {p0, p1}, Landroid/widget/WaterBoxSim;->updateLevel(F)V

    return-void
.end method

.method private b(FFI)Landroid/graphics/PointF;
    .registers 14
    .param p1, "f2"  # F
    .param p2, "f3"  # F
    .param p3, "i"  # I

    .prologue
    const/high16 v9, 0x7fc00000  # Float.NaN

    const/high16 v8, 0x40000000  # 2.0f

    .line 341
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    .line 342
    .local v2, "pointF":Landroid/graphics/PointF;
    const/high16 v4, 0x3f000000  # 0.5f

    sub-float/2addr v4, p1

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v1, v4, v5

    .line 343
    .local v1, "height":F
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v8

    invoke-direct {p0, p2}, Landroid/widget/WaterBoxSim;->ba(F)F

    move-result v5

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/PointF;->x:F

    .line 344
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v8

    invoke-direct {p0, p2}, Landroid/widget/WaterBoxSim;->ba(F)F

    move-result v5

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/PointF;->y:F

    .line 345
    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3}, Landroid/graphics/PointF;-><init>()V

    .line 346
    .local v3, "pointF2":Landroid/graphics/PointF;
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v8

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v5

    mul-int/2addr v5, p3

    int-to-float v5, v5

    div-float/2addr v5, v8

    add-float/2addr v4, v5

    iput v4, v3, Landroid/graphics/PointF;->x:F

    .line 347
    mul-int/lit8 v4, p3, 0x5a

    int-to-float v4, v4

    sub-float v0, p2, v4

    .line 348
    .local v0, "f4":F
    iget v4, v3, Landroid/graphics/PointF;->x:F

    invoke-direct {p0, v2, v0, v4, v9}, Landroid/widget/WaterBoxSim;->a(Landroid/graphics/PointF;FFF)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iput v4, v3, Landroid/graphics/PointF;->y:F

    .line 349
    iget-object v4, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v4}, Landroid/widget/WaterBoxSim$WaterData;->getRot()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x42b40000  # 90.0f

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_a5

    .line 350
    iget v4, v3, Landroid/graphics/PointF;->y:F

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v8

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v3, Landroid/graphics/PointF;->y:F

    .line 351
    iget v4, v3, Landroid/graphics/PointF;->y:F

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v8

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v3, Landroid/graphics/PointF;->y:F

    .line 352
    iget v4, v3, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, v2, v0, v9, v4}, Landroid/widget/WaterBoxSim;->a(Landroid/graphics/PointF;FFF)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iput v4, v3, Landroid/graphics/PointF;->x:F

    .line 354
    :cond_a5
    return-object v3
.end method

.method private ba(F)F
    .registers 8
    .param p1, "f2"  # F

    .prologue
    const-wide v4, 0x4066800000000000L  # 180.0

    .line 358
    float-to-double v0, p1

    .line 359
    .local v0, "d2":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    .line 360
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    .line 361
    const-wide v2, 0x400921fb54442d18L  # Math.PI

    mul-double/2addr v2, v0

    div-double/2addr v2, v4

    double-to-float v2, v2

    return v2
.end method

.method private f(FFF)F
    .registers 6
    .param p1, "f2"  # F
    .param p2, "f3"  # F
    .param p3, "f4"  # F

    .prologue
    .line 365
    const/high16 v0, 0x3f800000  # 1.0f

    sub-float/2addr v0, p1

    mul-float/2addr v0, p2

    mul-float v1, p1, p3

    add-float/2addr v0, v1

    return v0
.end method

.method private getHeight()I
    .registers 2

    .prologue
    .line 813
    const/16 v0, 0x96

    return v0
.end method

.method private getWidth()I
    .registers 2

    .prologue
    .line 809
    const/16 v0, 0xaf

    return v0
.end method

.method private init()V
    .registers 15

    .prologue
    .line 369
    iget-boolean v6, p0, Landroid/widget/WaterBoxSim;->initialized:Z

    if-nez v6, :cond_12a

    .line 370
    const/4 v6, 0x1

    iput-boolean v6, p0, Landroid/widget/WaterBoxSim;->initialized:Z

    .line 371
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const/high16 v7, 0x40000000  # 2.0f

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 372
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const/high16 v7, 0x42200000  # 40.0f

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 373
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const/high16 v7, -0x10000

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 375
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 376
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    iget v7, p0, Landroid/widget/WaterBoxSim;->mValue:F

    invoke-direct {p0, v7}, Landroid/widget/WaterBoxSim;->W(F)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/WaterBoxSim$WaterData;->setWaterAlpha(F)V

    .line 377
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->woa()V

    .line 378
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->fHa:Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 379
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    iput-object v6, p0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    .line 380
    iget-object v4, p0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    .line 381
    .local v4, "pointF":Landroid/graphics/PointF;
    const/4 v6, 0x0

    iput v6, v4, Landroid/graphics/PointF;->x:F

    .line 382
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v8}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v8

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    iput v6, v4, Landroid/graphics/PointF;->y:F

    .line 383
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    iput-object v6, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    .line 384
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v7

    int-to-float v7, v7

    iput v7, v6, Landroid/graphics/PointF;->x:F

    .line 385
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v8

    int-to-float v8, v8

    iget-object v9, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v9}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v9

    mul-float/2addr v8, v9

    sub-float/2addr v7, v8

    iput v7, v6, Landroid/graphics/PointF;->y:F

    .line 386
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_84
    const/4 v6, 0x5

    if-ge v2, v6, :cond_e4

    .line 387
    invoke-direct {p0, v2}, Landroid/widget/WaterBoxSim;->jl(I)F

    move-result v3

    .line 388
    .local v3, "jl":F
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->points:Ljava/util/List;

    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v3

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v10

    int-to-float v10, v10

    iget-object v11, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v11}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v11

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    invoke-direct {v7, v8, v9}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 389
    float-to-double v0, v3

    .line 390
    .local v0, "d2":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    .line 391
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->gHa:Ljava/util/List;

    new-instance v7, Lmiui/animation/base/AnimConfig;

    invoke-direct {v7}, Lmiui/animation/base/AnimConfig;-><init>()V

    const/4 v8, -0x2

    const/4 v9, 0x2

    new-array v9, v9, [F

    const/4 v10, 0x0

    const v11, 0x3f4ccccd  # 0.8f

    const-wide v12, 0x400921fb54442d18L  # Math.PI

    mul-double/2addr v12, v0

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    const/high16 v13, 0x3f000000  # 0.5f

    mul-float/2addr v12, v13

    sub-float/2addr v11, v12

    aput v11, v9, v10

    const/4 v10, 0x1

    const/high16 v11, 0x3f800000  # 1.0f

    aput v11, v9, v10

    invoke-static {v8, v9}, Lmiui/animation/utils/EaseManager;->getStyle(I[F)Lmiui/animation/utils/EaseManager$EaseStyle;

    move-result-object v8

    invoke-virtual {v7, v8}, Lmiui/animation/base/AnimConfig;->setEase(Lmiui/animation/utils/EaseManager$EaseStyle;)Lmiui/animation/base/AnimConfig;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 386
    add-int/lit8 v2, v2, 0x1

    goto :goto_84

    .line 393
    .end local v0  # "d2":D
    .end local v3  # "jl":F
    :cond_e4
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    iput-object v6, p0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    .line 394
    iget-object v5, p0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    .line 395
    .local v5, "pointF2":Landroid/graphics/PointF;
    const/4 v6, 0x0

    iput v6, v5, Landroid/graphics/PointF;->x:F

    .line 396
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v8}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v8

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    iput v6, v5, Landroid/graphics/PointF;->y:F

    .line 397
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    iput-object v6, p0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    .line 398
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v7

    int-to-float v7, v7

    iput v7, v6, Landroid/graphics/PointF;->x:F

    .line 399
    iget-object v6, p0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v8

    int-to-float v8, v8

    iget-object v9, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v9}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v9

    mul-float/2addr v8, v9

    sub-float/2addr v7, v8

    iput v7, v6, Landroid/graphics/PointF;->y:F

    .line 401
    .end local v2  # "i":I
    .end local v4  # "pointF":Landroid/graphics/PointF;
    .end local v5  # "pointF2":Landroid/graphics/PointF;
    :cond_12a
    return-void
.end method

.method private isPeriod()Z
    .registers 5

    .prologue
    .line 574
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/widget/WaterBoxSim;->mLastRegisterSensor:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-lez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private jl(I)F
    .registers 4
    .param p1, "i"  # I

    .prologue
    .line 404
    int-to-float v0, p1

    const/high16 v1, 0x40800000  # 4.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private k(FF)Landroid/widget/WaterBoxSim$a;
    .registers 8
    .param p1, "f2"  # F
    .param p2, "f3"  # F

    .prologue
    const/high16 v4, 0x43b40000  # 360.0f

    .line 408
    const/4 v3, -0x1

    invoke-direct {p0, p1, p2, v3}, Landroid/widget/WaterBoxSim;->b(FFI)Landroid/graphics/PointF;

    move-result-object v0

    .line 409
    .local v0, "b2":Landroid/graphics/PointF;
    const/4 v3, 0x1

    invoke-direct {p0, p1, p2, v3}, Landroid/widget/WaterBoxSim;->b(FFI)Landroid/graphics/PointF;

    move-result-object v1

    .line 410
    .local v1, "b3":Landroid/graphics/PointF;
    rem-float v2, p2, v4

    .line 411
    .local v2, "f4":F
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gez v3, :cond_14

    .line 412
    add-float/2addr v2, v4

    .line 414
    :cond_14
    const/high16 v3, 0x43340000  # 180.0f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1b

    .line 415
    move-object v0, v1

    .line 417
    :cond_1b
    new-instance v3, Landroid/widget/WaterBoxSim$a;

    invoke-direct {v3, v0, v1}, Landroid/widget/WaterBoxSim$a;-><init>(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-object v3
.end method

.method private l(FF)Z
    .registers 7
    .param p1, "f2"  # F
    .param p2, "f3"  # F

    .prologue
    .line 421
    sub-float v0, p1, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4008000000000000L  # 3.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private o(Landroid/graphics/Canvas;)V
    .registers 26
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 432
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v2}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v2

    float-to-double v0, v2

    move-wide/from16 v22, v0

    .line 433
    .local v22, "value":D
    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->isNaN(D)Z

    .line 434
    const-wide/high16 v8, 0x3fe0000000000000L  # 0.5

    sub-double v8, v22, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    .line 435
    .local v12, "abs":D
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 436
    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v2

    int-to-double v14, v2

    .line 437
    .local v14, "height":D
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    .line 438
    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    mul-double v8, v14, v12

    double-to-float v8, v8

    move-object/from16 v0, p0

    iget-object v9, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v5, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 439
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 440
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const v5, -0xff0100

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 441
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->points:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_78

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/PointF;

    .line 442
    .local v11, "next":Landroid/graphics/PointF;
    iget v5, v11, Landroid/graphics/PointF;->x:F

    iget v8, v11, Landroid/graphics/PointF;->y:F

    const/high16 v9, 0x41000000  # 8.0f

    move-object/from16 v0, p0

    iget-object v10, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v8, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_5c

    .line 444
    .end local v11  # "next":Landroid/graphics/PointF;
    :cond_78
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const/high16 v5, -0x10000

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 445
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    move-object/from16 v16, v0

    .line 446
    .local v16, "pointF":Landroid/graphics/PointF;
    move-object/from16 v0, v16

    iget v2, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v16

    iget v5, v0, Landroid/graphics/PointF;->y:F

    const/high16 v8, 0x41000000  # 8.0f

    move-object/from16 v0, p0

    iget-object v9, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v5, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 447
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    move-object/from16 v17, v0

    .line 448
    .local v17, "pointF2":Landroid/graphics/PointF;
    move-object/from16 v0, v17

    iget v2, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v17

    iget v5, v0, Landroid/graphics/PointF;->y:F

    const/high16 v8, 0x41000000  # 8.0f

    move-object/from16 v0, p0

    iget-object v9, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v5, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 449
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const v5, -0x777778

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 450
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    move-object/from16 v18, v0

    .line 451
    .local v18, "pointF3":Landroid/graphics/PointF;
    move-object/from16 v0, v18

    iget v3, v0, Landroid/graphics/PointF;->x:F

    .line 452
    .local v3, "f2":F
    move-object/from16 v0, v18

    iget v4, v0, Landroid/graphics/PointF;->y:F

    .line 453
    .local v4, "f3":F
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    move-object/from16 v19, v0

    .line 454
    .local v19, "pointF4":Landroid/graphics/PointF;
    move-object/from16 v0, v19

    iget v5, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v19

    iget v6, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v7, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 455
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    const/high16 v5, -0x10000

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 456
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    move-object/from16 v20, v0

    .line 457
    .local v20, "pointF5":Landroid/graphics/PointF;
    move-object/from16 v0, v20

    iget v6, v0, Landroid/graphics/PointF;->x:F

    .line 458
    .local v6, "f4":F
    move-object/from16 v0, v20

    iget v7, v0, Landroid/graphics/PointF;->y:F

    .line 459
    .local v7, "f5":F
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    move-object/from16 v21, v0

    .line 460
    .local v21, "pointF6":Landroid/graphics/PointF;
    move-object/from16 v0, v21

    iget v8, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v21

    iget v9, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v10, v0, Landroid/widget/WaterBoxSim;->cHa:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 461
    return-void
.end method

.method private ooa()V
    .registers 5

    .prologue
    const/4 v3, 0x2

    const/4 v2, -0x2

    .line 464
    iget-boolean v0, p0, Landroid/widget/WaterBoxSim;->WGa:Z

    if-nez v0, :cond_59

    .line 465
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/widget/WaterBoxSim;->WGa:Z

    .line 466
    new-instance v0, Lmiui/animation/base/AnimConfig;

    invoke-direct {v0}, Lmiui/animation/base/AnimConfig;-><init>()V

    new-array v1, v3, [F

    fill-array-data v1, :array_5a

    invoke-static {v2, v1}, Lmiui/animation/utils/EaseManager;->getStyle(I[F)Lmiui/animation/utils/EaseManager$EaseStyle;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/animation/base/AnimConfig;->setEase(Lmiui/animation/utils/EaseManager$EaseStyle;)Lmiui/animation/base/AnimConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->VGa:Lmiui/animation/base/AnimConfig;

    .line 467
    new-instance v0, Lmiui/animation/base/AnimConfig;

    invoke-direct {v0}, Lmiui/animation/base/AnimConfig;-><init>()V

    new-array v1, v3, [F

    fill-array-data v1, :array_62

    invoke-static {v2, v1}, Lmiui/animation/utils/EaseManager;->getStyle(I[F)Lmiui/animation/utils/EaseManager$EaseStyle;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/animation/base/AnimConfig;->setEase(Lmiui/animation/utils/EaseManager$EaseStyle;)Lmiui/animation/base/AnimConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->kHa:Lmiui/animation/base/AnimConfig;

    .line 468
    new-instance v0, Lmiui/animation/base/AnimConfig;

    invoke-direct {v0}, Lmiui/animation/base/AnimConfig;-><init>()V

    new-array v1, v3, [F

    fill-array-data v1, :array_6a

    invoke-static {v2, v1}, Lmiui/animation/utils/EaseManager;->getStyle(I[F)Lmiui/animation/utils/EaseManager$EaseStyle;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/animation/base/AnimConfig;->setEase(Lmiui/animation/utils/EaseManager$EaseStyle;)Lmiui/animation/base/AnimConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->nHa:Lmiui/animation/base/AnimConfig;

    .line 469
    new-instance v0, Lmiui/animation/base/AnimConfig;

    invoke-direct {v0}, Lmiui/animation/base/AnimConfig;-><init>()V

    new-array v1, v3, [F

    fill-array-data v1, :array_72

    invoke-static {v2, v1}, Lmiui/animation/utils/EaseManager;->getStyle(I[F)Lmiui/animation/utils/EaseManager$EaseStyle;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/animation/base/AnimConfig;->setEase(Lmiui/animation/utils/EaseManager$EaseStyle;)Lmiui/animation/base/AnimConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->mHa:Lmiui/animation/base/AnimConfig;

    .line 471
    :cond_59
    return-void

    .line 466
    :array_5a
    .array-data 4
        0x3f800000  # 1.0f
        0x3f666666  # 0.9f
    .end array-data

    .line 467
    :array_62
    .array-data 4
        0x3ecccccd  # 0.4f
        0x3f4ccccd  # 0.8f
    .end array-data

    .line 468
    :array_6a
    .array-data 4
        0x3f800000  # 1.0f
        0x3f800000  # 1.0f
    .end array-data

    .line 469
    :array_72
    .array-data 4
        0x3f666666  # 0.9f
        0x3f800000  # 1.0f
    .end array-data
.end method

.method private p(Landroid/graphics/Canvas;)V
    .registers 27
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 475
    new-instance v13, Landroid/graphics/PointF;

    const/16 v21, 0x0

    const/16 v22, 0x0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-direct {v13, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 476
    .local v13, "pointF":Landroid/graphics/PointF;
    new-instance v14, Landroid/graphics/PointF;

    const/16 v21, 0x0

    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-direct {v14, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 477
    .local v14, "pointF2":Landroid/graphics/PointF;
    new-instance v15, Landroid/graphics/PointF;

    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-direct {v15, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 478
    .local v15, "pointF3":Landroid/graphics/PointF;
    new-instance v16, Landroid/graphics/PointF;

    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    const/16 v22, 0x0

    move-object/from16 v0, v16

    move/from16 v1, v21

    move/from16 v2, v22

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 479
    .local v16, "pointF4":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    move-object/from16 v17, v0

    .line 480
    .local v17, "pointF5":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    move-object/from16 v18, v0

    .line 481
    .local v18, "pointF6":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Landroid/widget/WaterBoxSim;->a(Landroid/graphics/PointF;)I

    move-result v4

    .line 482
    .local v4, "a2":I
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Landroid/widget/WaterBoxSim;->a(Landroid/graphics/PointF;)I

    move-result v5

    .line 483
    .local v5, "a3":I
    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v4, v0, :cond_12b

    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v5, v0, :cond_12b

    .line 484
    const/16 v21, 0x4

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v13, v21, v22

    const/16 v22, 0x1

    aput-object v14, v21, v22

    const/16 v22, 0x2

    aput-object v15, v21, v22

    const/16 v22, 0x3

    aput-object v16, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .line 518
    .local v11, "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :goto_96
    invoke-static {v11}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 519
    new-instance v12, Landroid/graphics/Path;

    invoke-direct {v12}, Landroid/graphics/Path;-><init>()V

    .line 520
    .local v12, "path":Landroid/graphics/Path;
    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isNaN(F)Z

    move-result v21

    if-nez v21, :cond_b6

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v21

    if-eqz v21, :cond_cc

    .line 521
    :cond_b6
    const-string v21, "WaterBox"

    const-string v22, "endP.x error"

    invoke-static/range {v21 .. v22}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    move/from16 v0, v21

    move-object/from16 v1, v18

    iput v0, v1, Landroid/graphics/PointF;->x:F

    .line 524
    :cond_cc
    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isNaN(F)Z

    move-result v21

    if-nez v21, :cond_e4

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v21

    if-eqz v21, :cond_f4

    .line 525
    :cond_e4
    const-string v21, "WaterBox"

    const-string/jumbo v22, "startP.x error"

    invoke-static/range {v21 .. v22}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    const/16 v21, 0x0

    move/from16 v0, v21

    move-object/from16 v1, v17

    iput v0, v1, Landroid/graphics/PointF;->x:F

    .line 528
    :cond_f4
    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/PointF;->y:F

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v12, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 529
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_10b
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_33f

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Landroid/graphics/PointF;

    .line 530
    .local v19, "pointF7":Landroid/graphics/PointF;
    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v22, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/PointF;->y:F

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    invoke-virtual {v12, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_10b

    .line 485
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    .end local v12  # "path":Landroid/graphics/Path;
    .end local v19  # "pointF7":Landroid/graphics/PointF;
    :cond_12b
    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v4, v0, :cond_149

    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v5, v0, :cond_149

    .line 486
    const/16 v21, 0x1

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v13, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 487
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_149
    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v4, v0, :cond_16b

    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v5, v0, :cond_16b

    .line 488
    const/16 v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v13, v21, v22

    const/16 v22, 0x1

    aput-object v14, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 489
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_16b
    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v4, v0, :cond_191

    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v5, v0, :cond_191

    .line 490
    const/16 v21, 0x3

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v13, v21, v22

    const/16 v22, 0x1

    aput-object v14, v21, v22

    const/16 v22, 0x2

    aput-object v15, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 491
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_191
    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v4, v0, :cond_1bb

    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v5, v0, :cond_1bb

    .line 492
    const/16 v21, 0x4

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v14, v21, v22

    const/16 v22, 0x1

    aput-object v15, v21, v22

    const/16 v22, 0x2

    aput-object v16, v21, v22

    const/16 v22, 0x3

    aput-object v13, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 493
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_1bb
    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v4, v0, :cond_1d9

    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v5, v0, :cond_1d9

    .line 494
    const/16 v21, 0x1

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v14, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 495
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_1d9
    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v4, v0, :cond_1fb

    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v5, v0, :cond_1fb

    .line 496
    const/16 v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v14, v21, v22

    const/16 v22, 0x1

    aput-object v15, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 497
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_1fb
    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v4, v0, :cond_221

    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v5, v0, :cond_221

    .line 498
    const/16 v21, 0x3

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v14, v21, v22

    const/16 v22, 0x1

    aput-object v15, v21, v22

    const/16 v22, 0x2

    aput-object v16, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 499
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_221
    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v4, v0, :cond_243

    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v5, v0, :cond_243

    .line 500
    const/16 v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v14, v21, v22

    const/16 v22, 0x1

    aput-object v15, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 501
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_243
    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v4, v0, :cond_261

    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v5, v0, :cond_261

    .line 502
    const/16 v21, 0x1

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v15, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 503
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_261
    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v4, v0, :cond_283

    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v5, v0, :cond_283

    .line 504
    const/16 v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v15, v21, v22

    const/16 v22, 0x1

    aput-object v16, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 505
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_283
    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v4, v0, :cond_2a9

    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v5, v0, :cond_2a9

    .line 506
    const/16 v21, 0x3

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v15, v21, v22

    const/16 v22, 0x1

    aput-object v16, v21, v22

    const/16 v22, 0x2

    aput-object v13, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 507
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_2a9
    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v4, v0, :cond_2d3

    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v5, v0, :cond_2d3

    .line 508
    const/16 v21, 0x4

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v16, v21, v22

    const/16 v22, 0x1

    aput-object v13, v21, v22

    const/16 v22, 0x2

    aput-object v14, v21, v22

    const/16 v22, 0x3

    aput-object v15, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 509
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_2d3
    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v4, v0, :cond_2f1

    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v5, v0, :cond_2f1

    .line 510
    const/16 v21, 0x1

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v16, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 511
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_2f1
    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v4, v0, :cond_313

    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v5, v0, :cond_313

    .line 512
    const/16 v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v16, v21, v22

    const/16 v22, 0x1

    aput-object v13, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 513
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_313
    const/16 v21, 0x4

    move/from16 v0, v21

    if-ne v4, v0, :cond_339

    const/16 v21, 0x3

    move/from16 v0, v21

    if-ne v5, v0, :cond_339

    .line 514
    const/16 v21, 0x3

    move/from16 v0, v21

    new-array v0, v0, [Landroid/graphics/PointF;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v16, v21, v22

    const/16 v22, 0x1

    aput-object v13, v21, v22

    const/16 v22, 0x2

    aput-object v14, v21, v22

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    goto/16 :goto_96

    .line 516
    .end local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    :cond_339
    new-instance v21, Ljava/lang/IllegalStateException;

    invoke-direct/range {v21 .. v21}, Ljava/lang/IllegalStateException;-><init>()V

    throw v21

    .line 532
    .restart local v11  # "list":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/PointF;>;"
    .restart local v12  # "path":Landroid/graphics/Path;
    :cond_33f
    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/PointF;->y:F

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v12, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 533
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 534
    .local v8, "arrayList":Ljava/util/ArrayList;
    move-object/from16 v0, v17

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 535
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->points:Ljava/util/List;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 536
    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 537
    const/16 v21, 0x0

    move/from16 v0, v21

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/graphics/PointF;

    const/16 v22, 0x1

    move/from16 v0, v22

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Landroid/graphics/PointF;

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-direct {v0, v1, v2}, Landroid/widget/WaterBoxSim;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v6

    .line 538
    .local v6, "a4":Landroid/graphics/PointF;
    iget v0, v6, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    iget v0, v6, Landroid/graphics/PointF;->y:F

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v12, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 539
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v20

    .line 540
    .local v20, "size":I
    const/4 v9, 0x2

    .local v9, "i":I
    :goto_39e
    move/from16 v0, v20

    if-ge v9, v0, :cond_3e8

    .line 541
    add-int/lit8 v10, v9, -0x1

    .line 542
    .local v10, "i2":I
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/graphics/PointF;

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Landroid/graphics/PointF;

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-direct {v0, v1, v2}, Landroid/widget/WaterBoxSim;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v7

    .line 543
    .local v7, "a5":Landroid/graphics/PointF;
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/graphics/PointF;

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v22, v0

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/graphics/PointF;

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/PointF;->y:F

    move/from16 v21, v0

    iget v0, v7, Landroid/graphics/PointF;->x:F

    move/from16 v23, v0

    iget v0, v7, Landroid/graphics/PointF;->y:F

    move/from16 v24, v0

    move/from16 v0, v22

    move/from16 v1, v21

    move/from16 v2, v23

    move/from16 v3, v24

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 540
    add-int/lit8 v9, v9, 0x1

    goto :goto_39e

    .line 545
    .end local v7  # "a5":Landroid/graphics/PointF;
    .end local v10  # "i2":I
    :cond_3e8
    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v21, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/PointF;->y:F

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v12, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 546
    invoke-direct/range {p0 .. p0}, Landroid/widget/WaterBoxSim;->woa()V

    .line 547
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/widget/WaterBoxSim;->fHa:Landroid/graphics/Paint;

    move-object/from16 v21, v0

    move-object/from16 v0, p1

    move-object/from16 v1, v21

    invoke-virtual {v0, v12, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 548
    return-void
.end method

.method private poa()V
    .registers 14

    .prologue
    .line 551
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v7}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v7

    iget-object v8, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v8}, Landroid/widget/WaterBoxSim$WaterData;->getRot()F

    move-result v8

    invoke-direct {p0, v7, v8}, Landroid/widget/WaterBoxSim;->k(FF)Landroid/widget/WaterBoxSim$a;

    move-result-object v4

    .line 552
    .local v4, "k":Landroid/widget/WaterBoxSim$a;
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    invoke-virtual {v4}, Landroid/widget/WaterBoxSim$a;->ED()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->x:F

    iput v8, v7, Landroid/graphics/PointF;->x:F

    .line 553
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    invoke-virtual {v4}, Landroid/widget/WaterBoxSim$a;->ED()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->y:F

    iput v8, v7, Landroid/graphics/PointF;->y:F

    .line 554
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    invoke-virtual {v4}, Landroid/widget/WaterBoxSim$a;->DD()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->x:F

    iput v8, v7, Landroid/graphics/PointF;->x:F

    .line 555
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    invoke-virtual {v4}, Landroid/widget/WaterBoxSim$a;->DD()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->y:F

    iput v8, v7, Landroid/graphics/PointF;->y:F

    .line 556
    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    iget-object v9, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    aput-object v9, v7, v8

    invoke-static {v7}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v7

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    const-string v10, "edgeRot"

    aput-object v10, v8, v9

    const/4 v9, 0x1

    iget-object v10, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v10}, Landroid/widget/WaterBoxSim$WaterData;->getRot()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x2

    iget-object v10, p0, Landroid/widget/WaterBoxSim;->VGa:Lmiui/animation/base/AnimConfig;

    aput-object v10, v8, v9

    invoke-interface {v7, v8}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 557
    const/4 v1, 0x0

    .line 558
    .local v1, "i":I
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->points:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_68
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_dc

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/PointF;

    .line 559
    .local v6, "pointF":Landroid/graphics/PointF;
    add-int/lit8 v2, v1, 0x1

    .line 560
    .local v2, "i2":I
    invoke-direct {p0, v1}, Landroid/widget/WaterBoxSim;->jl(I)F

    move-result v3

    .line 561
    .local v3, "jl":F
    iget-object v8, p0, Landroid/widget/WaterBoxSim;->gHa:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/animation/base/AnimConfig;

    .line 562
    .local v0, "animConfig":Lmiui/animation/base/AnimConfig;
    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v6, v8, v9

    invoke-static {v8}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v8

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    const-string/jumbo v11, "x"

    aput-object v11, v9, v10

    const/4 v10, 0x1

    iget-object v11, p0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    iget v11, v11, Landroid/graphics/PointF;->x:F

    iget-object v12, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    iget v12, v12, Landroid/graphics/PointF;->x:F

    invoke-direct {p0, v3, v11, v12}, Landroid/widget/WaterBoxSim;->f(FFF)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v9, v10

    const/4 v10, 0x2

    aput-object v0, v9, v10

    invoke-interface {v8, v9}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 563
    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v6, v8, v9

    invoke-static {v8}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v8

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    const-string/jumbo v11, "y"

    aput-object v11, v9, v10

    const/4 v10, 0x1

    iget-object v11, p0, Landroid/widget/WaterBoxSim;->jHa:Landroid/graphics/PointF;

    iget v11, v11, Landroid/graphics/PointF;->y:F

    iget-object v12, p0, Landroid/widget/WaterBoxSim;->iHa:Landroid/graphics/PointF;

    iget v12, v12, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, v3, v11, v12}, Landroid/widget/WaterBoxSim;->f(FFF)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v9, v10

    const/4 v10, 0x2

    aput-object v0, v9, v10

    invoke-interface {v8, v9}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 564
    move v1, v2

    .line 565
    goto :goto_68

    .line 566
    .end local v0  # "animConfig":Lmiui/animation/base/AnimConfig;
    .end local v2  # "i2":I
    .end local v3  # "jl":F
    .end local v6  # "pointF":Landroid/graphics/PointF;
    :cond_dc
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v7}, Landroid/widget/WaterBoxSim$WaterData;->getValue()F

    move-result v7

    iget-object v8, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v8}, Landroid/widget/WaterBoxSim$WaterData;->getEdgeRot()F

    move-result v8

    invoke-direct {p0, v7, v8}, Landroid/widget/WaterBoxSim;->k(FF)Landroid/widget/WaterBoxSim$a;

    move-result-object v5

    .line 567
    .local v5, "k2":Landroid/widget/WaterBoxSim$a;
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    invoke-virtual {v5}, Landroid/widget/WaterBoxSim$a;->ED()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->x:F

    iput v8, v7, Landroid/graphics/PointF;->x:F

    .line 568
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->lHa:Landroid/graphics/PointF;

    invoke-virtual {v5}, Landroid/widget/WaterBoxSim$a;->ED()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->y:F

    iput v8, v7, Landroid/graphics/PointF;->y:F

    .line 569
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    invoke-virtual {v5}, Landroid/widget/WaterBoxSim$a;->DD()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->x:F

    iput v8, v7, Landroid/graphics/PointF;->x:F

    .line 570
    iget-object v7, p0, Landroid/widget/WaterBoxSim;->endPoint:Landroid/graphics/PointF;

    invoke-virtual {v5}, Landroid/widget/WaterBoxSim$a;->DD()Landroid/graphics/PointF;

    move-result-object v8

    iget v8, v8, Landroid/graphics/PointF;->y:F

    iput v8, v7, Landroid/graphics/PointF;->y:F

    .line 571
    return-void
.end method

.method private registerSensor()V
    .registers 4

    .prologue
    .line 584
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->mSensor:Landroid/hardware/Sensor;

    .line 585
    .local v0, "sensor":Landroid/hardware/Sensor;
    if-eqz v0, :cond_a

    .line 586
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 589
    :cond_a
    return-void
.end method

.method private setCorners()V
    .registers 5

    .prologue
    .line 592
    iget-object v3, p0, Landroid/widget/WaterBoxSim;->CornersPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 593
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->CornersPath:Landroid/graphics/Path;

    .line 594
    .local v1, "path":Landroid/graphics/Path;
    iget-object v2, p0, Landroid/widget/WaterBoxSim;->CornersRect:Landroid/graphics/RectF;

    .line 595
    .local v2, "rectF":Landroid/graphics/RectF;
    iget v0, p0, Landroid/widget/WaterBoxSim;->mCornerRadius:F

    .line 596
    .local v0, "f2":F
    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v0, v0, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 597
    iget-object v3, p0, Landroid/widget/WaterBoxSim;->CornersPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 598
    return-void
.end method

.method private setListenSensor()V
    .registers 3

    .prologue
    .line 578
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->registerSensor()V

    .line 579
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/widget/WaterBoxSim;->mLastRegisterSensor:J

    .line 580
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->updateValue()V

    .line 581
    return-void
.end method

.method private setUnListenSensor()V
    .registers 2

    .prologue
    .line 601
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->mSensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_9

    .line 602
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 605
    :cond_9
    return-void
.end method

.method private updateColors()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 97
    iget v1, p0, Landroid/widget/WaterBoxSim;->mSim:I

    if-nez v1, :cond_13

    .line 98
    const-string v1, "sim_one_color"

    invoke-static {v1, v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v0

    .line 101
    .local v0, "color":I
    :goto_b
    if-nez v0, :cond_f

    .line 102
    iget v0, p0, Landroid/widget/WaterBoxSim;->mDefColor:I

    .line 103
    :cond_f
    invoke-virtual {p0, v0}, Landroid/widget/WaterBoxSim;->setColor(I)V

    .line 104
    return-void

    .line 100
    .end local v0  # "color":I
    :cond_13
    const-string v1, "sim_two_color"

    invoke-static {v1, v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v0

    .restart local v0  # "color":I
    goto :goto_b
.end method

.method private updateLevel(F)V
    .registers 5
    .param p1, "level"  # F

    .prologue
    .line 705
    const/high16 v0, -0x40800000  # -1.0f

    cmpl-float v0, p1, v0

    if-nez v0, :cond_24

    .line 706
    const/4 p1, 0x0

    .line 712
    :goto_7
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateLevel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    invoke-virtual {p0, p1}, Landroid/widget/WaterBoxSim;->setValue(F)V

    .line 714
    return-void

    .line 709
    :cond_24
    const/high16 v0, 0x3f800000  # 1.0f

    add-float/2addr v0, p1

    const/high16 v1, 0x41800000  # 16.0f

    mul-float p1, v0, v1

    .line 710
    const v0, 0x3f733333  # 0.95f

    mul-float/2addr v0, p1

    const/high16 v1, 0x42c80000  # 100.0f

    div-float p1, v0, v1

    goto :goto_7
.end method

.method private updateValue()V
    .registers 5

    .prologue
    .line 425
    iget-boolean v0, p0, Landroid/widget/WaterBoxSim;->mValueSet:Z

    if-eqz v0, :cond_1a

    .line 426
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    const/high16 v1, 0x3f800000  # 1.0f

    iget v2, p0, Landroid/widget/WaterBoxSim;->mValue:F

    const v3, 0x3e99999a  # 0.3f

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/WaterBoxSim$WaterData;->setValue(F)V

    .line 427
    iget v0, p0, Landroid/widget/WaterBoxSim;->mValue:F

    invoke-virtual {p0, v0}, Landroid/widget/WaterBoxSim;->setValue(F)V

    .line 429
    :cond_1a
    return-void
.end method

.method private woa()V
    .registers 4

    .prologue
    .line 608
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->fHa:Landroid/graphics/Paint;

    iget v2, p0, Landroid/widget/WaterBoxSim;->mColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 609
    iget-object v0, p0, Landroid/widget/WaterBoxSim;->fHa:Landroid/graphics/Paint;

    .line 610
    .local v0, "paint":Landroid/graphics/Paint;
    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    invoke-virtual {v2}, Landroid/widget/WaterBoxSim$WaterData;->getWaterAlpha()F

    move-result v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 611
    return-void
.end method


# virtual methods
.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 4
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 614
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 615
    .local v0, "save":I
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->CornersPath:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 617
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 618
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 8
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 629
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Landroid/widget/WaterBoxSim;->sleepRunable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 630
    iget-boolean v1, p0, Landroid/widget/WaterBoxSim;->isSensorRegister:Z

    if-nez v1, :cond_10

    .line 631
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/widget/WaterBoxSim;->onVisibilityChanged(Landroid/view/View;I)V

    .line 632
    :cond_10
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 633
    .local v0, "save":I
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->CornersPath:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 634
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->poa()V

    .line 635
    const-string v1, "#3c000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 636
    invoke-direct {p0, p1}, Landroid/widget/WaterBoxSim;->p(Landroid/graphics/Canvas;)V

    .line 637
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 638
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Landroid/widget/WaterBoxSim;->sleepRunable:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1388

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 640
    invoke-virtual {p0}, Landroid/widget/WaterBoxSim;->invalidateSelf()V

    .line 642
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 120
    const/4 v0, 0x0

    return v0
.end method

.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .registers 10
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
    const/4 v4, 0x0

    const/16 v3, 0x64

    .line 127
    const-string v1, "slot"

    invoke-interface {p3, v4, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 128
    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_11

    .line 129
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Landroid/widget/WaterBoxSim;->mSim:I

    .line 131
    :cond_11
    iput-object p1, p0, Landroid/widget/WaterBoxSim;->mResources:Landroid/content/res/Resources;

    .line 132
    invoke-virtual {p0}, Landroid/widget/WaterBoxSim;->onAttachedToWindow()V

    .line 133
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->init()V

    .line 134
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getWidth()I

    move-result v1

    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->getHeight()I

    move-result v2

    invoke-virtual {p0, v1, v2, v3, v3}, Landroid/widget/WaterBoxSim;->onSizeChanged(IIII)V

    .line 135
    const/4 v1, 0x0

    invoke-virtual {p0, v4, v1}, Landroid/widget/WaterBoxSim;->onVisibilityChanged(Landroid/view/View;I)V

    .line 137
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"  # Landroid/hardware/Sensor;
    .param p2, "i"  # I

    .prologue
    .line 647
    return-void
.end method

.method public onAttachedToWindow()V
    .registers 5

    .prologue
    .line 654
    const-string v2, "android"

    invoke-static {v2}, Landroid/Utils/Utils;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Landroid/widget/WaterBoxSim;->mContext:Landroid/content/Context;

    const-string v3, "sensor"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 656
    .local v1, "systemService":Ljava/lang/Object;
    if-eqz v1, :cond_73

    .line 657
    check-cast v1, Landroid/hardware/SensorManager;

    .end local v1  # "systemService":Ljava/lang/Object;
    iput-object v1, p0, Landroid/widget/WaterBoxSim;->mSensorManager:Landroid/hardware/SensorManager;

    .line 658
    iget-object v2, p0, Landroid/widget/WaterBoxSim;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    iput-object v2, p0, Landroid/widget/WaterBoxSim;->mSensor:Landroid/hardware/Sensor;

    .line 659
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->ooa()V

    .line 660
    const/high16 v2, 0x3f000000  # 0.5f

    invoke-virtual {p0, v2}, Landroid/widget/WaterBoxSim;->setValue(F)V

    .line 661
    const/high16 v2, 0x41c00000  # 24.0f

    invoke-virtual {p0, v2}, Landroid/widget/WaterBoxSim;->setCornerRadius(F)V

    .line 662
    const-string v2, "#ff0d84ff"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/WaterBoxSim;->setColor(I)V

    .line 679
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 680
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 681
    const-string v2, "my.settings.intent.sim_one_color.CHANGE"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 682
    const-string v2, "my.settings.intent.sim_level.CHANGE"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 683
    const-string v2, "my.settings.intent.sim_two_color.CHANGE"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 684
    iget-object v2, p0, Landroid/widget/WaterBoxSim;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/widget/WaterBoxSim;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 685
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->updateColors()V

    .line 686
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sim_level_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/widget/WaterBoxSim;->mSim:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Landroid/widget/WaterBoxSim;->updateLevel(F)V

    .line 688
    .end local v0  # "intentFilter":Landroid/content/IntentFilter;
    :cond_73
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 1

    .prologue
    .line 718
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->setUnListenSensor()V

    .line 719
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 3
    .param p1, "canvas"  # Landroid/graphics/Canvas;

    .prologue
    .line 722
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->poa()V

    .line 723
    const-string v0, "#2b000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 724
    invoke-direct {p0, p1}, Landroid/widget/WaterBoxSim;->p(Landroid/graphics/Canvas;)V

    .line 729
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->isPeriod()Z

    move-result v0

    if-nez v0, :cond_18

    .line 730
    invoke-virtual {p0}, Landroid/widget/WaterBoxSim;->invalidateSelf()V

    .line 733
    :cond_18
    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 6
    .param p1, "z"  # Z
    .param p2, "i"  # I
    .param p3, "i2"  # I
    .param p4, "i3"  # I
    .param p5, "i4"  # I

    .prologue
    .line 737
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->init()V

    .line 738
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 13
    .param p1, "sensorEvent"  # Landroid/hardware/SensorEvent;

    .prologue
    const/4 v10, 0x2

    const/4 v9, 0x3

    .line 741
    if-eqz p1, :cond_3e

    .line 742
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 743
    .local v0, "fArr":[F
    iget-object v1, p0, Landroid/widget/WaterBoxSim;->XGa:[[F

    .line 744
    .local v1, "fArr2":[[F
    iget v3, p0, Landroid/widget/WaterBoxSim;->YGa:I

    .line 745
    .local v3, "i":I
    aput-object v0, v1, v3

    .line 746
    add-int/lit8 v7, v3, 0x1

    iput v7, p0, Landroid/widget/WaterBoxSim;->YGa:I

    .line 747
    iget v7, p0, Landroid/widget/WaterBoxSim;->YGa:I

    if-ne v7, v10, :cond_3e

    .line 748
    const/4 v7, 0x0

    iput v7, p0, Landroid/widget/WaterBoxSim;->YGa:I

    .line 749
    new-array v2, v9, [F

    .line 750
    .local v2, "fArr3":[F
    const/4 v4, 0x0

    .local v4, "i2":I
    :goto_1a
    if-ge v4, v9, :cond_2e

    .line 751
    const/4 v5, 0x0

    .local v5, "i3":I
    :goto_1d
    if-ge v5, v10, :cond_2b

    .line 752
    aget v7, v2, v4

    aget-object v8, v1, v5

    aget v8, v8, v4

    add-float/2addr v7, v8

    aput v7, v2, v4

    .line 751
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 750
    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 755
    .end local v5  # "i3":I
    :cond_2e
    const/4 v6, 0x0

    .local v6, "i4":I
    :goto_2f
    if-ge v6, v9, :cond_3b

    .line 756
    aget v7, v2, v6

    const/high16 v8, 0x40000000  # 2.0f

    div-float/2addr v7, v8

    aput v7, v2, v6

    .line 755
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 758
    :cond_3b
    invoke-direct {p0, v2}, Landroid/widget/WaterBoxSim;->a([F)V

    .line 761
    .end local v0  # "fArr":[F
    .end local v1  # "fArr2":[[F
    .end local v2  # "fArr3":[F
    .end local v3  # "i":I
    .end local v4  # "i2":I
    .end local v6  # "i4":I
    :cond_3e
    return-void
.end method

.method public onSizeChanged(IIII)V
    .registers 9
    .param p1, "i"  # I
    .param p2, "i2"  # I
    .param p3, "i3"  # I
    .param p4, "i4"  # I

    .prologue
    const/4 v3, 0x0

    .line 765
    new-instance v0, Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Landroid/widget/WaterBoxSim;->CornersRect:Landroid/graphics/RectF;

    .line 766
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->setCorners()V

    .line 767
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 4
    .param p1, "view"  # Landroid/view/View;
    .param p2, "i"  # I

    .prologue
    .line 771
    if-nez p2, :cond_d

    .line 772
    iget-boolean v0, p0, Landroid/widget/WaterBoxSim;->isSensorRegister:Z

    if-nez v0, :cond_c

    .line 773
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/widget/WaterBoxSim;->isSensorRegister:Z

    .line 774
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->setListenSensor()V

    .line 781
    :cond_c
    :goto_c
    return-void

    .line 776
    :cond_d
    iget-boolean v0, p0, Landroid/widget/WaterBoxSim;->isSensorRegister:Z

    if-eqz v0, :cond_c

    .line 777
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/widget/WaterBoxSim;->isSensorRegister:Z

    .line 778
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->setUnListenSensor()V

    goto :goto_c
.end method

.method public setAlpha(I)V
    .registers 2
    .param p1, "alpha"  # I

    .prologue
    .line 111
    return-void
.end method

.method public setColor(I)V
    .registers 2
    .param p1, "i"  # I

    .prologue
    .line 784
    iput p1, p0, Landroid/widget/WaterBoxSim;->mColor:I

    .line 785
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->woa()V

    .line 786
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2
    .param p1, "colorFilter"  # Landroid/graphics/ColorFilter;

    .prologue
    .line 116
    return-void
.end method

.method public setCornerRadius(F)V
    .registers 2
    .param p1, "f2"  # F

    .prologue
    .line 789
    iput p1, p0, Landroid/widget/WaterBoxSim;->mCornerRadius:F

    .line 790
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->setCorners()V

    .line 791
    return-void
.end method

.method public setDebug(Z)V
    .registers 2
    .param p1, "z"  # Z

    .prologue
    .line 794
    iput-boolean p1, p0, Landroid/widget/WaterBoxSim;->bHa:Z

    .line 795
    return-void
.end method

.method public setValue(F)V
    .registers 11
    .param p1, "f2"  # F

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 798
    iput-boolean v5, p0, Landroid/widget/WaterBoxSim;->mValueSet:Z

    .line 799
    invoke-direct {p0}, Landroid/widget/WaterBoxSim;->ooa()V

    .line 800
    invoke-direct {p0, p1}, Landroid/widget/WaterBoxSim;->Y(F)F

    move-result v1

    .line 801
    .local v1, "Y":F
    iput v1, p0, Landroid/widget/WaterBoxSim;->mValue:F

    .line 802
    new-array v2, v5, [Ljava/lang/Object;

    iget-object v3, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    aput-object v3, v2, v6

    invoke-static {v2}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v2

    new-array v3, v8, [Ljava/lang/Object;

    const-string/jumbo v4, "value"

    aput-object v4, v3, v6

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, p0, Landroid/widget/WaterBoxSim;->mHa:Lmiui/animation/base/AnimConfig;

    aput-object v4, v3, v7

    invoke-interface {v2, v3}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 803
    invoke-direct {p0, v1}, Landroid/widget/WaterBoxSim;->W(F)F

    move-result v0

    .line 804
    .local v0, "W":F
    new-array v2, v5, [Ljava/lang/Object;

    iget-object v3, p0, Landroid/widget/WaterBoxSim;->data:Landroid/widget/WaterBoxSim$WaterData;

    aput-object v3, v2, v6

    invoke-static {v2}, Lmiui/animation/Folme;->useValue([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    move-result-object v2

    new-array v3, v8, [Ljava/lang/Object;

    const-string/jumbo v4, "waterAlpha"

    aput-object v4, v3, v6

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, p0, Landroid/widget/WaterBoxSim;->nHa:Lmiui/animation/base/AnimConfig;

    aput-object v4, v3, v7

    invoke-interface {v2, v3}, Lmiui/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiui/animation/IStateStyle;

    .line 805
    invoke-virtual {p0}, Landroid/widget/WaterBoxSim;->invalidateSelf()V

    .line 806
    return-void
.end method
