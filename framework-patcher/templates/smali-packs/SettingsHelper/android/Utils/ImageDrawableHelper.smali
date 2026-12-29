.class public Landroid/Utils/ImageDrawableHelper;
.super Ljava/lang/Object;
.source "ImageDrawableHelper.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurentNameOfTime(Ljava/lang/String;)Ljava/lang/String;
    .registers 13
    .param p0, "side"  # Ljava/lang/String;

    .prologue
    const/4 v11, 0x0

    .line 20
    invoke-static {}, Landroid/Utils/ImageDrawableHelper;->getPositionByTime()I

    move-result v0

    .line 21
    .local v0, "curPosition":I
    const-string v5, "image_drawable_"

    .line 24
    .local v5, "name":Ljava/lang/String;
    if-eqz p0, :cond_4c

    .line 25
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 28
    .local v2, "darkSide":Ljava/lang/String;
    :goto_1c
    const/4 v8, 0x0

    .line 29
    .local v8, "result":Ljava/lang/String;
    const-string v9, "android"

    invoke-static {v9}, Landroid/Utils/Utils;->getContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const-string v10, "content://miui.imagegalery.imageProvider"

    .line 30
    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    invoke-virtual {v9, v10, v11, v11, v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1

    .line 31
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_81

    .line 32
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 33
    .local v6, "names":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v9, "name"

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 34
    .local v4, "index":I
    :goto_3e
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_58

    .line 35
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 27
    .end local v1  # "cursor":Landroid/database/Cursor;
    .end local v2  # "darkSide":Ljava/lang/String;
    .end local v4  # "index":I
    .end local v6  # "names":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v8  # "result":Ljava/lang/String;
    :cond_4c
    invoke-static {}, Landroid/Utils/ImageDrawableHelper;->isDark()Z

    move-result v9

    if-eqz v9, :cond_55

    const-string v2, "_dark"

    .restart local v2  # "darkSide":Ljava/lang/String;
    :goto_54
    goto :goto_1c

    .end local v2  # "darkSide":Ljava/lang/String;
    :cond_55
    const-string v2, "_light"

    goto :goto_54

    .line 37
    .restart local v1  # "cursor":Landroid/database/Cursor;
    .restart local v2  # "darkSide":Ljava/lang/String;
    .restart local v4  # "index":I
    .restart local v6  # "names":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v8  # "result":Ljava/lang/String;
    :cond_58
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_59
    const/16 v9, 0xc

    if-ge v3, v9, :cond_7e

    .line 38
    sub-int v7, v0, v3

    .line 39
    .local v7, "position":I
    if-gez v7, :cond_63

    .line 40
    add-int/lit8 v7, v7, 0xc

    .line 42
    :cond_63
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 43
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_84

    .line 48
    .end local v7  # "position":I
    :cond_7e
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 50
    .end local v3  # "i":I
    .end local v4  # "index":I
    .end local v6  # "names":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_81
    if-eqz v8, :cond_88

    .end local v8  # "result":Ljava/lang/String;
    :goto_83
    return-object v8

    .line 46
    .restart local v3  # "i":I
    .restart local v4  # "index":I
    .restart local v6  # "names":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v7  # "position":I
    .restart local v8  # "result":Ljava/lang/String;
    :cond_84
    const/4 v8, 0x0

    .line 37
    add-int/lit8 v3, v3, 0x1

    goto :goto_59

    .line 50
    .end local v3  # "i":I
    .end local v4  # "index":I
    .end local v6  # "names":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v7  # "position":I
    :cond_88
    const-string v8, ""

    goto :goto_83
.end method

.method private static getPositionByTime()I
    .registers 8

    .prologue
    .line 58
    const/4 v2, 0x0

    .line 59
    .local v2, "position":I
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 60
    .local v0, "currentDate":Ljava/util/Date;
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v5, "HH"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-direct {v3, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 61
    .local v3, "timeFormat":Ljava/text/DateFormat;
    invoke-virtual {v3, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 63
    .local v4, "timeText":Ljava/lang/String;
    :try_start_15
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_18
    .catch Ljava/lang/NumberFormatException; {:try_start_15 .. :try_end_18} :catch_20

    move-result v2

    .line 68
    :goto_19
    const/16 v5, 0xb

    if-le v2, v5, :cond_1f

    .line 69
    add-int/lit8 v2, v2, -0xc

    .line 70
    :cond_1f
    return v2

    .line 64
    :catch_20
    move-exception v1

    .line 65
    .local v1, "e":Ljava/lang/NumberFormatException;
    const-class v5, Landroid/Utils/ImageDrawableHelper;

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getPositionByTime: error "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-static {v4}, Landroid/Utils/ImageDrawableHelper;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_19
.end method

.method private static isDark()Z
    .registers 2

    .prologue
    .line 54
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static parseInt(Ljava/lang/String;)I
    .registers 8
    .param p0, "s"  # Ljava/lang/String;

    .prologue
    const/4 v0, 0x4

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 74
    const/4 v5, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_a0

    :cond_d
    :goto_d
    packed-switch v5, :pswitch_data_ce

    move v0, v4

    .line 87
    :goto_11
    :pswitch_11  #0x7
    return v0

    .line 74
    :sswitch_12
    const-string v6, "11"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    move v5, v4

    goto :goto_d

    :sswitch_1c
    const-string v6, "10"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    move v5, v3

    goto :goto_d

    :sswitch_26
    const-string v6, "9"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    move v5, v2

    goto :goto_d

    :sswitch_30
    const-string v6, "8"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    move v5, v1

    goto :goto_d

    :sswitch_3a
    const-string v6, "7"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    move v5, v0

    goto :goto_d

    :sswitch_44
    const-string v6, "6"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/4 v5, 0x5

    goto :goto_d

    :sswitch_4e
    const-string v6, "5"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/4 v5, 0x6

    goto :goto_d

    :sswitch_58
    const-string v6, "4"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/4 v5, 0x7

    goto :goto_d

    :sswitch_62
    const-string v6, "3"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/16 v5, 0x8

    goto :goto_d

    :sswitch_6d
    const-string v6, "2"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/16 v5, 0x9

    goto :goto_d

    :sswitch_78
    const-string v6, "1"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/16 v5, 0xa

    goto :goto_d

    .line 75
    :pswitch_83  #0x0
    const/16 v0, 0xb

    goto :goto_11

    .line 76
    :pswitch_86  #0x1
    const/16 v0, 0xa

    goto :goto_11

    .line 77
    :pswitch_89  #0x2
    const/16 v0, 0x9

    goto :goto_11

    .line 78
    :pswitch_8c  #0x3
    const/16 v0, 0x8

    goto :goto_11

    .line 79
    :pswitch_8f  #0x4
    const/4 v0, 0x7

    goto :goto_11

    .line 80
    :pswitch_91  #0x5
    const/4 v0, 0x6

    goto/16 :goto_11

    .line 81
    :pswitch_94  #0x6
    const/4 v0, 0x5

    goto/16 :goto_11

    :pswitch_97  #0x8
    move v0, v1

    .line 83
    goto/16 :goto_11

    :pswitch_9a  #0x9
    move v0, v2

    .line 84
    goto/16 :goto_11

    :pswitch_9d  #0xa
    move v0, v3

    .line 85
    goto/16 :goto_11

    .line 74
    :sswitch_data_a0
    .sparse-switch
        0x31 -> :sswitch_78
        0x32 -> :sswitch_6d
        0x33 -> :sswitch_62
        0x34 -> :sswitch_58
        0x35 -> :sswitch_4e
        0x36 -> :sswitch_44
        0x37 -> :sswitch_3a
        0x38 -> :sswitch_30
        0x39 -> :sswitch_26
        0x61f -> :sswitch_1c
        0x620 -> :sswitch_12
    .end sparse-switch

    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_83  #00000000
        :pswitch_86  #00000001
        :pswitch_89  #00000002
        :pswitch_8c  #00000003
        :pswitch_8f  #00000004
        :pswitch_91  #00000005
        :pswitch_94  #00000006
        :pswitch_11  #00000007
        :pswitch_97  #00000008
        :pswitch_9a  #00000009
        :pswitch_9d  #0000000a
    .end packed-switch
.end method
