.class Landroid/preference/MyPictureSelectionPreference$1;
.super Ljava/lang/Object;
.source "MyPictureSelectionPreference.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/preference/MyPictureSelectionPreference;->setPreviewPicture()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/preference/MyPictureSelectionPreference;


# direct methods
.method constructor <init>(Landroid/preference/MyPictureSelectionPreference;)V
    .registers 2
    .param p1, "this$0"  # Landroid/preference/MyPictureSelectionPreference;

    .prologue
    .line 133
    iput-object p1, p0, Landroid/preference/MyPictureSelectionPreference$1;->this$0:Landroid/preference/MyPictureSelectionPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 14
    .param p1, "v"  # Landroid/view/View;

    .prologue
    .line 136
    iget-object v3, p0, Landroid/preference/MyPictureSelectionPreference$1;->this$0:Landroid/preference/MyPictureSelectionPreference;

    invoke-static {v3}, Landroid/preference/MyPictureSelectionPreference;->access$000(Landroid/preference/MyPictureSelectionPreference;)Landroid/content/Context;

    move-result-object v3

    const-string/jumbo v4, "window"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/WindowManager;

    .line 137
    .local v9, "mManager":Landroid/view/WindowManager;
    invoke-interface {v9}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    .line 138
    .local v6, "display":Landroid/view/Display;
    new-instance v11, Landroid/util/DisplayMetrics;

    invoke-direct {v11}, Landroid/util/DisplayMetrics;-><init>()V

    .line 139
    .local v11, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v6, v11}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 140
    iget v8, v11, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 141
    .local v8, "mHeight":I
    iget v10, v11, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 142
    .local v10, "mWidth":I
    if-le v8, v10, :cond_76

    move v1, v10

    .line 143
    .local v1, "width":I
    :goto_22
    mul-int/lit8 v3, v1, 0x2

    div-int/lit8 v1, v3, 0x3

    .line 144
    const/4 v2, -0x1

    .line 145
    .local v2, "height":I
    iget-object v3, p0, Landroid/preference/MyPictureSelectionPreference$1;->this$0:Landroid/preference/MyPictureSelectionPreference;

    invoke-static {v3}, Landroid/preference/MyPictureSelectionPreference;->access$100(Landroid/preference/MyPictureSelectionPreference;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    iget-object v4, p0, Landroid/preference/MyPictureSelectionPreference$1;->this$0:Landroid/preference/MyPictureSelectionPreference;

    invoke-static {v4}, Landroid/preference/MyPictureSelectionPreference;->access$100(Landroid/preference/MyPictureSelectionPreference;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-ge v3, v4, :cond_44

    if-ge v8, v10, :cond_44

    .line 147
    mul-int/lit8 v3, v8, 0x2

    div-int/lit8 v2, v3, 0x3

    .line 148
    const/4 v1, -0x1

    .line 151
    :cond_44
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x3e8

    const/16 v4, 0x102

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 158
    .local v0, "params":Landroid/view/WindowManager$LayoutParams;
    const/high16 v3, 0x3f400000  # 0.75f

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 159
    const/16 v3, 0x11

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 161
    new-instance v7, Landroid/widget/ImageView;

    iget-object v3, p0, Landroid/preference/MyPictureSelectionPreference$1;->this$0:Landroid/preference/MyPictureSelectionPreference;

    invoke-static {v3}, Landroid/preference/MyPictureSelectionPreference;->access$000(Landroid/preference/MyPictureSelectionPreference;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v7, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 162
    .local v7, "imageBig":Landroid/widget/ImageView;
    iget-object v3, p0, Landroid/preference/MyPictureSelectionPreference$1;->this$0:Landroid/preference/MyPictureSelectionPreference;

    invoke-static {v3}, Landroid/preference/MyPictureSelectionPreference;->access$100(Landroid/preference/MyPictureSelectionPreference;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 163
    new-instance v3, Landroid/preference/MyPictureSelectionPreference$1$1;

    invoke-direct {v3, p0, v9, v7}, Landroid/preference/MyPictureSelectionPreference$1$1;-><init>(Landroid/preference/MyPictureSelectionPreference$1;Landroid/view/WindowManager;Landroid/widget/ImageView;)V

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    invoke-interface {v9, v7, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    return-void

    .end local v0  # "params":Landroid/view/WindowManager$LayoutParams;
    .end local v1  # "width":I
    .end local v2  # "height":I
    .end local v7  # "imageBig":Landroid/widget/ImageView;
    :cond_76
    move v1, v8

    .line 142
    goto :goto_22
.end method
