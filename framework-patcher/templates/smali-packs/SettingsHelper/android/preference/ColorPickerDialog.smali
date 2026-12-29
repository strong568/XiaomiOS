.class public Landroid/preference/ColorPickerDialog;
.super Landroid/app/AlertDialog$Builder;
.source "ColorPickerDialog.java"

# interfaces
.implements Landroid/preference/ColorPickerView$OnColorChangedListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/preference/ColorPickerDialog$OnColorChangedListener;
    }
.end annotation


# instance fields
.field private firstInitial:Z

.field private mBuilder:Landroid/app/AlertDialog;

.field private mColorPicker:Landroid/preference/ColorPickerView;

.field private mHexDefaultTextColor:Landroid/content/res/ColorStateList;

.field private mHexVal:Landroid/widget/EditText;

.field private mHexValueEnabled:Z

.field private mLayout:Landroid/preference/ColorPickerDialogLayout;

.field private mListener:Landroid/preference/ColorPickerDialog$OnColorChangedListener;

.field private mNewColor:Landroid/preference/ColorPickerPanelView;

.field private mOldColor:Landroid/preference/ColorPickerPanelView;

.field private mOrientation:I

.field private mPresetColorEnable:Z

.field private mPresetColorLayout:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "initialColor"  # I

    .prologue
    const/4 v0, 0x1

    .line 82
    invoke-direct {p0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 55
    iput-boolean v0, p0, Landroid/preference/ColorPickerDialog;->mHexValueEnabled:Z

    .line 56
    iput-boolean v0, p0, Landroid/preference/ColorPickerDialog;->mPresetColorEnable:Z

    .line 63
    iput-boolean v0, p0, Landroid/preference/ColorPickerDialog;->firstInitial:Z

    .line 84
    invoke-direct {p0, p2}, Landroid/preference/ColorPickerDialog;->init(I)V

    .line 85
    return-void
.end method

.method static synthetic access$000(Landroid/preference/ColorPickerDialog;)Landroid/widget/EditText;
    .registers 2
    .param p0, "x0"  # Landroid/preference/ColorPickerDialog;

    .prologue
    .line 44
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$100(Landroid/preference/ColorPickerDialog;)Landroid/preference/ColorPickerView;
    .registers 2
    .param p0, "x0"  # Landroid/preference/ColorPickerDialog;

    .prologue
    .line 44
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    return-object v0
.end method

.method static synthetic access$200(Landroid/preference/ColorPickerDialog;)Landroid/content/res/ColorStateList;
    .registers 2
    .param p0, "x0"  # Landroid/preference/ColorPickerDialog;

    .prologue
    .line 44
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexDefaultTextColor:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public static convertToARGB(I)Ljava/lang/String;
    .registers 8
    .param p0, "color"  # I

    .prologue
    const/4 v6, 0x1

    .line 248
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 249
    .local v0, "alpha":Ljava/lang/String;
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 250
    .local v3, "red":Ljava/lang/String;
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 251
    .local v2, "green":Ljava/lang/String;
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 253
    .local v1, "blue":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v6, :cond_3a

    .line 254
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v6, :cond_53

    .line 258
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 261
    :cond_53
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v6, :cond_6c

    .line 262
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 265
    :cond_6c
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v6, :cond_85

    .line 266
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 269
    :cond_85
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method public static convertToColorInt(Ljava/lang/String;)I
    .registers 3
    .param p0, "argb"  # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .prologue
    .line 310
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 314
    :cond_1b
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static convertToRGB(I)Ljava/lang/String;
    .registers 7
    .param p0, "color"  # I

    .prologue
    const/4 v5, 0x1

    .line 282
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 283
    .local v2, "red":Ljava/lang/String;
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 284
    .local v1, "green":Ljava/lang/String;
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 286
    .local v0, "blue":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v5, :cond_32

    .line 287
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 290
    :cond_32
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v5, :cond_4b

    .line 291
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 294
    :cond_4b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v5, :cond_64

    .line 295
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 298
    :cond_64
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private init(I)V
    .registers 8
    .param p1, "color"  # I

    .prologue
    .line 89
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerDialog;->setUp(I)V

    .line 90
    iget-boolean v4, p0, Landroid/preference/ColorPickerDialog;->firstInitial:Z

    if-eqz v4, :cond_4a

    .line 102
    iget-object v4, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    invoke-virtual {p0, v4}, Landroid/preference/ColorPickerDialog;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 103
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->create()Landroid/app/AlertDialog;

    move-result-object v4

    iput-object v4, p0, Landroid/preference/ColorPickerDialog;->mBuilder:Landroid/app/AlertDialog;

    .line 104
    iget-object v4, p0, Landroid/preference/ColorPickerDialog;->mBuilder:Landroid/app/AlertDialog;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 105
    iget-object v4, p0, Landroid/preference/ColorPickerDialog;->mBuilder:Landroid/app/AlertDialog;

    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    .line 106
    .local v3, "window":Landroid/view/Window;
    const/16 v4, 0x50

    invoke-virtual {v3, v4}, Landroid/view/Window;->setGravity(I)V

    .line 107
    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 108
    .local v1, "lp":Landroid/view/WindowManager$LayoutParams;
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string/jumbo v5, "window"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 109
    .local v0, "display":Landroid/view/Display;
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 110
    .local v2, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 111
    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 112
    invoke-virtual {v3, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 113
    const/4 v4, 0x0

    iput-boolean v4, p0, Landroid/preference/ColorPickerDialog;->firstInitial:Z

    .line 116
    .end local v0  # "display":Landroid/view/Display;
    .end local v1  # "lp":Landroid/view/WindowManager$LayoutParams;
    .end local v2  # "metrics":Landroid/util/DisplayMetrics;
    .end local v3  # "window":Landroid/view/Window;
    :cond_4a
    return-void
.end method

.method private setUp(I)V
    .registers 7
    .param p1, "color"  # I

    .prologue
    const/4 v2, 0x0

    .line 127
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "layout_inflater"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 129
    .local v0, "inflater":Landroid/view/LayoutInflater;
    new-instance v1, Landroid/preference/ColorPickerDialogLayout;

    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/preference/ColorPickerDialogLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    .line 130
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    invoke-virtual {v1}, Landroid/preference/ColorPickerDialogLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 132
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    iput v1, p0, Landroid/preference/ColorPickerDialog;->mOrientation:I

    .line 136
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    iget-object v1, v1, Landroid/preference/ColorPickerDialogLayout;->colorPickerView:Landroid/preference/ColorPickerView;

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    .line 137
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    iget-object v1, v1, Landroid/preference/ColorPickerDialogLayout;->mOldColor:Landroid/preference/ColorPickerPanelView;

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mOldColor:Landroid/preference/ColorPickerPanelView;

    .line 138
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    iget-object v1, v1, Landroid/preference/ColorPickerDialogLayout;->mNewColor:Landroid/preference/ColorPickerPanelView;

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    .line 139
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    iget-object v1, v1, Landroid/preference/ColorPickerDialogLayout;->presetLayout:Landroid/widget/LinearLayout;

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mPresetColorLayout:Landroid/view/View;

    .line 140
    iget-object v3, p0, Landroid/preference/ColorPickerDialog;->mPresetColorLayout:Landroid/view/View;

    iget-boolean v1, p0, Landroid/preference/ColorPickerDialog;->mPresetColorEnable:Z

    if-eqz v1, :cond_ac

    move v1, v2

    :goto_50
    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 142
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    iget-object v1, v1, Landroid/preference/ColorPickerDialogLayout;->mHexVal:Landroid/widget/EditText;

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    .line 143
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    const/high16 v3, 0x80000

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 144
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    iput-object v1, p0, Landroid/preference/ColorPickerDialog;->mHexDefaultTextColor:Landroid/content/res/ColorStateList;

    .line 146
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    new-instance v3, Landroid/preference/ColorPickerDialog$1;

    invoke-direct {v3, p0}, Landroid/preference/ColorPickerDialog$1;-><init>(Landroid/preference/ColorPickerDialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 171
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mOldColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v1}, Landroid/preference/ColorPickerPanelView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    .line 172
    invoke-virtual {v3}, Landroid/preference/ColorPickerView;->getDrawingOffset()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v4, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    .line 174
    invoke-virtual {v4}, Landroid/preference/ColorPickerView;->getDrawingOffset()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 171
    invoke-virtual {v1, v3, v2, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 178
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mOldColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v1, p0}, Landroid/preference/ColorPickerPanelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v1, p0}, Landroid/preference/ColorPickerPanelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    invoke-virtual {v1, p0}, Landroid/preference/ColorPickerView;->setOnColorChangedListener(Landroid/preference/ColorPickerView$OnColorChangedListener;)V

    .line 181
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mOldColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v1, p1}, Landroid/preference/ColorPickerPanelView;->setColor(I)V

    .line 182
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Landroid/preference/ColorPickerView;->setColor(IZ)V

    .line 184
    return-void

    .line 140
    :cond_ac
    const/16 v1, 0x8

    goto :goto_50
.end method

.method private updateHexLengthFilter()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v4, 0x0

    .line 232
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getAlphaSliderVisible()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 233
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 236
    :goto_18
    return-void

    .line 235
    :cond_19
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/4 v3, 0x7

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    goto :goto_18
.end method

.method private updateHexValue(I)V
    .registers 5
    .param p1, "color"  # I

    .prologue
    .line 239
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getAlphaSliderVisible()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 240
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    invoke-static {p1}, Landroid/preference/ColorPickerDialog;->convertToARGB(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 244
    :goto_17
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mHexDefaultTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 245
    return-void

    .line 242
    :cond_1f
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    invoke-static {p1}, Landroid/preference/ColorPickerDialog;->convertToRGB(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_17
.end method


# virtual methods
.method public getAlphaSliderVisible()Z
    .registers 2

    .prologue
    .line 334
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    invoke-virtual {v0}, Landroid/preference/ColorPickerView;->getAlphaSliderVisible()Z

    move-result v0

    return v0
.end method

.method public getColor()I
    .registers 2

    .prologue
    .line 349
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    invoke-virtual {v0}, Landroid/preference/ColorPickerView;->getColor()I

    move-result v0

    return v0
.end method

.method public getHexValueEnabled()Z
    .registers 2

    .prologue
    .line 228
    iget-boolean v0, p0, Landroid/preference/ColorPickerDialog;->mHexValueEnabled:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4
    .param p1, "v"  # Landroid/view/View;

    .prologue
    .line 354
    const-string v0, "colorwer"

    const-string v1, "onClick: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    if-ne p1, v0, :cond_1a

    .line 356
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mListener:Landroid/preference/ColorPickerDialog$OnColorChangedListener;

    if-eqz v0, :cond_1a

    .line 357
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mListener:Landroid/preference/ColorPickerDialog$OnColorChangedListener;

    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v1}, Landroid/preference/ColorPickerPanelView;->getColor()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/preference/ColorPickerDialog$OnColorChangedListener;->onColorChanged(I)V

    .line 360
    :cond_1a
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mBuilder:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->cancel()V

    .line 361
    return-void
.end method

.method public onColorChanged(I)V
    .registers 3
    .param p1, "color"  # I

    .prologue
    .line 201
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v0, p1}, Landroid/preference/ColorPickerPanelView;->setColor(I)V

    .line 203
    iget-boolean v0, p0, Landroid/preference/ColorPickerDialog;->mHexValueEnabled:Z

    if-eqz v0, :cond_c

    .line 204
    invoke-direct {p0, p1}, Landroid/preference/ColorPickerDialog;->updateHexValue(I)V

    .line 212
    :cond_c
    return-void
.end method

.method public onGlobalLayout()V
    .registers 5

    .prologue
    .line 67
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    iget v3, p0, Landroid/preference/ColorPickerDialog;->mOrientation:I

    if-eq v2, v3, :cond_34

    .line 68
    iget-object v2, p0, Landroid/preference/ColorPickerDialog;->mOldColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v2}, Landroid/preference/ColorPickerPanelView;->getColor()I

    move-result v1

    .line 69
    .local v1, "oldcolor":I
    iget-object v2, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v2}, Landroid/preference/ColorPickerPanelView;->getColor()I

    move-result v0

    .line 70
    .local v0, "newcolor":I
    iget-object v2, p0, Landroid/preference/ColorPickerDialog;->mLayout:Landroid/preference/ColorPickerDialogLayout;

    invoke-virtual {v2}, Landroid/preference/ColorPickerDialogLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 71
    invoke-direct {p0, v1}, Landroid/preference/ColorPickerDialog;->setUp(I)V

    .line 72
    iget-object v2, p0, Landroid/preference/ColorPickerDialog;->mNewColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v2, v0}, Landroid/preference/ColorPickerPanelView;->setColor(I)V

    .line 73
    iget-object v2, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    invoke-virtual {v2, v0}, Landroid/preference/ColorPickerView;->setColor(I)V

    .line 75
    .end local v0  # "newcolor":I
    .end local v1  # "oldcolor":I
    :cond_34
    return-void
.end method

.method public setAlphaSliderVisible(Z)Landroid/preference/ColorPickerDialog;
    .registers 3
    .param p1, "visible"  # Z

    .prologue
    .line 325
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    invoke-virtual {v0, p1}, Landroid/preference/ColorPickerView;->setAlphaSliderVisible(Z)V

    .line 326
    iget-boolean v0, p0, Landroid/preference/ColorPickerDialog;->mHexValueEnabled:Z

    if-eqz v0, :cond_13

    .line 327
    invoke-direct {p0}, Landroid/preference/ColorPickerDialog;->updateHexLengthFilter()V

    .line 328
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getColor()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/preference/ColorPickerDialog;->updateHexValue(I)V

    .line 330
    :cond_13
    return-object p0
.end method

.method public setHexValueEnabled(Z)Landroid/preference/ColorPickerDialog;
    .registers 4
    .param p1, "enable"  # Z

    .prologue
    .line 215
    iput-boolean p1, p0, Landroid/preference/ColorPickerDialog;->mHexValueEnabled:Z

    .line 216
    if-eqz p1, :cond_15

    .line 217
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 218
    invoke-direct {p0}, Landroid/preference/ColorPickerDialog;->updateHexLengthFilter()V

    .line 219
    invoke-virtual {p0}, Landroid/preference/ColorPickerDialog;->getColor()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/preference/ColorPickerDialog;->updateHexValue(I)V

    .line 222
    :goto_14
    return-object p0

    .line 221
    :cond_15
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mHexVal:Landroid/widget/EditText;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    goto :goto_14
.end method

.method public setInitialColor(I)Landroid/preference/ColorPickerDialog;
    .registers 4
    .param p1, "color"  # I

    .prologue
    .line 193
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mOldColor:Landroid/preference/ColorPickerPanelView;

    invoke-virtual {v0, p1}, Landroid/preference/ColorPickerPanelView;->setColor(I)V

    .line 194
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mColorPicker:Landroid/preference/ColorPickerView;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/preference/ColorPickerView;->setColor(IZ)V

    .line 195
    return-object p0
.end method

.method public setOnColorChangedListener(Landroid/preference/ColorPickerDialog$OnColorChangedListener;)Landroid/preference/ColorPickerDialog;
    .registers 2
    .param p1, "listener"  # Landroid/preference/ColorPickerDialog$OnColorChangedListener;

    .prologue
    .line 344
    iput-object p1, p0, Landroid/preference/ColorPickerDialog;->mListener:Landroid/preference/ColorPickerDialog$OnColorChangedListener;

    .line 345
    return-object p0
.end method

.method public setPresetColorEnable(Z)Landroid/preference/ColorPickerDialog;
    .registers 4
    .param p1, "visible"  # Z

    .prologue
    .line 318
    iput-boolean p1, p0, Landroid/preference/ColorPickerDialog;->mPresetColorEnable:Z

    .line 319
    iget-object v1, p0, Landroid/preference/ColorPickerDialog;->mPresetColorLayout:Landroid/view/View;

    iget-boolean v0, p0, Landroid/preference/ColorPickerDialog;->mPresetColorEnable:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    :goto_9
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 320
    return-object p0

    .line 319
    :cond_d
    const/16 v0, 0x8

    goto :goto_9
.end method

.method public show()Landroid/app/AlertDialog;
    .registers 2

    .prologue
    .line 120
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mBuilder:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 121
    iget-object v0, p0, Landroid/preference/ColorPickerDialog;->mBuilder:Landroid/app/AlertDialog;

    return-object v0
.end method
