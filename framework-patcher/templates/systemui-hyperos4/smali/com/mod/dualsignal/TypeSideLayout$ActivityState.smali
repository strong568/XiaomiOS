.class final Lcom/mod/dualsignal/TypeSideLayout$ActivityState;
.super Ljava/lang/Object;
.source "TypeSideLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mod/dualsignal/TypeSideLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActivityState"
.end annotation


# instance fields
.field wanted:I


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    iput p1, p0, Lcom/mod/dualsignal/TypeSideLayout$ActivityState;->wanted:I

    return-void
.end method
