.class public Landroid/preference/MiuiPictureSelectionPreference;
.super Ljava/lang/Object;
.source "MiuiPictureSelectionPreference.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDrawableFromPath(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 15
    .param p0, "name"  # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 19
    const-string v0, "android"

    invoke-static {v0}, Landroid/Utils/Utils;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v13

    .line 20
    .local v13, "mContext":Landroid/content/Context;
    const/4 v11, 0x0

    .line 21
    .local v11, "drawable":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_5e

    const/4 v12, 0x1

    .line 22
    .local v12, "isNight":Z
    :goto_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v12, :cond_60

    const-string v0, "_dark"

    :goto_26
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 23
    .local v3, "name1":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://miui.imagegalery.imageProvider"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    move-object v4, v2

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 25
    .local v10, "cursor":Landroid/database/Cursor;
    if-eqz v10, :cond_63

    .line 26
    :goto_40
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_63

    .line 27
    new-instance v11, Landroid/graphics/drawable/BitmapDrawable;

    .end local v11  # "drawable":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "data"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroid/preference/MiuiPictureSelectionPreference;->getImage([B)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v11, v0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .restart local v11  # "drawable":Landroid/graphics/drawable/Drawable;
    goto :goto_40

    .line 21
    .end local v3  # "name1":Ljava/lang/String;
    .end local v10  # "cursor":Landroid/database/Cursor;
    .end local v12  # "isNight":Z
    :cond_5e
    const/4 v12, 0x0

    goto :goto_19

    .line 22
    .restart local v12  # "isNight":Z
    :cond_60
    const-string v0, ""

    goto :goto_26

    .line 31
    .restart local v3  # "name1":Ljava/lang/String;
    .restart local v10  # "cursor":Landroid/database/Cursor;
    :cond_63
    if-nez v11, :cond_77

    .line 32
    invoke-virtual {v13}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v0, "content://miui.imagegalery.imageProvider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    move-object v6, v2

    move-object v7, p0

    move-object v8, v2

    move-object v9, v2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 34
    :cond_77
    if-eqz v10, :cond_97

    .line 35
    :goto_79
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_97

    .line 36
    new-instance v11, Landroid/graphics/drawable/BitmapDrawable;

    .end local v11  # "drawable":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "data"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroid/preference/MiuiPictureSelectionPreference;->getImage([B)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v11, v0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .restart local v11  # "drawable":Landroid/graphics/drawable/Drawable;
    goto :goto_79

    .line 39
    :cond_97
    if-eqz v10, :cond_9c

    .line 40
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 41
    :cond_9c
    return-object v11
.end method

.method public static getImage([B)Landroid/graphics/Bitmap;
    .registers 3
    .param p0, "image"  # [B

    .prologue
    .line 45
    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
