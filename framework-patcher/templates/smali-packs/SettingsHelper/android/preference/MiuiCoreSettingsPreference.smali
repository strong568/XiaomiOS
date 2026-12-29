.class public Landroid/preference/MiuiCoreSettingsPreference;
.super Ljava/lang/Object;
.source "MiuiCoreSettingsPreference.java"


# instance fields
.field private attrs:Landroid/util/AttributeSet;

.field private mContext:Landroid/content/Context;

.field private mIntent:Ljava/lang/String;

.field private mKey:Ljava/lang/String;

.field public mStorageType:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static LaunchCustomApplication(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1a

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_1a
    return-void
.end method

.method private SelectStorage(Ljava/lang/String;)I
    .registers 5
    .param p1, "value"  # Ljava/lang/String;

    .prologue
    .line 28
    const/4 v0, 0x0

    .line 29
    .local v0, "result":I
    if-eqz p1, :cond_29

    .line 30
    const-string v2, "global"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    const-string v2, "Global"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 31
    :cond_13
    const/4 v0, 0x1

    move v1, v0

    .line 39
    .end local v0  # "result":I
    .local v1, "result":I
    :goto_15
    return v1

    .line 34
    .end local v1  # "result":I
    .restart local v0  # "result":I
    :cond_16
    const-string v2, "secure"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    const-string v2, "Secure"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 35
    :cond_26
    const/4 v0, 0x2

    move v1, v0

    .line 36
    .end local v0  # "result":I
    .restart local v1  # "result":I
    goto :goto_15

    .end local v1  # "result":I
    .restart local v0  # "result":I
    :cond_29
    move v1, v0

    .line 39
    .end local v0  # "result":I
    .restart local v1  # "result":I
    goto :goto_15
.end method

.method public static gKP(Ljava/lang/String;Landroid/content/Context;)I
    .registers 6
    .param p0, "value"  # Ljava/lang/String;
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, p0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 69
    return v1
.end method

.method public static gKS(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .registers 6
    .param p0, "value"  # Ljava/lang/String;
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, p0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static gKT(Ljava/lang/String;Landroid/content/Context;)J
    .registers 8
    .param p0, "value"  # Ljava/lang/String;
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const-wide/16 v2, 0x1f4

    const/4 v5, 0x0

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p0, v2, v3}, Landroid/provider/Settings$System;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v2

    .line 78
    return-wide v2
.end method

.method public static getKeyAktif(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getKeyParam(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getKeyTime(Landroid/content/Context;Ljava/lang/String;)J
    .registers 6

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-wide/16 v2, 0x1f4

    invoke-static {v0, p1, v2, v3}, Landroid/provider/Settings$System;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static lCA(Ljava/lang/String;Landroid/content/Context;)V
    .registers 8
    .param p0, "value"  # Ljava/lang/String;
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const/4 v5, 0x0

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, p0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 55
    .local v1, "mPackageName":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 56
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_1b

    .line 57
    const/high16 v3, 0x10000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 58
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 62
    .end local v0  # "intent":Landroid/content/Intent;
    .end local v1  # "mPackageName":Ljava/lang/String;
    :cond_1b
    return-void
.end method


# virtual methods
.method public DrawableToID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 83
    iget-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public IDtoID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 87
    iget-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public LayoutToID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 91
    iget-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public StyleToID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 95
    iget-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string/jumbo v1, "style"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getAttributeInt(Ljava/lang/String;I)I
    .registers 5
    .param p1, "value"  # Ljava/lang/String;
    .param p2, "defValue"  # I

    .prologue
    .line 47
    iget-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->attrs:Landroid/util/AttributeSet;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1, p2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getAttributeValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "value"  # Ljava/lang/String;

    .prologue
    .line 43
    iget-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->attrs:Landroid/util/AttributeSet;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIntegerValue(I)Ljava/lang/Integer;
    .registers 7
    .param p1, "defValue"  # I

    .prologue
    .line 118
    :try_start_0
    iget v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mStorageType:I
    :try_end_2
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_2} :catch_3d

    packed-switch v2, :pswitch_data_42

    .line 132
    .end local v1
    :goto_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_9
    return-object v2

    .line 122
    .restart local v1
    :pswitch_a  #0x0
    :try_start_a
    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_9

    .line 124
    :pswitch_1b  #0x1
    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_9

    .line 126
    :pswitch_2c  #0x2
    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_3b
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_a .. :try_end_3b} :catch_3d

    move-result-object v2

    goto :goto_9

    .line 129
    .end local v1
    :catch_3d
    move-exception v0

    .line 130
    .local v0, "e":Landroid/provider/Settings$SettingNotFoundException;
    invoke-virtual {p0, p1}, Landroid/preference/MiuiCoreSettingsPreference;->setIntegerValue(I)V

    goto :goto_5

    .line 120
    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_a  #00000000
        :pswitch_1b  #00000001
        :pswitch_2c  #00000002
    .end packed-switch
.end method

.method public getStringValue()Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 153
    iget v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mStorageType:I

    packed-switch v1, :pswitch_data_30

    .line 164
    const/4 v1, 0x0

    :goto_7
    return-object v1

    .line 157
    :pswitch_8  #0x0
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    .line 159
    :pswitch_15  #0x1
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    .line 161
    :pswitch_22  #0x2
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_8  #00000000
        :pswitch_15  #00000001
        :pswitch_22  #00000002
    .end packed-switch
.end method

.method public getStringValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "defValue"  # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 168
    const/4 v1, 0x0

    .line 169
    iget v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mStorageType:I

    packed-switch v2, :pswitch_data_34

    .line 183
    :goto_7
    if-eqz v1, :cond_31

    .end local v1
    :goto_9
    return-object v1

    .line 173
    .restart local v1
    :pswitch_a  #0x0
    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 174
    goto :goto_7

    .line 176
    :pswitch_17  #0x1
    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 177
    goto :goto_7

    .line 179
    :pswitch_24  #0x2
    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_31
    move-object v1, p1

    .line 183
    goto :goto_9

    nop

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_a  #00000000
        :pswitch_17  #00000001
        :pswitch_24  #00000002
    .end packed-switch
.end method

.method public initSummary(Ljava/lang/CharSequence;)[Ljava/lang/String;
    .registers 6
    .param p1, "value"  # Ljava/lang/CharSequence;

    .prologue
    const/4 v3, 0x0

    .line 187
    const/4 v2, 0x2

    new-array v0, v2, [Ljava/lang/String;

    .line 188
    .local v0, "result":[Ljava/lang/String;
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 189
    .local v1, "tmp":Ljava/lang/String;
    const-string v2, "%s"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    .line 190
    const/4 v2, 0x1

    const-string v3, "%s"

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 191
    return-object v0
.end method

.method public initialization(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/String;)V
    .registers 5
    .param p1, "mContext"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;
    .param p3, "mKey"  # Ljava/lang/String;

    .prologue
    .line 19
    iput-object p1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    .line 20
    iput-object p2, p0, Landroid/preference/MiuiCoreSettingsPreference;->attrs:Landroid/util/AttributeSet;

    .line 21
    iput-object p3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    .line 22
    const-string v0, "intent"

    invoke-virtual {p0, v0}, Landroid/preference/MiuiCoreSettingsPreference;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->mIntent:Ljava/lang/String;

    .line 23
    const-string/jumbo v0, "storage"

    invoke-virtual {p0, v0}, Landroid/preference/MiuiCoreSettingsPreference;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/preference/MiuiCoreSettingsPreference;->SelectStorage(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/preference/MiuiCoreSettingsPreference;->mStorageType:I

    .line 25
    return-void
.end method

.method public sendIntent()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 195
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mIntent:Ljava/lang/String;

    if-eqz v1, :cond_11

    .line 198
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Landroid/preference/MiuiCoreSettingsPreference;->mIntent:Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 201
    :cond_11
    return-void
.end method

.method public setBridge(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1, "mContext"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    .line 204
    if-eqz p1, :cond_4

    .line 205
    iput-object p1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    .line 207
    :cond_4
    if-eqz p2, :cond_8

    .line 208
    iput-object p2, p0, Landroid/preference/MiuiCoreSettingsPreference;->attrs:Landroid/util/AttributeSet;

    .line 210
    :cond_8
    return-void
.end method

.method public setIntegerValue(I)V
    .registers 6
    .param p1, "value"  # I

    .prologue
    const/4 v3, 0x0

    .line 99
    iget v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mStorageType:I

    packed-switch v1, :pswitch_data_2c

    .line 113
    :goto_6
    return-void

    .line 103
    :pswitch_7  #0x0
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_6

    .line 106
    :pswitch_13  #0x1
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_6

    .line 109
    :pswitch_1f  #0x2
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_6

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_7  #00000000
        :pswitch_13  #00000001
        :pswitch_1f  #00000002
    .end packed-switch
.end method

.method public setStringValue(Ljava/lang/String;)V
    .registers 6
    .param p1, "value"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 136
    iget v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mStorageType:I

    packed-switch v1, :pswitch_data_2c

    .line 150
    :goto_6
    return-void

    .line 140
    :pswitch_7  #0x0
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_6

    .line 143
    :pswitch_13  #0x1
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_6

    .line 146
    :pswitch_1f  #0x2
    iget-object v1, p0, Landroid/preference/MiuiCoreSettingsPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MiuiCoreSettingsPreference;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_6

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_7  #00000000
        :pswitch_13  #00000001
        :pswitch_1f  #00000002
    .end packed-switch
.end method
