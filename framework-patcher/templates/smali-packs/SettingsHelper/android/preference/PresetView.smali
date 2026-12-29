.class public Landroid/preference/PresetView;
.super Landroid/view/View;
.source "PresetView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/preference/PresetView$OnPresetClickListener;
    }
.end annotation


# instance fields
.field private mColor:I

.field private mListener:Landroid/preference/PresetView$OnPresetClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 14
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 15
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "mColor"  # I

    .prologue
    .line 22
    invoke-direct {p0, p1}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;)V

    .line 23
    iput p2, p0, Landroid/preference/PresetView;->mColor:I

    .line 24
    invoke-virtual {p0, p0}, Landroid/preference/PresetView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 25
    invoke-virtual {p0}, Landroid/preference/PresetView;->init()V

    .line 26
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    .line 18
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    return-void
.end method


# virtual methods
.method public init()V
    .registers 4

    .prologue
    .line 29
    const-string v1, "colorwer"

    const-string v2, "init: "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 31
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    const/high16 v1, 0x42240000  # 41.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 32
    iget v1, p0, Landroid/preference/PresetView;->mColor:I

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 33
    invoke-virtual {p0, v0}, Landroid/preference/PresetView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 34
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4
    .param p1, "v"  # Landroid/view/View;

    .prologue
    .line 44
    iget-object v0, p0, Landroid/preference/PresetView;->mListener:Landroid/preference/PresetView$OnPresetClickListener;

    if-eqz v0, :cond_b

    .line 45
    iget-object v0, p0, Landroid/preference/PresetView;->mListener:Landroid/preference/PresetView$OnPresetClickListener;

    iget v1, p0, Landroid/preference/PresetView;->mColor:I

    invoke-interface {v0, v1}, Landroid/preference/PresetView$OnPresetClickListener;->onPresetClick(I)V

    .line 46
    :cond_b
    return-void
.end method

.method public setOnPresetClickListener(Landroid/preference/PresetView$OnPresetClickListener;)V
    .registers 2
    .param p1, "listener"  # Landroid/preference/PresetView$OnPresetClickListener;

    .prologue
    .line 39
    iput-object p1, p0, Landroid/preference/PresetView;->mListener:Landroid/preference/PresetView$OnPresetClickListener;

    .line 40
    return-void
.end method
