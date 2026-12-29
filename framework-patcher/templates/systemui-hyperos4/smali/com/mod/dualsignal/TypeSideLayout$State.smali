.class final Lcom/mod/dualsignal/TypeSideLayout$State;
.super Ljava/lang/Object;
.source "TypeSideLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mod/dualsignal/TypeSideLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field bias:F

.field bottom:I

.field final constraints:[Ljava/lang/Integer;

.field final container:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field hasBias:Z

.field stockEnd:I

.field stockTop:I

.field final translationY:F


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;Landroid/view/View;)V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {}, Lcom/mod/dualsignal/TypeSideLayout;->access$000()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/Integer;

    iput-object v0, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->constraints:[Ljava/lang/Integer;

    .line 54
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->bias:F

    .line 56
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->container:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iput p1, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->translationY:F

    const/4 p1, 0x0

    :goto_0
    invoke-static {}, Lcom/mod/dualsignal/TypeSideLayout;->access$000()[Ljava/lang/String;

    move-result-object p3

    array-length p3, p3

    if-ge p1, p3, :cond_0

    iget-object p3, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->constraints:[Ljava/lang/Integer;

    invoke-static {}, Lcom/mod/dualsignal/TypeSideLayout;->access$000()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p1

    invoke-static {p2, v0}, Lcom/mod/dualsignal/TypeSideLayout;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput p1, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->stockTop:I

    invoke-virtual {p2}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result p1

    iput p1, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->stockEnd:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput p1, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->bottom:I

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p3, "verticalBias"

    invoke-static {p1, p3}, Lcom/mod/dualsignal/TypeSideLayout;->access$200(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p1

    iput p1, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->bias:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/mod/dualsignal/TypeSideLayout$State;->hasBias:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    :goto_1
    return-void
.end method
