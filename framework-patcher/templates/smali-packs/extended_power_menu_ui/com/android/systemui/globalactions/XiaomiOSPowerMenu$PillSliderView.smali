.class final Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;
.super Landroid/view/View;
.source "XiaomiOSPowerMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PillSliderView"
.end annotation


# instance fields
.field private final mBgPaint:Landroid/graphics/Paint;

.field private final mBorderPaint:Landroid/graphics/Paint;

.field private mBottomActive:Z

.field private final mBottomIcon:I

.field private final mChevronPaint:Landroid/graphics/Paint;

.field private final mDensity:F

.field private final mDotPaint:Landroid/graphics/Paint;

.field private mDownY:F

.field private mDragging:Z

.field private mHapticFired:Z

.field private final mIconFillPaint:Landroid/graphics/Paint;

.field private final mIconPaint:Landroid/graphics/Paint;

.field private final mListener:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;

.field private final mPath:Landroid/graphics/Path;

.field private final mPillRect:Landroid/graphics/RectF;

.field private mSpringAnim:Landroid/animation/ValueAnimator;

.field private mThumbOffset:F

.field private final mThumbPaint:Landroid/graphics/Paint;

.field private mTopActive:Z

.field private final mTopIcon:I


# direct methods
.method constructor <init>(Landroid/content/Context;IIZZLcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;)V
    .registers 9

    .line 519
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 496
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBgPaint:Landroid/graphics/Paint;

    .line 497
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBorderPaint:Landroid/graphics/Paint;

    .line 498
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbPaint:Landroid/graphics/Paint;

    .line 499
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    .line 500
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDotPaint:Landroid/graphics/Paint;

    .line 501
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    .line 502
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    .line 503
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    .line 504
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    .line 506
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    .line 520
    iput p2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mTopIcon:I

    .line 521
    iput p3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBottomIcon:I

    .line 522
    iput-boolean p4, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mTopActive:Z

    .line 523
    iput-boolean p5, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBottomActive:Z

    .line 524
    iput-object p6, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mListener:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;

    .line 525
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    .line 527
    const/4 p1, 0x0

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 529
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBorderPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 530
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBorderPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x3f800000    # 1.0f

    iget p3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 531
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBorderPaint:Landroid/graphics/Paint;

    const p2, 0x4dffffff    # 5.3687088E8f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 533
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 534
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 535
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41000000    # 8.0f

    iget p3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr p3, p2

    const/high16 p2, 0x40400000    # 3.0f

    iget p4, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr p4, p2

    const/high16 p2, 0x35000000

    invoke-virtual {p1, p3, v0, p4, p2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 537
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    const p2, 0x40133333    # 2.3f

    iget p3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 539
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 540
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 541
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    const p2, -0xd68601

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 543
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDotPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 545
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 546
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    const p2, 0x40066666    # 2.1f

    iget p3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 547
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 548
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 550
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 551
    return-void
.end method

.method static synthetic access$802(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;F)F
    .registers 2

    .line 488
    iput p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    return p1
.end method

.method private drawIcon(Landroid/graphics/Canvas;IFFFIZ)V
    .registers 31

    .line 681
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v1, p2

    move/from16 v15, p3

    move/from16 v14, p4

    move/from16 v13, p5

    const/16 v2, 0xff

    move/from16 v3, p6

    invoke-static {v3, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 682
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 683
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 685
    const v8, 0x3f0ccccd    # 0.55f

    const v2, 0x3f1eb852    # 0.62f

    const/4 v9, 0x1

    if-ne v1, v9, :cond_97

    .line 687
    mul-float v10, v13, v2

    .line 688
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    sub-float v11, v15, v10

    sub-float v12, v14, v10

    add-float v6, v15, v10

    add-float v5, v14, v10

    invoke-virtual {v1, v11, v12, v6, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 689
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    iget v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    const/high16 v3, 0x40200000    # 2.5f

    mul-float/2addr v2, v3

    iget v4, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 690
    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v13, v1

    .line 691
    const/4 v1, -0x1

    move v4, v1

    :goto_4b
    if-gt v4, v9, :cond_95

    .line 692
    int-to-float v1, v4

    mul-float v2, v10, v8

    mul-float v16, v1, v2

    .line 693
    add-float v17, v15, v16

    sub-float v18, v12, v13

    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v17

    move-object/from16 v19, v3

    move v3, v12

    move/from16 v20, v4

    move/from16 v4, v17

    move/from16 v21, v5

    move/from16 v5, v18

    move/from16 v18, v6

    move-object/from16 v6, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 694
    add-float v5, v21, v13

    iget-object v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move/from16 v3, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 695
    add-float v16, v14, v16

    sub-float v4, v11, v13

    iget-object v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move v2, v11

    move/from16 v3, v16

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 696
    add-float v4, v18, v13

    iget-object v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move/from16 v2, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 691
    add-int/lit8 v4, v20, 0x1

    move/from16 v6, v18

    move/from16 v5, v21

    goto :goto_4b

    .line 698
    :cond_95
    goto/16 :goto_2ff

    :cond_97
    const/4 v3, 0x2

    const v4, 0x3f6147ae    # 0.88f

    if-ne v1, v3, :cond_101

    .line 700
    mul-float v1, v13, v4

    .line 701
    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v13

    .line 702
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 703
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    sub-float v4, v15, v2

    sub-float v5, v14, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 704
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float v6, v15, v2

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 705
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    sub-float v5, v14, v2

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 706
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float v8, v15, v1

    invoke-virtual {v3, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 707
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float/2addr v2, v14

    invoke-virtual {v3, v8, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 708
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 709
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float v8, v14, v1

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 710
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 711
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 712
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    sub-float v1, v15, v1

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 713
    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 714
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 715
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 716
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 717
    goto/16 :goto_2ff

    :cond_101
    const/4 v3, 0x3

    const v9, 0x3e19999a    # 0.15f

    const v5, 0x3f59999a    # 0.85f

    if-ne v1, v3, :cond_13c

    .line 719
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    mul-float v2, v13, v5

    sub-float v3, v15, v2

    sub-float v4, v14, v2

    add-float v5, v15, v2

    add-float/2addr v2, v14

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 720
    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    const/high16 v3, -0x3da40000    # -55.0f

    const/high16 v4, 0x43910000    # 290.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 721
    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v1, v13

    sub-float v3, v14, v1

    mul-float v1, v13, v9

    sub-float v5, v14, v1

    iget-object v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v4, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2ff

    .line 722
    :cond_13c
    const/4 v3, 0x4

    const v10, 0x3f51eb85    # 0.82f

    if-ne v1, v3, :cond_1ab

    .line 724
    mul-float v9, v13, v5

    .line 725
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    sub-float v2, v15, v9

    sub-float v3, v14, v9

    add-float v4, v15, v9

    add-float v5, v14, v9

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 726
    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x420c0000    # 35.0f

    const v4, 0x43938000    # 295.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 727
    mul-float/2addr v10, v9

    add-float v1, v15, v10

    .line 728
    mul-float/2addr v9, v8

    sub-float v2, v14, v9

    .line 729
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 730
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v4, 0x40866666    # 4.2f

    iget v5, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v5, v4

    sub-float v4, v1, v5

    const/high16 v5, 0x3f000000    # 0.5f

    iget v6, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v6, v5

    sub-float v5, v2, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 731
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v4, 0x3f4ccccd    # 0.8f

    iget v5, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v5, v4

    add-float/2addr v5, v1

    iget v4, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    const v6, 0x3fe66666    # 1.8f

    mul-float/2addr v4, v6

    add-float/2addr v4, v2

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 732
    iget-object v3, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget v4, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v4, v6

    add-float/2addr v1, v4

    const v4, 0x40666666    # 3.6f

    iget v5, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v5, v4

    sub-float/2addr v2, v5

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 733
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 734
    goto/16 :goto_2ff

    :cond_1ab
    const/4 v3, 0x5

    if-ne v1, v3, :cond_270

    .line 736
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 737
    invoke-virtual {v7, v15, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 738
    const/high16 v1, 0x42340000    # 45.0f

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->rotate(F)V

    .line 739
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 740
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    neg-float v3, v13

    const v4, 0x3f733333    # 0.95f

    mul-float/2addr v4, v3

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 741
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v4, 0x3e23d70a    # 0.16f

    mul-float v8, v13, v4

    const/high16 v11, 0x3e800000    # 0.25f

    mul-float/2addr v11, v3

    invoke-virtual {v1, v8, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 742
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v12, 0x3f6b851f    # 0.92f

    mul-float v5, v13, v12

    mul-float/2addr v9, v13

    invoke-virtual {v1, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 743
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v16, 0x3eb33333    # 0.35f

    mul-float v12, v13, v16

    invoke-virtual {v1, v5, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 744
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v13

    invoke-virtual {v1, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 745
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    mul-float/2addr v2, v13

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 746
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v8, 0x3ee147ae    # 0.44f

    mul-float v4, v13, v8

    mul-float/2addr v10, v13

    invoke-virtual {v1, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 747
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v17, 0x3f75c28f    # 0.96f

    mul-float v8, v13, v17

    invoke-virtual {v1, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 748
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 749
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, v3

    invoke-virtual {v1, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 750
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 751
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, v3

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 752
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 753
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 754
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 755
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 756
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 757
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 758
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 759
    if-nez p7, :cond_2ff

    .line 760
    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v13

    sub-float v2, v15, v1

    sub-float v3, v14, v1

    add-float v4, v15, v1

    add-float/2addr v1, v14

    iget-object v5, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move/from16 p2, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p5, v1

    move-object/from16 p6, v5

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2ff

    .line 762
    :cond_270
    const/4 v3, 0x6

    if-ne v1, v3, :cond_2ff

    .line 764
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 765
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    mul-float v3, v13, v4

    sub-float v3, v14, v3

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 766
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    mul-float v4, v13, v8

    sub-float v17, v15, v4

    mul-float/2addr v2, v13

    sub-float v21, v15, v2

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v13

    sub-float v6, v14, v5

    const v8, 0x3e6147ae    # 0.22f

    mul-float/2addr v8, v13

    add-float/2addr v8, v14

    move-object/from16 v16, v1

    move/from16 v18, v3

    move/from16 v19, v21

    move/from16 v20, v6

    move/from16 v22, v8

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 767
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    mul-float v9, v13, v10

    sub-float v10, v15, v9

    const v11, 0x3f051eb8    # 0.52f

    mul-float/2addr v11, v13

    add-float/2addr v11, v14

    invoke-virtual {v1, v10, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 768
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float/2addr v9, v15

    invoke-virtual {v1, v9, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 769
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float v9, v15, v2

    invoke-virtual {v1, v9, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 770
    iget-object v8, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float v11, v15, v4

    move v10, v6

    move v12, v3

    move/from16 v13, p3

    move v14, v3

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 771
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 772
    iget-object v1, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 773
    const v1, 0x3f47ae14    # 0.78f

    mul-float v1, v1, p5

    add-float v1, p4, v1

    iget-object v2, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v1, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 774
    if-eqz p7, :cond_2ff

    .line 775
    const v1, 0x3f59999a    # 0.85f

    mul-float v1, v1, p5

    sub-float v2, v15, v1

    sub-float v3, p4, v1

    add-float v4, v15, v1

    add-float v1, p4, v1

    iget-object v5, v0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconPaint:Landroid/graphics/Paint;

    move/from16 p2, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p5, v1

    move-object/from16 p6, v5

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 778
    :cond_2ff
    :goto_2ff
    return-void
.end method

.method private maxTravel(II)F
    .registers 4

    .line 581
    int-to-float p2, p2

    .line 582
    const v0, 0x3ec7ae14    # 0.39f

    mul-float/2addr p2, v0

    .line 583
    int-to-float p1, p1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    sub-float/2addr p1, p2

    const/high16 p2, 0x41000000    # 8.0f

    iget v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v0, p2

    sub-float/2addr p1, v0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 26

    .line 598
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-virtual/range {p0 .. p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->getWidth()I

    move-result v0

    .line 599
    invoke-virtual/range {p0 .. p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->getHeight()I

    move-result v1

    .line 600
    if-lez v0, :cond_1ab

    if-gtz v1, :cond_12

    goto/16 :goto_1ab

    .line 604
    :cond_12
    int-to-float v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v10, v2, v3

    .line 605
    int-to-float v4, v1

    mul-float v5, v4, v3

    .line 606
    nop

    .line 607
    const v6, 0x3ec7ae14    # 0.39f

    mul-float v11, v2, v6

    .line 608
    invoke-direct {v8, v1, v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->maxTravel(II)F

    move-result v0

    .line 609
    iget v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    mul-float/2addr v1, v0

    add-float v12, v5, v1

    .line 612
    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v0, v3

    .line 613
    iget-object v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    sub-float/2addr v2, v0

    sub-float v3, v4, v0

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 614
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    iget-object v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 615
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPillRect:Landroid/graphics/RectF;

    iget-object v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 618
    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v0, v1

    add-float v6, v11, v0

    .line 619
    sub-float/2addr v4, v11

    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v0, v1

    sub-float v13, v4, v0

    .line 620
    const/high16 v0, 0x41480000    # 12.5f

    iget v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float v14, v1, v0

    .line 623
    iget-boolean v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mTopActive:Z

    const/high16 v1, 0x41a80000    # 21.0f

    const v2, 0x552979ff

    if-eqz v0, :cond_6b

    .line 624
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 625
    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v0, v1

    iget-object v3, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v10, v6, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 627
    :cond_6b
    iget-boolean v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBottomActive:Z

    if-eqz v0, :cond_7c

    .line 628
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 629
    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v0, v1

    iget-object v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mIconFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v10, v13, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 633
    :cond_7c
    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    .line 634
    sub-float v2, v5, v11

    iget v3, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 635
    add-float v3, v6, v14

    iget v7, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v7, v4

    add-float/2addr v3, v7

    .line 636
    add-float/2addr v5, v11

    iget v7, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v7, v4

    add-float/2addr v5, v7

    .line 637
    sub-float v7, v13, v14

    iget v15, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v15, v4

    sub-float/2addr v7, v15

    .line 639
    const/4 v4, 0x3

    new-array v15, v4, [F

    fill-array-data v15, :array_1ac

    .line 640
    const/16 v16, 0x0

    move/from16 v1, v16

    :goto_a4
    const/high16 v16, 0x437f0000    # 255.0f

    if-ge v1, v4, :cond_10f

    .line 641
    int-to-float v4, v1

    const/high16 v17, 0x40000000    # 2.0f

    div-float v4, v4, v17

    .line 642
    sub-float v18, v3, v2

    mul-float v18, v18, v4

    move/from16 v19, v3

    add-float v3, v2, v18

    .line 643
    sub-float v18, v12, v11

    move/from16 v20, v2

    iget v2, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    const/high16 v21, 0x40800000    # 4.0f

    mul-float v2, v2, v21

    sub-float v18, v18, v2

    cmpg-float v2, v3, v18

    move/from16 v18, v13

    const/16 v13, 0xff

    if-gez v2, :cond_df

    .line 644
    iget-object v2, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDotPaint:Landroid/graphics/Paint;

    aget v22, v15, v1

    move/from16 v23, v14

    mul-float v14, v22, v16

    float-to-int v14, v14

    invoke-static {v14, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 645
    iget-object v2, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDotPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v10, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_e1

    .line 643
    :cond_df
    move/from16 v23, v14

    .line 647
    :goto_e1
    sub-float v2, v7, v5

    mul-float/2addr v2, v4

    add-float/2addr v2, v5

    .line 648
    add-float v3, v12, v11

    iget v4, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float v4, v4, v21

    add-float/2addr v3, v4

    cmpl-float v3, v2, v3

    if-lez v3, :cond_103

    .line 649
    iget-object v3, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDotPaint:Landroid/graphics/Paint;

    aget v4, v15, v1

    mul-float v4, v4, v16

    float-to-int v4, v4

    invoke-static {v4, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 650
    iget-object v3, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDotPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v10, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 640
    :cond_103
    add-int/lit8 v1, v1, 0x1

    move/from16 v13, v18

    move/from16 v3, v19

    move/from16 v2, v20

    move/from16 v14, v23

    const/4 v4, 0x3

    goto :goto_a4

    .line 655
    :cond_10f
    move/from16 v18, v13

    move/from16 v23, v14

    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v0, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v0, v0, v16

    float-to-int v7, v0

    .line 656
    iget v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    mul-float/2addr v0, v1

    sub-float v0, v2, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v0, v0, v16

    float-to-int v13, v0

    .line 657
    iget v2, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mTopIcon:I

    iget-boolean v14, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mTopActive:Z

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v4, v6

    move/from16 v5, v23

    move v6, v7

    move v7, v14

    invoke-direct/range {v0 .. v7}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->drawIcon(Landroid/graphics/Canvas;IFFFIZ)V

    .line 658
    iget v2, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBottomIcon:I

    iget-boolean v7, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBottomActive:Z

    move/from16 v4, v18

    move v6, v13

    invoke-direct/range {v0 .. v7}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->drawIcon(Landroid/graphics/Canvas;IFFFIZ)V

    .line 661
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v10, v12, v11, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 663
    const v0, 0x40a66666    # 5.2f

    iget v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v1, v0

    .line 664
    const v0, 0x40666666    # 3.6f

    iget v2, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v2, v0

    .line 665
    const v0, 0x404ccccd    # 3.2f

    iget v3, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDensity:F

    mul-float/2addr v3, v0

    .line 667
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 668
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    sub-float v4, v10, v1

    sub-float v5, v12, v3

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 669
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    sub-float v6, v5, v2

    invoke-virtual {v0, v10, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 670
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float/2addr v1, v10

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 671
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget-object v5, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 673
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 674
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float/2addr v12, v3

    invoke-virtual {v0, v4, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 675
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    add-float/2addr v2, v12

    invoke-virtual {v0, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 676
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 677
    iget-object v0, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mPath:Landroid/graphics/Path;

    iget-object v1, v8, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mChevronPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 678
    return-void

    .line 601
    :cond_1ab
    :goto_1ab
    return-void

    :array_1ac
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f051eb8    # 0.52f
        0x3e8f5c29    # 0.28f
    .end array-data
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    .line 588
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 589
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBgPaint:Landroid/graphics/Paint;

    new-instance p3, Landroid/graphics/LinearGradient;

    int-to-float v4, p2

    const p2, 0x66ffffff

    const p4, 0x42ffffff    # 127.99999f

    filled-new-array {p2, p4, p2}, [I

    move-result-object v5

    const/4 p2, 0x3

    new-array v6, p2, [F

    fill-array-data v6, :array_26

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p3

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 594
    return-void

    nop

    :array_26
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    .line 782
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 783
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->getWidth()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->maxTravel(II)F

    move-result v1

    .line 784
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_2f

    .line 785
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1d

    .line 786
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 788
    :cond_1d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDownY:F

    .line 789
    iput-boolean v3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDragging:Z

    .line 790
    iput-boolean v2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mHapticFired:Z

    .line 791
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 792
    return v3

    .line 793
    :cond_2f
    const/4 v4, 0x2

    const v5, 0x3f3851ec    # 0.72f

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, -0x40800000    # -1.0f

    if-ne v0, v4, :cond_68

    iget-boolean v4, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDragging:Z

    if-eqz v4, :cond_68

    .line 794
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDownY:F

    sub-float/2addr p1, v0

    .line 795
    div-float/2addr p1, v1

    invoke-static {v6, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v7, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 796
    iput p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    .line 797
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v5

    if-ltz p1, :cond_62

    .line 798
    iget-boolean p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mHapticFired:Z

    if-nez p1, :cond_64

    .line 799
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->performHapticFeedback(I)Z

    .line 800
    iput-boolean v3, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mHapticFired:Z

    goto :goto_64

    .line 803
    :cond_62
    iput-boolean v2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mHapticFired:Z

    .line 805
    :cond_64
    :goto_64
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->invalidate()V

    .line 806
    return v3

    .line 807
    :cond_68
    if-eq v0, v3, :cond_73

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6e

    goto :goto_73

    .line 824
    :cond_6e
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 808
    :cond_73
    :goto_73
    iput-boolean v2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mDragging:Z

    .line 809
    if-ne v0, v3, :cond_8e

    iget p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    const v1, -0x40c7ae14    # -0.72f

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_8e

    .line 810
    iput v7, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    .line 811
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->invalidate()V

    .line 812
    invoke-virtual {p0, v2}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->performHapticFeedback(I)Z

    .line 813
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mListener:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;

    invoke-interface {p1, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;->onTopTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V

    goto :goto_a7

    .line 814
    :cond_8e
    if-ne v0, v3, :cond_a4

    iget p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    cmpl-float p1, p1, v5

    if-ltz p1, :cond_a4

    .line 815
    iput v6, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    .line 816
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->invalidate()V

    .line 817
    invoke-virtual {p0, v2}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->performHapticFeedback(I)Z

    .line 818
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mListener:Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;

    invoke-interface {p1, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillActionListener;->onBottomTriggered(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V

    goto :goto_a7

    .line 820
    :cond_a4
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->springBack()V

    .line 822
    :goto_a7
    return v3
.end method

.method setBottomActive(Z)V
    .registers 2

    .line 559
    iput-boolean p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mBottomActive:Z

    .line 560
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->invalidate()V

    .line 561
    return-void
.end method

.method setTopActive(Z)V
    .registers 2

    .line 554
    iput-boolean p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mTopActive:Z

    .line 555
    invoke-virtual {p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->invalidate()V

    .line 556
    return-void
.end method

.method springBack()V
    .registers 4

    .line 564
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    .line 565
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 567
    :cond_9
    iget v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mThumbOffset:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x0

    const/4 v2, 0x1

    aput v0, v1, v2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    .line 568
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 569
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const v2, 0x3f8ccccd    # 1.1f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 570
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView$1;-><init>(Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 577
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$PillSliderView;->mSpringAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 578
    return-void
.end method
