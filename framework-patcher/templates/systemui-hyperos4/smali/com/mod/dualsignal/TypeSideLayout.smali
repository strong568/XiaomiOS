.class public final Lcom/mod/dualsignal/TypeSideLayout;
.super Ljava/lang/Object;
.source "TypeSideLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mod/dualsignal/TypeSideLayout$FontState;,
        Lcom/mod/dualsignal/TypeSideLayout$State;,
        Lcom/mod/dualsignal/TypeSideLayout$ActivityState;
    }
.end annotation


# static fields
.field private static final ACTIVITY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/mod/dualsignal/TypeSideLayout$ActivityState;",
            ">;"
        }
    .end annotation
.end field

.field private static final FIELDS:[Ljava/lang/String;

.field private static final FONTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/graphics/Paint;",
            "Lcom/mod/dualsignal/TypeSideLayout$FontState;",
            ">;"
        }
    .end annotation
.end field

.field private static LABEL_REFERENCE:Landroid/graphics/Typeface;

.field private static final STATES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/mod/dualsignal/TypeSideLayout$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 19
    const-string v13, "baselineToTop"

    const-string v14, "baselineToBottom"

    const-string v0, "endToStart"

    const-string v1, "endToEnd"

    const-string v2, "startToStart"

    const-string v3, "startToEnd"

    const-string v4, "leftToLeft"

    const-string v5, "leftToRight"

    const-string v6, "rightToLeft"

    const-string v7, "rightToRight"

    const-string v8, "topToTop"

    const-string v9, "topToBottom"

    const-string v10, "bottomToTop"

    const-string v11, "bottomToBottom"

    const-string v12, "baselineToBaseline"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mod/dualsignal/TypeSideLayout;->FIELDS:[Ljava/lang/String;

    .line 20
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    .line 21
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/mod/dualsignal/TypeSideLayout;->ACTIVITY:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/mod/dualsignal/TypeSideLayout;->FONTS:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->FIELDS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->getInt(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 18
    invoke-static {p0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    return-object p0
.end method

.method public static activityVisibility(Landroid/view/View;I)V
    .locals 1

    .line 173
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->ACTIVITY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;

    .line 174
    if-eqz v0, :cond_0

    iput p1, v0, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;->wanted:I

    const/16 p1, 0x8

    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 175
    return-void
.end method

.method public static disable(Landroid/view/View;)V
    .locals 6

    .line 86
    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mod/dualsignal/TypeSideLayout$State;

    if-nez v0, :cond_1

    return-void

    .line 88
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v2, :cond_2

    return-void

    .line 89
    :cond_2
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 90
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    sget-object v4, Lcom/mod/dualsignal/TypeSideLayout;->FIELDS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_4

    iget-object v4, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->constraints:[Ljava/lang/Integer;

    aget-object v4, v4, v3

    if-eqz v4, :cond_3

    sget-object v4, Lcom/mod/dualsignal/TypeSideLayout;->FIELDS:[Ljava/lang/String;

    aget-object v4, v4, v3

    iget-object v5, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->constraints:[Ljava/lang/Integer;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v1, v4, v5}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 91
    :cond_4
    iget-boolean v3, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->hasBias:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v3, :cond_5

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "verticalBias"

    invoke-static {v3, v4}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    iget v4, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->bias:F

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 92
    :cond_5
    :goto_1
    :try_start_2
    iget v3, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->stockTop:I

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v3, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->bottom:I

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v3, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->stockEnd:I

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget v0, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->translationY:F

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    invoke-static {p0, v2}, Lcom/mod/dualsignal/TypeSideLayout;->resizeView(Landroid/view/View;Z)V

    invoke-static {p0, v1}, Lcom/mod/dualsignal/TypeSideLayout;->restoreStockMargins(Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 93
    goto :goto_2

    :catch_1
    move-exception p0

    const-string v0, "DualSignalSide"

    const-string v1, "disable"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 94
    :goto_2
    return-void
.end method

.method public static disableActivity(Landroid/view/View;)V
    .locals 1

    .line 177
    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->ACTIVITY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;

    if-nez v0, :cond_1

    return-void

    .line 178
    :cond_1
    iget v0, v0, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;->wanted:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 179
    return-void
.end method

.method public static enable(Landroid/view/View;I)V
    .locals 11

    .line 63
    const-string v0, "endToStart"

    const-string v1, "endToEnd"

    if-nez p0, :cond_0

    return-void

    .line 65
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v3, :cond_1

    return-void

    .line 66
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_2

    return-void

    .line 67
    :cond_2
    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 68
    if-eqz v3, :cond_7

    if-eq v3, p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_3

    goto/16 :goto_2

    .line 69
    :cond_3
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 70
    instance-of v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v6, :cond_4

    return-void

    .line 71
    :cond_4
    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 72
    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 73
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6, v1}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6, v0}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 74
    sget-object v6, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    invoke-interface {v6, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    sget-object v6, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    new-instance v7, Lcom/mod/dualsignal/TypeSideLayout$State;

    invoke-direct {v7, p0, v2, v3}, Lcom/mod/dualsignal/TypeSideLayout$State;-><init>(Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;Landroid/view/View;)V

    invoke-interface {v6, p0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :cond_5
    sget-object v6, Lcom/mod/dualsignal/TypeSideLayout;->FIELDS:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v7, :cond_6

    aget-object v10, v6, v9

    invoke-static {v2, v10, v5}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 76
    :cond_6
    invoke-static {v2, v1, v8}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    const-string v6, "topToTop"

    invoke-static {v2, v6, p1}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    const-string v6, "bottomToBottom"

    invoke-static {v2, v6, p1}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 77
    invoke-static {v4, v1, v5}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {v4, v0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->setInt(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 78
    invoke-static {p0}, Lcom/mod/dualsignal/TypeSideLayout;->gap(Landroid/view/View;)I

    move-result p1

    invoke-virtual {v4, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 79
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "verticalBias"

    invoke-static {p1, v0}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v2, v0}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 80
    :goto_1
    :try_start_2
    iput v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->resizeView(Landroid/view/View;Z)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 81
    goto :goto_3

    .line 68
    :cond_7
    :goto_2
    return-void

    .line 81
    :catch_1
    move-exception p0

    const-string p1, "DualSignalSide"

    const-string v0, "enable"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 82
    :goto_3
    return-void
.end method

.method public static enableActivity(Landroid/view/View;I)V
    .locals 1

    .line 168
    if-nez p0, :cond_0

    return-void

    .line 169
    :cond_0
    sget-object p1, Lcom/mod/dualsignal/TypeSideLayout;->ACTIVITY:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/mod/dualsignal/TypeSideLayout;->ACTIVITY:Ljava/util/Map;

    new-instance v0, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;

    invoke-direct {v0, p0}, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;-><init>(Landroid/view/View;)V

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    :cond_1
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 171
    return-void
.end method

.method public static endMargin(ILandroid/view/View;)I
    .locals 1

    .line 84
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mod/dualsignal/TypeSideLayout$State;

    if-nez p1, :cond_0

    return p0

    :cond_0
    iput p0, p1, Lcom/mod/dualsignal/TypeSideLayout$State;->stockEnd:I

    const/4 p0, 0x0

    return p0
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 58
    nop

    :goto_0
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fitSize(Landroid/graphics/Paint;Landroid/graphics/Paint;Ljava/lang/String;ZI)F
    .locals 10

    .line 122
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0, p1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    int-to-float p1, p4

    const/high16 p4, 0x40800000    # 4.0f

    mul-float/2addr p4, p1

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 123
    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v3, 0x0

    move v4, v2

    move v5, v3

    move v2, v1

    :goto_0
    const/16 v6, 0x14

    if-ge v5, v6, :cond_3

    add-float v6, v1, p4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    invoke-static {v0, p0, p2, p3, v6}, Lcom/mod/dualsignal/TypeSideLayout;->inkBounds(Landroid/graphics/Paint;Landroid/graphics/Paint;Ljava/lang/String;ZF)[F

    move-result-object v7

    const/4 v8, 0x1

    aget v8, v7, v8

    aget v7, v7, v3

    sub-float/2addr v8, v7

    sub-float v7, v8, p1

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    .line 124
    cmpg-float v9, v7, v4

    if-gez v9, :cond_0

    move v2, v6

    move v4, v7

    :cond_0
    const v9, 0x3c23d70a    # 0.01f

    cmpg-float v7, v7, v9

    if-gez v7, :cond_1

    goto :goto_2

    :cond_1
    cmpg-float v7, v8, p1

    if-gez v7, :cond_2

    move v1, v6

    goto :goto_1

    :cond_2
    move p4, v6

    .line 123
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 126
    :cond_3
    :goto_2
    return v2
.end method

.method private static gap(Landroid/view/View;)I
    .locals 1

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static getInt(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 59
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static iconSize(Landroid/view/View;)I
    .locals 5

    .line 104
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mod/dualsignal/TypeSideLayout$State;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/mod/dualsignal/TypeSideLayout$State;->container:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 105
    :goto_0
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    check-cast v0, Landroid/view/ViewGroup;

    .line 106
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 107
    instance-of v4, v3, Landroid/widget/ImageView;

    if-eqz v4, :cond_1

    check-cast v3, Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    instance-of v4, v3, Lcom/mod/dualsignal/RoundedBarsDrawable;

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p0

    return p0

    .line 106
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 110
    :cond_2
    :try_start_0
    const-string v0, "com.mod.dualsignal.DualSignal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "sIconH"

    invoke-static {v0, v2}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v0, :cond_3

    return v0

    :catch_0
    move-exception v0

    .line 111
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "com.android.systemui"

    const-string v3, "status_bar_icon_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 112
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz v0, :cond_4

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    :goto_2
    return p0
.end method

.method private static inkBounds(Landroid/graphics/Paint;Landroid/graphics/Paint;Ljava/lang/String;ZF)[F
    .locals 2

    .line 116
    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    const v0, 0x3f547ae1    # 0.83f

    mul-float/2addr p4, v0

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1, v0, p4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 117
    iget p0, p4, Landroid/graphics/Rect;->top:I

    int-to-float p0, p0

    iget p2, p4, Landroid/graphics/Rect;->bottom:I

    int-to-float p2, p2

    .line 118
    const/4 v0, 0x1

    if-eqz p3, :cond_0

    const-string p3, "+"

    invoke-virtual {p1, p3, v1, v0, p4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget p1, p4, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    const p3, 0x41066666    # 8.4f

    sub-float/2addr p1, p3

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    iget p1, p4, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    const p3, 0x40266666    # 2.6f

    add-float/2addr p1, p3

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 119
    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [F

    aput p0, p1, v1

    aput p2, p1, v0

    return-object p1
.end method

.method private static declared-synchronized labelReference(Landroid/view/View;)Landroid/graphics/Typeface;
    .locals 2

    const-class v0, Lcom/mod/dualsignal/TypeSideLayout;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/mod/dualsignal/TypeSideLayout;->LABEL_REFERENCE:Landroid/graphics/Typeface;

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "dualsignal/NetworkLabel-Reference.ttf"

    invoke-static {p0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/mod/dualsignal/TypeSideLayout;->LABEL_REFERENCE:Landroid/graphics/Typeface;

    .line 26
    :cond_0
    sget-object p0, Lcom/mod/dualsignal/TypeSideLayout;->LABEL_REFERENCE:Landroid/graphics/Typeface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 24
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static prepareType(Ljava/lang/Object;Landroid/view/View;)V
    .locals 1

    .line 101
    if-eqz p1, :cond_0

    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/mod/dualsignal/TypeSideLayout;->resizeDrawable(Ljava/lang/Object;Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method private static resizeDrawable(Ljava/lang/Object;Landroid/view/View;Z)V
    .locals 17

    .line 129
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    const-string v4, "5G++"

    if-nez v1, :cond_0

    return-void

    .line 131
    :cond_0
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v5, "mMobileTypeSize"

    invoke-static {v0, v5}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 132
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v6, 0x7f071956

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    .line 133
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v7, "mMobileTypeTextPaint"

    invoke-static {v0, v7}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/graphics/Paint;

    .line 134
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v8, "mMobileTypePlusPaint"

    invoke-static {v0, v8}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/graphics/Paint;

    .line 135
    invoke-static {v7, v2, v3}, Lcom/mod/dualsignal/TypeSideLayout;->tuneWeight(Landroid/graphics/Paint;Landroid/view/View;Z)Z

    move-result v0

    invoke-static {v8, v2, v3}, Lcom/mod/dualsignal/TypeSideLayout;->tuneWeight(Landroid/graphics/Paint;Landroid/view/View;Z)Z

    move-result v9

    or-int/2addr v9, v0

    .line 136
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v10, "mMobileType"

    invoke-static {v0, v10}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 137
    const v12, 0x3f547ae1    # 0.83f

    if-eqz v11, :cond_8

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_2

    .line 141
    :cond_1
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 142
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v14, "mShowMobileTypeDoublePlus"

    invoke-static {v0, v14}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    or-int/2addr v13, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 143
    :goto_0
    if-eqz v13, :cond_2

    :try_start_2
    const-string v11, "5G"

    .line 144
    :cond_2
    invoke-static/range {p1 .. p1}, Lcom/mod/dualsignal/TypeSideLayout;->iconSize(Landroid/view/View;)I

    move-result v0

    invoke-static {v0}, Lcom/mod/dualsignal/RoundedBarsDrawable;->inkHeightForSize(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v14, 0x1

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 145
    if-eqz v3, :cond_3

    invoke-static {v7, v8, v11, v13, v0}, Lcom/mod/dualsignal/TypeSideLayout;->fitSize(Landroid/graphics/Paint;Landroid/graphics/Paint;Ljava/lang/String;ZI)F

    move-result v0

    goto :goto_1

    :cond_3
    int-to-float v0, v6

    .line 146
    :goto_1
    const/4 v6, 0x0

    if-nez v9, :cond_4

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v9

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v15

    if-ne v9, v15, :cond_4

    invoke-virtual {v7}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    sub-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v15, 0x3c23d70a    # 0.01f

    cmpl-float v9, v9, v15

    if-gtz v9, :cond_4

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    mul-float v16, v0, v12

    sub-float v9, v9, v16

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v9, v9, v15

    if-lez v9, :cond_6

    .line 147
    :cond_4
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v15, "measure"

    new-array v14, v6, [Ljava/lang/Class;

    invoke-virtual {v9, v15, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 148
    if-eqz v13, :cond_5

    invoke-virtual {v10, v1, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 149
    :cond_5
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v5, v1, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v12, v0

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v9, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    :cond_6
    if-eqz v3, :cond_7

    .line 152
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v7}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v8}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-static {v3, v4, v11, v13, v0}, Lcom/mod/dualsignal/TypeSideLayout;->inkBounds(Landroid/graphics/Paint;Landroid/graphics/Paint;Ljava/lang/String;ZF)[F

    move-result-object v0

    .line 153
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 155
    int-to-float v1, v1

    aget v3, v0, v6

    add-float/2addr v1, v3

    const/4 v3, 0x1

    aget v0, v0, v3

    add-float/2addr v1, v0

    neg-float v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {v2, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 157
    :cond_7
    goto :goto_3

    .line 138
    :cond_8
    :goto_2
    if-nez v3, :cond_9

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    int-to-float v0, v6

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v0, v12

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setTextSize(F)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 139
    :cond_9
    return-void

    .line 157
    :catch_1
    move-exception v0

    const-string v1, "DualSignalSide"

    const-string v2, "resizeType"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    :goto_3
    return-void
.end method

.method private static resizeView(Landroid/view/View;Z)V
    .locals 2

    .line 160
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 161
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->resizeDrawable(Ljava/lang/Object;Landroid/view/View;Z)V

    .line 162
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 163
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 164
    return-void
.end method

.method private static restoreStockMargins(Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;)V
    .locals 3

    .line 96
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 97
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07192a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 98
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f071929

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f071927

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 99
    return-void
.end method

.method private static setInt(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1

    .line 60
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mod/dualsignal/TypeSideLayout;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method public static topMargin(ILandroid/view/View;)I
    .locals 1

    .line 83
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->STATES:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mod/dualsignal/TypeSideLayout$State;

    if-nez p1, :cond_0

    return p0

    :cond_0
    iput p0, p1, Lcom/mod/dualsignal/TypeSideLayout$State;->stockTop:I

    const/4 p0, 0x0

    return p0
.end method

.method private static tuneWeight(Landroid/graphics/Paint;Landroid/view/View;Z)Z
    .locals 4

    .line 34
    sget-object v0, Lcom/mod/dualsignal/TypeSideLayout;->FONTS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;

    .line 35
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez p2, :cond_2

    .line 36
    if-nez v0, :cond_0

    return v3

    :cond_0
    sget-object p1, Lcom/mod/dualsignal/TypeSideLayout;->FONTS:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    invoke-virtual {p0, v2}, Landroid/graphics/Paint;->setFontVariationSettings(Ljava/lang/String;)Z

    iget-object p1, v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->original:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 38
    iget-object p1, v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->variation:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->variation:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setFontVariationSettings(Ljava/lang/String;)Z

    .line 39
    :cond_1
    iget-boolean p1, v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->fakeBold:Z

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    return v1

    .line 41
    :cond_2
    invoke-static {p1}, Lcom/mod/dualsignal/TypeSideLayout;->labelReference(Landroid/view/View;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 42
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p2

    if-ne p2, p1, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Paint;->isFakeBoldText()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontVariationSettings()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_3

    return v3

    .line 43
    :cond_3
    if-nez v0, :cond_4

    new-instance v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;

    invoke-direct {v0, p0}, Lcom/mod/dualsignal/TypeSideLayout$FontState;-><init>(Landroid/graphics/Paint;)V

    sget-object p2, Lcom/mod/dualsignal/TypeSideLayout;->FONTS:Ljava/util/Map;

    invoke-interface {p2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    :cond_4
    invoke-virtual {p0, v2}, Landroid/graphics/Paint;->setFontVariationSettings(Ljava/lang/String;)Z

    .line 46
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 47
    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    iput-object p0, v0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->applied:Landroid/graphics/Typeface;

    return v1
.end method
