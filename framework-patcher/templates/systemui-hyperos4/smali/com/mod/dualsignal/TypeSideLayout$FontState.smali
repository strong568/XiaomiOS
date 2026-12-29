.class final Lcom/mod/dualsignal/TypeSideLayout$FontState;
.super Ljava/lang/Object;
.source "TypeSideLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mod/dualsignal/TypeSideLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FontState"
.end annotation


# instance fields
.field applied:Landroid/graphics/Typeface;

.field final fakeBold:Z

.field final original:Landroid/graphics/Typeface;

.field final variation:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/graphics/Paint;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->original:Landroid/graphics/Typeface;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontVariationSettings()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->variation:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/graphics/Paint;->isFakeBoldText()Z

    move-result p1

    iput-boolean p1, p0, Lcom/mod/dualsignal/TypeSideLayout$FontState;->fakeBold:Z

    return-void
.end method
