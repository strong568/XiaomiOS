.class public Landroid/preference/ColorPickerDialogLayout;
.super Landroid/widget/LinearLayout;
.source "ColorPickerDialogLayout.java"


# instance fields
.field public colorPickerView:Landroid/preference/ColorPickerView;

.field public isNight:Z

.field public mHexVal:Landroid/widget/EditText;

.field public mNewColor:Landroid/preference/ColorPickerPanelView;

.field public mOldColor:Landroid/preference/ColorPickerPanelView;

.field public presetLayout:Landroid/widget/LinearLayout;

.field public textHexWrapper:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 27
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 28
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerDialogLayout;->init(Landroid/content/Context;)V

    .line 29
    return-void
.end method

.method private getHexWrapperBack()Landroid/graphics/drawable/Drawable;
    .registers 5

    .prologue
    .line 120
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 121
    .local v1, "drawable":Landroid/graphics/drawable/GradientDrawable;
    const/high16 v2, 0x41700000  # 15.0f

    invoke-virtual {p0, v2}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 122
    iget-boolean v2, p0, Landroid/preference/ColorPickerDialogLayout;->isNight:Z

    if-eqz v2, :cond_1f

    const-string v0, "#60ffffff"

    .line 123
    .local v0, "color":Ljava/lang/String;
    :goto_15
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 124
    return-object v1

    .line 122
    .end local v0  # "color":Ljava/lang/String;
    :cond_1f
    const-string v0, "#60000000"

    goto :goto_15
.end method

.method private getPresetParams()Landroid/widget/LinearLayout$LayoutParams;
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/high16 v2, 0x42200000  # 40.0f

    const/high16 v3, 0x40400000  # 3.0f

    .line 113
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v2}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v1

    invoke-virtual {p0, v2}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    .local v0, "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v3}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v1

    invoke-virtual {p0, v3}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 115
    const/16 v1, 0x10

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 116
    const/high16 v1, 0x3f800000  # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 117
    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .registers 15
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const/high16 v12, 0x40c00000  # 6.0f

    const/4 v5, 0x1

    const/high16 v11, 0x40a00000  # 5.0f

    const/4 v10, -0x1

    const/4 v9, -0x2

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, 0x30

    const/16 v6, 0x20

    if-ne v4, v6, :cond_1be

    move v4, v5

    :goto_18
    iput-boolean v4, p0, Landroid/preference/ColorPickerDialogLayout;->isNight:Z

    .line 33
    invoke-virtual {p0, v5}, Landroid/preference/ColorPickerDialogLayout;->setOrientation(I)V

    .line 34
    invoke-virtual {p0, v11}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    invoke-virtual {p0, v11}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v6

    invoke-virtual {p0, v11}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {p0, v4, v6, v7, v8}, Landroid/preference/ColorPickerDialogLayout;->setPadding(IIII)V

    .line 35
    new-instance v4, Landroid/preference/ColorPickerView;

    invoke-direct {v4, p1}, Landroid/preference/ColorPickerView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    .line 36
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    const-string v6, "portrait"

    invoke-virtual {v4, v6}, Landroid/preference/ColorPickerView;->setTag(Ljava/lang/Object;)V

    .line 37
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v4, v5, v6}, Landroid/preference/ColorPickerView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 38
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v6}, Landroid/preference/ColorPickerDialogLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->textHexWrapper:Landroid/widget/LinearLayout;

    .line 42
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->textHexWrapper:Landroid/widget/LinearLayout;

    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 43
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->textHexWrapper:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Landroid/preference/ColorPickerDialogLayout;->getHexWrapperBack()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 45
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 46
    .local v1, "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v12}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    invoke-virtual {p0, v11}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v6

    invoke-virtual {p0, v12}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v7

    invoke-virtual {p0, v11}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 47
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->textHexWrapper:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v4, v1}, Landroid/preference/ColorPickerDialogLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    .line 50
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    const-string v6, "HEX"

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 51
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    const/4 v6, 0x5

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setMinEms(I)V

    .line 52
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    const/4 v6, 0x6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 53
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->setSingleLine()V

    .line 54
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    const/4 v6, 0x7

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setMaxEms(I)V

    .line 55
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    const/16 v6, 0x1000

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 56
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setVisibility(I)V

    .line 57
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->textHexWrapper:Landroid/widget/LinearLayout;

    iget-object v6, p0, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    .local v0, "linearLayout":Landroid/widget/LinearLayout;
    const/16 v4, 0x10

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 61
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .end local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 62
    .restart local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v12}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 63
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 64
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->textHexWrapper:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v2, Landroid/preference/PresetView;

    const/high16 v4, -0x10000

    invoke-direct {v2, p1, v4}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;I)V

    .line 67
    .local v2, "presetView":Landroid/preference/PresetView;
    invoke-direct {p0}, Landroid/preference/ColorPickerDialogLayout;->getPresetParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    invoke-virtual {v2, v4}, Landroid/preference/PresetView;->setOnPresetClickListener(Landroid/preference/PresetView$OnPresetClickListener;)V

    .line 69
    new-instance v2, Landroid/preference/PresetView;

    .end local v2  # "presetView":Landroid/preference/PresetView;
    const v4, -0xff0100

    invoke-direct {v2, p1, v4}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;I)V

    .line 70
    .restart local v2  # "presetView":Landroid/preference/PresetView;
    invoke-direct {p0}, Landroid/preference/ColorPickerDialogLayout;->getPresetParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    invoke-virtual {v2, v4}, Landroid/preference/PresetView;->setOnPresetClickListener(Landroid/preference/PresetView$OnPresetClickListener;)V

    .line 72
    new-instance v2, Landroid/preference/PresetView;

    .end local v2  # "presetView":Landroid/preference/PresetView;
    const v4, -0xffff01

    invoke-direct {v2, p1, v4}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;I)V

    .line 73
    .restart local v2  # "presetView":Landroid/preference/PresetView;
    invoke-direct {p0}, Landroid/preference/ColorPickerDialogLayout;->getPresetParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    invoke-virtual {v2, v4}, Landroid/preference/PresetView;->setOnPresetClickListener(Landroid/preference/PresetView$OnPresetClickListener;)V

    .line 75
    new-instance v2, Landroid/preference/PresetView;

    .end local v2  # "presetView":Landroid/preference/PresetView;
    invoke-direct {v2, p1, v10}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;I)V

    .line 76
    .restart local v2  # "presetView":Landroid/preference/PresetView;
    invoke-direct {p0}, Landroid/preference/ColorPickerDialogLayout;->getPresetParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    invoke-virtual {v2, v4}, Landroid/preference/PresetView;->setOnPresetClickListener(Landroid/preference/PresetView$OnPresetClickListener;)V

    .line 78
    new-instance v2, Landroid/preference/PresetView;

    .end local v2  # "presetView":Landroid/preference/PresetView;
    const/high16 v4, -0x1000000

    invoke-direct {v2, p1, v4}, Landroid/preference/PresetView;-><init>(Landroid/content/Context;I)V

    .line 79
    .restart local v2  # "presetView":Landroid/preference/PresetView;
    invoke-direct {p0}, Landroid/preference/ColorPickerDialogLayout;->getPresetParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    invoke-virtual {v2, v4}, Landroid/preference/PresetView;->setOnPresetClickListener(Landroid/preference/PresetView$OnPresetClickListener;)V

    .line 81
    iput-object v0, p0, Landroid/preference/ColorPickerDialogLayout;->presetLayout:Landroid/widget/LinearLayout;

    .line 83
    new-instance v0, Landroid/widget/LinearLayout;

    .end local v0  # "linearLayout":Landroid/widget/LinearLayout;
    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    .restart local v0  # "linearLayout":Landroid/widget/LinearLayout;
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .end local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x42200000  # 40.0f

    invoke-virtual {p0, v4}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    invoke-direct {v1, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 86
    .restart local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x41200000  # 10.0f

    invoke-virtual {p0, v4}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 87
    invoke-virtual {p0, v0, v1}, Landroid/preference/ColorPickerDialogLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v4, Landroid/preference/ColorPickerPanelView;

    invoke-direct {v4, p1}, Landroid/preference/ColorPickerPanelView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mOldColor:Landroid/preference/ColorPickerPanelView;

    .line 90
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .end local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    .restart local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f000000  # 0.5f

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 92
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mOldColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    .local v3, "textView":Landroid/widget/TextView;
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 96
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .end local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 97
    .restart local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x41200000  # 10.0f

    invoke-virtual {p0, v4}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 98
    const/high16 v4, 0x41200000  # 10.0f

    invoke-virtual {p0, v4}, Landroid/preference/ColorPickerDialogLayout;->pX(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 99
    const-string/jumbo v4, "→"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    const/4 v4, 0x2

    const/high16 v5, 0x41a00000  # 20.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 101
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v4, Landroid/preference/ColorPickerPanelView;

    invoke-direct {v4, p1}, Landroid/preference/ColorPickerPanelView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mNewColor:Landroid/preference/ColorPickerPanelView;

    .line 104
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .end local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 105
    .restart local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f000000  # 0.5f

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 106
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mNewColor:Landroid/preference/ColorPickerPanelView;

    const-string v5, "new"

    invoke-virtual {v4, v5}, Landroid/preference/ColorPickerPanelView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v4, p0, Landroid/preference/ColorPickerDialogLayout;->mNewColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    return-void

    .line 32
    .end local v0  # "linearLayout":Landroid/widget/LinearLayout;
    .end local v1  # "params":Landroid/widget/LinearLayout$LayoutParams;
    .end local v2  # "presetView":Landroid/preference/PresetView;
    .end local v3  # "textView":Landroid/widget/TextView;
    :cond_1be
    const/4 v4, 0x0

    goto/16 :goto_18
.end method


# virtual methods
.method public pX(F)I
    .registers 3
    .param p1, "dip"  # F

    .prologue
    .line 128
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialogLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    return v0
.end method
