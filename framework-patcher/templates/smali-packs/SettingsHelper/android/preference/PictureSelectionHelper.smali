.class public abstract Landroid/preference/PictureSelectionHelper;
.super Ljava/lang/Object;
.source "PictureSelectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/preference/PictureSelectionHelper$MyFileNameFilter;
    }
.end annotation


# static fields
.field public static final CAMERA_CAPTURE:I = 0x1

.field private static PATH:Ljava/lang/String; = null

.field public static final PIC_CROP:I = 0x2


# instance fields
.field private mApeX:I

.field private mApeY:I

.field private mContext:Landroid/content/Context;

.field private mHeight:I

.field private mName:Ljava/lang/String;

.field private mPickUri:Landroid/net/Uri;

.field private mType:I

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 23
    const-string v0, "/storage/emulated/0/data/myImage/"

    sput-object v0, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private MyCrop()V
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 73
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.camera.action.CROP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 74
    .local v0, "cropIntent":Landroid/content/Intent;
    iget-object v1, p0, Landroid/preference/PictureSelectionHelper;->mPickUri:Landroid/net/Uri;

    const-string v2, "image/*"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 75
    const-string v1, "aspectX"

    iget v2, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 76
    const-string v1, "aspectY"

    iget v2, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 77
    const-string v1, "scale"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 78
    const-string v1, "scaleUpIfNeeded"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 79
    const-string v1, "outputFormat"

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2}, Landroid/graphics/Bitmap$CompressFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    const-string v1, "output"

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "temp.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 81
    invoke-virtual {p0, v0}, Landroid/preference/PictureSelectionHelper;->goCropImage(Landroid/content/Intent;)V

    .line 82
    return-void
.end method

.method private MyPick()V
    .registers 4

    .prologue
    .line 66
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PICK"

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 67
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 68
    const-string v1, "return-data"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 69
    invoke-virtual {p0, v0}, Landroid/preference/PictureSelectionHelper;->goSelectImage(Landroid/content/Intent;)V

    .line 70
    return-void
.end method

.method private checkDir()Z
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 184
    new-instance v0, Ljava/io/File;

    const-string v3, "/storage/emulated/0/data"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 185
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v3

    if-nez v3, :cond_15

    .line 192
    :cond_14
    :goto_14
    return v2

    .line 188
    :cond_15
    new-instance v1, Ljava/io/File;

    const-string v3, "/storage/emulated/0/data/myImage"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 189
    .local v1, "file2":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_28

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    move-result v3

    if-eqz v3, :cond_14

    .line 190
    :cond_28
    const/4 v2, 0x1

    goto :goto_14
.end method

.method private static checkFiles(Ljava/lang/String;)Z
    .registers 10
    .param p0, "s"  # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 196
    const/4 v0, 0x0

    .line 197
    .local v0, "boll":Z
    new-instance v3, Ljava/io/File;

    sget-object v6, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-direct {v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 198
    .local v3, "file":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_10

    .line 215
    :cond_f
    :goto_f
    return v5

    .line 201
    :cond_10
    new-instance v6, Landroid/preference/PictureSelectionHelper$MyFileNameFilter;

    const-string v7, ".png"

    invoke-direct {v6, v7}, Landroid/preference/PictureSelectionHelper$MyFileNameFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v4

    .line 202
    .local v4, "listFiles":[Ljava/io/File;
    if-eqz v4, :cond_f

    array-length v6, v4

    if-eqz v6, :cond_f

    .line 205
    new-instance v2, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 206
    .local v2, "f1":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_45

    .line 207
    const/4 v0, 0x1

    .line 209
    :cond_45
    array-length v6, v4

    :goto_46
    if-ge v5, v6, :cond_6b

    aget-object v1, v4, v5

    .line 210
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_68

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_68

    if-nez v0, :cond_68

    .line 211
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 212
    const/4 v0, 0x1

    .line 209
    :cond_68
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .end local v1  # "f":Ljava/io/File;
    :cond_6b
    move v5, v0

    .line 215
    goto :goto_f
.end method

.method private static getCommonFactor(II)I
    .registers 3
    .param p0, "a"  # I
    .param p1, "b"  # I

    .prologue
    .line 172
    if-nez p1, :cond_3

    .end local p0  # "a":I
    :goto_2
    return p0

    .restart local p0  # "a":I
    :cond_3
    rem-int v0, p0, p1

    invoke-static {p1, v0}, Landroid/preference/PictureSelectionHelper;->getCommonFactor(II)I

    move-result p0

    goto :goto_2
.end method

.method public static getDrawableFromPath(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3
    .param p0, "name"  # Ljava/lang/String;

    .prologue
    .line 219
    invoke-static {p0}, Landroid/preference/PictureSelectionHelper;->checkFiles(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 220
    const/4 v0, 0x0

    .line 222
    :goto_7
    return-object v0

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/drawable/Drawable;->createFromPath(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_7
.end method

.method private setMetrics(Landroid/content/Context;IIIII)Z
    .registers 17
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "type"  # I
    .param p3, "apeX"  # I
    .param p4, "apeY"  # I
    .param p5, "width"  # I
    .param p6, "height"  # I

    .prologue
    .line 115
    const-string/jumbo v8, "window"

    invoke-virtual {p1, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/WindowManager;

    .line 116
    .local v7, "wm":Landroid/view/WindowManager;
    if-nez v7, :cond_d

    .line 117
    const/4 v8, 0x0

    .line 167
    :goto_c
    return v8

    .line 119
    :cond_d
    invoke-interface {v7}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 120
    .local v0, "display":Landroid/view/Display;
    new-instance v6, Landroid/util/DisplayMetrics;

    invoke-direct {v6}, Landroid/util/DisplayMetrics;-><init>()V

    .line 121
    .local v6, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v0, v6}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 122
    iget v8, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 123
    iget v8, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    .line 124
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iget v9, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    if-le v8, v9, :cond_2f

    .line 125
    iget v1, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 126
    .local v1, "i":I
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 127
    iput v1, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    .line 129
    .end local v1  # "i":I
    :cond_2f
    const/4 v8, 0x3

    if-eq p2, v8, :cond_70

    .line 130
    packed-switch p2, :pswitch_data_ae

    .line 150
    :goto_35
    const/4 v8, 0x1

    goto :goto_c

    .line 132
    :pswitch_37  #0x0
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iget v9, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    invoke-static {v8, v9}, Landroid/preference/PictureSelectionHelper;->getCommonFactor(II)I

    move-result v2

    .line 133
    .local v2, "i2":I
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    div-int/2addr v8, v2

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    .line 134
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    div-int/2addr v8, v2

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    goto :goto_35

    .line 137
    .end local v2  # "i2":I
    :pswitch_4a  #0x1
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iget v9, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    invoke-static {v8, v9}, Landroid/preference/PictureSelectionHelper;->getCommonFactor(II)I

    move-result v3

    .line 138
    .local v3, "i3":I
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    div-int/2addr v8, v3

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    .line 139
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    div-int/2addr v8, v3

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    .line 140
    iget v4, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 141
    .local v4, "i4":I
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 142
    iput v4, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    goto :goto_35

    .line 145
    .end local v3  # "i3":I
    .end local v4  # "i4":I
    :pswitch_65  #0x2
    const/4 v8, 0x1

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    .line 146
    const/4 v8, 0x1

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    .line 147
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    goto :goto_35

    .line 151
    :cond_70
    if-eqz p3, :cond_8a

    if-eqz p4, :cond_8a

    .line 152
    iput p3, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    .line 153
    iput p4, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    .line 154
    if-eqz p5, :cond_7e

    .line 155
    mul-int/lit8 v8, p5, 0x2

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    .line 157
    :cond_7e
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iget v9, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    mul-int/2addr v8, v9

    iget v9, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    div-int/2addr v8, v9

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 158
    const/4 v8, 0x1

    goto :goto_c

    .line 159
    :cond_8a
    if-eqz p5, :cond_8e

    if-nez p6, :cond_91

    .line 160
    :cond_8e
    const/4 v8, 0x0

    goto/16 :goto_c

    .line 162
    :cond_91
    mul-int/lit8 v8, p5, 0x2

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    .line 163
    mul-int/lit8 v8, p6, 0x2

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    .line 164
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    iget v9, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    invoke-static {v8, v9}, Landroid/preference/PictureSelectionHelper;->getCommonFactor(II)I

    move-result v5

    .line 165
    .local v5, "i5":I
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    div-int/2addr v8, v5

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeX:I

    .line 166
    iget v8, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    div-int/2addr v8, v5

    iput v8, p0, Landroid/preference/PictureSelectionHelper;->mApeY:I

    .line 167
    const/4 v8, 0x1

    goto/16 :goto_c

    .line 130
    :pswitch_data_ae
    .packed-switch 0x0
        :pswitch_37  #00000000
        :pswitch_4a  #00000001
        :pswitch_65  #00000002
    .end packed-switch
.end method


# virtual methods
.method public cameraNotFound()V
    .registers 4

    .prologue
    .line 176
    iget-object v0, p0, Landroid/preference/PictureSelectionHelper;->mContext:Landroid/content/Context;

    const-string v1, "Whoops - your device doesn\'t support capturing images!"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 177
    return-void
.end method

.method public cropImage(Landroid/content/Context;Ljava/lang/String;IIIII)V
    .registers 18
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "name"  # Ljava/lang/String;
    .param p3, "type"  # I
    .param p4, "apex"  # I
    .param p5, "apey"  # I
    .param p6, "width"  # I
    .param p7, "height"  # I

    .prologue
    .line 44
    invoke-direct {p0}, Landroid/preference/PictureSelectionHelper;->checkDir()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 45
    move-object v1, p1

    .line 46
    .local v1, "context2":Landroid/content/Context;
    iput-object v1, p0, Landroid/preference/PictureSelectionHelper;->mContext:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Landroid/preference/PictureSelectionHelper;->mName:Ljava/lang/String;

    .line 48
    move v2, p3

    .line 49
    .local v2, "i":I
    iput v2, p0, Landroid/preference/PictureSelectionHelper;->mType:I

    move-object v0, p0

    move v3, p4

    move v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    .line 50
    invoke-direct/range {v0 .. v6}, Landroid/preference/PictureSelectionHelper;->setMetrics(Landroid/content/Context;IIIII)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 51
    invoke-direct {p0}, Landroid/preference/PictureSelectionHelper;->MyPick()V

    .line 63
    .end local v1  # "context2":Landroid/content/Context;
    .end local v2  # "i":I
    :goto_1e
    return-void

    .line 54
    .restart local v1  # "context2":Landroid/content/Context;
    .restart local v2  # "i":I
    :cond_1f
    iget-object v0, p0, Landroid/preference/PictureSelectionHelper;->mContext:Landroid/content/Context;

    const-string v3, "Whoops - wrong image size!"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 55
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/preference/PictureSelectionHelper;->onResult(Z)V

    goto :goto_1e

    .line 58
    .end local v1  # "context2":Landroid/content/Context;
    .end local v2  # "i":I
    :cond_30
    move-object v7, p1

    .line 59
    .local v7, "context3":Landroid/content/Context;
    move-object v9, p2

    .line 60
    .local v9, "str":Ljava/lang/String;
    move v8, p3

    .line 61
    .local v8, "i2":I
    iget-object v0, p0, Landroid/preference/PictureSelectionHelper;->mContext:Landroid/content/Context;

    const-string v3, "Whoops - your device doesn\'t give access to memory!"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 62
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/preference/PictureSelectionHelper;->onResult(Z)V

    goto :goto_1e
.end method

.method public cropNotFound()V
    .registers 4

    .prologue
    .line 180
    iget-object v0, p0, Landroid/preference/PictureSelectionHelper;->mContext:Landroid/content/Context;

    const-string v1, "Whoops - your device doesn\'t support the crop action!"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 181
    return-void
.end method

.method public abstract goCropImage(Landroid/content/Intent;)V
.end method

.method public abstract goSelectImage(Landroid/content/Intent;)V
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 14
    .param p1, "requestCode"  # I
    .param p2, "resultCode"  # I
    .param p3, "data"  # Landroid/content/Intent;

    .prologue
    const/4 v6, 0x1

    const/4 v9, 0x0

    .line 85
    const/4 v5, -0x1

    if-eq p2, v5, :cond_9

    .line 86
    invoke-virtual {p0, v9}, Landroid/preference/PictureSelectionHelper;->onResult(Z)V

    .line 112
    :cond_8
    :goto_8
    return-void

    .line 87
    :cond_9
    if-ne p1, v6, :cond_15

    .line 88
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    iput-object v5, p0, Landroid/preference/PictureSelectionHelper;->mPickUri:Landroid/net/Uri;

    .line 89
    invoke-direct {p0}, Landroid/preference/PictureSelectionHelper;->MyCrop()V

    goto :goto_8

    .line 90
    :cond_15
    const/4 v5, 0x2

    if-ne p1, v5, :cond_8

    .line 91
    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Landroid/preference/PictureSelectionHelper;->mName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    .local v2, "file":Ljava/io/File;
    iget-object v5, p0, Landroid/preference/PictureSelectionHelper;->mName:Ljava/lang/String;

    invoke-static {v5}, Landroid/preference/PictureSelectionHelper;->checkFiles(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_43

    .line 93
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 96
    :cond_43
    :try_start_43
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 97
    .local v1, "fOut":Ljava/io/OutputStream;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "temp.png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget v6, p0, Landroid/preference/PictureSelectionHelper;->mWidth:I

    div-int/lit8 v6, v6, 0x2

    iget v7, p0, Landroid/preference/PictureSelectionHelper;->mHeight:I

    div-int/lit8 v7, v7, 0x2

    const/4 v8, 0x0

    invoke-static {v5, v6, v7, v8}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 98
    .local v4, "thePic":Landroid/graphics/Bitmap;
    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x55

    invoke-virtual {v4, v5, v6, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 99
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 100
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 101
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 102
    const/4 v5, 0x1

    invoke-virtual {p0, v5}, Landroid/preference/PictureSelectionHelper;->onResult(Z)V
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_83} :catch_a9

    .line 107
    .end local v1  # "fOut":Ljava/io/OutputStream;
    .end local v4  # "thePic":Landroid/graphics/Bitmap;
    :goto_83
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/preference/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "temp.png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 108
    .local v3, "file2":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 109
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto/16 :goto_8

    .line 103
    .end local v3  # "file2":Ljava/io/File;
    :catch_a9
    move-exception v0

    .line 104
    .local v0, "e":Ljava/lang/Exception;
    iget-object v5, p0, Landroid/preference/PictureSelectionHelper;->mContext:Landroid/content/Context;

    const-string v6, "Whoops - your device doesn\'t save file!"

    invoke-static {v5, v6, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 105
    invoke-virtual {p0, v9}, Landroid/preference/PictureSelectionHelper;->onResult(Z)V

    goto :goto_83
.end method

.method public abstract onResult(Z)V
.end method
