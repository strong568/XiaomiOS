.class public Landroid/Utils/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static sHeight:I

.field private static sWidth:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    const/16 v0, -0x64

    .line 25
    sput v0, Landroid/Utils/Utils;->sWidth:I

    .line 26
    sput v0, Landroid/Utils/Utils;->sHeight:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BoolToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 96
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "bool"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static ColorToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static DimenToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 90
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static DrawableToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 56
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static DrawableToID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;
    .param p2, "packageName"  # Ljava/lang/String;

    .prologue
    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static IDtoID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static IDtoID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;
    .param p2, "packageName"  # Ljava/lang/String;

    .prologue
    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static LayoutToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static LayoutToID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;
    .param p2, "packageName"  # Ljava/lang/String;

    .prologue
    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static MyRegisterReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 11
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "receiver"  # Landroid/content/BroadcastReceiver;
    .param p2, "filter"  # Landroid/content/IntentFilter;
    .param p3, "string"  # Ljava/lang/String;
    .param p4, "handler"  # Landroid/os/Handler;

    .prologue
    .line 30
    move-object v0, p0

    move-object v1, p1

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 32
    return-void
.end method

.method public static PluralsToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 81
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "plurals"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static RawToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 86
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "raw"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static StringToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 93
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string/jumbo v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static StyleToID(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string/jumbo v1, "style"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static StyleToID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p0, "mContext"  # Landroid/content/Context;
    .param p1, "mName"  # Ljava/lang/String;
    .param p2, "pkg"  # Ljava/lang/String;

    .prologue
    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string/jumbo v1, "style"

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static convertDpToPx(Landroid/content/Context;I)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "dp"  # I

    .prologue
    .line 111
    int-to-float v0, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private static createContext()Landroid/content/Context;
    .registers 1

    .prologue
    .line 28
    const-string v0, "android"

    invoke-static {v0}, Landroid/Utils/Utils;->createContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private static createContext(Ljava/lang/String;)Landroid/content/Context;
    .registers 11
    .param p0, "packageName"  # Ljava/lang/String;

    .prologue
    .line 31
    const/4 v1, 0x0

    .line 33
    .local v1, "context":Landroid/content/Context;
    :try_start_1
    const-string v8, "android.app.AppGlobals"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 34
    .local v0, "cl":Ljava/lang/Class;
    const-string v8, "getInitialApplication"

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Class;

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 35
    .local v5, "method":Ljava/lang/reflect/Method;
    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v5, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 36
    .local v7, "o":Ljava/lang/Object;
    instance-of v8, v7, Landroid/app/Application;

    if-eqz v8, :cond_27

    .line 37
    check-cast v7, Landroid/app/Application;

    .end local v7  # "o":Ljava/lang/Object;
    const/4 v8, 0x2

    invoke-virtual {v7, p0, v8}, Landroid/app/Application;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    :try_end_26
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_26} :catch_28
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_26} :catch_31
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_26} :catch_3a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_26} :catch_43
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_26} :catch_4c

    move-result-object v1

    .line 55
    .end local v0  # "cl":Ljava/lang/Class;
    .end local v5  # "method":Ljava/lang/reflect/Method;
    :cond_27
    :goto_27
    return-object v1

    .line 40
    :catch_28
    move-exception v0

    .line 41
    .local v0, "cl":Ljava/lang/ClassNotFoundException;
    const-string v8, "myapp"

    const-string v9, "No find AppGlobals.class"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 43
    .end local v0  # "cl":Ljava/lang/ClassNotFoundException;
    :catch_31
    move-exception v4

    .line 44
    .local v4, "me":Ljava/lang/NoSuchMethodException;
    const-string v8, "myapp"

    const-string v9, "No find getInitialApplication method "

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 46
    .end local v4  # "me":Ljava/lang/NoSuchMethodException;
    :catch_3a
    move-exception v2

    .line 47
    .local v2, "ii":Ljava/lang/IllegalAccessException;
    const-string v8, "myapp"

    const-string v9, "No invoke metod "

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 49
    .end local v2  # "ii":Ljava/lang/IllegalAccessException;
    :catch_43
    move-exception v3

    .line 50
    .local v3, "in":Ljava/lang/reflect/InvocationTargetException;
    const-string v8, "myapp"

    const-string v9, "No invoke metod "

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 52
    .end local v3  # "in":Ljava/lang/reflect/InvocationTargetException;
    :catch_4c
    move-exception v6

    .line 53
    .local v6, "na":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v8, "myapp"

    const-string v9, "CreateContext error"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27
.end method

.method public static getContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 2
    .param p0, "instanse"  # Ljava/lang/Object;

    .prologue
    .line 138
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 139
    check-cast p0, Ljava/lang/String;

    .end local p0  # "instanse":Ljava/lang/Object;
    invoke-static {p0}, Landroid/Utils/Utils;->createContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    .line 140
    .restart local p0  # "instanse":Ljava/lang/Object;
    :goto_a
    return-object v0

    :cond_b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/Utils/Utils;->createContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    goto :goto_a
.end method

.method public static getDimen(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "name"  # Ljava/lang/String;

    .prologue
    .line 110
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p0, p1}, Landroid/Utils/Utils;->DimenToID(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_d

    move-result v0

    .line 112
    :goto_c
    return v0

    .line 111
    :catch_d
    move-exception v0

    .line 112
    const/4 v0, 0x0

    goto :goto_c
.end method

.method public static getDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "name"  # Ljava/lang/String;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseCompatLoadingForDrawables"
        }
    .end annotation

    .prologue
    .line 103
    :try_start_0
    invoke-static {p0, p1}, Landroid/Utils/Utils;->DrawableToID(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_9

    move-result-object v0

    .line 105
    :goto_8
    return-object v0

    .line 104
    :catch_9
    move-exception v0

    .line 105
    const/4 v0, 0x0

    goto :goto_8
.end method

.method public static getFieldFromSuperClass(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;
    .registers 12
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "fieldName"  # Ljava/lang/String;
    .param p2, "downClass"  # I

    .prologue
    .line 174
    const/4 v4, 0x0

    .line 175
    .local v4, "result":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    .line 176
    .local v5, "superClass":Ljava/lang/Class;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    add-int/lit8 v6, p2, -0x1

    if-ge v1, v6, :cond_17

    .line 177
    if-eqz v5, :cond_14

    .line 178
    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    .line 176
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 180
    :cond_17
    if-eqz v5, :cond_25

    .line 183
    :try_start_19
    invoke-virtual {v5, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 184
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 185
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/NoSuchFieldException; {:try_start_19 .. :try_end_24} :catch_26
    .catch Ljava/lang/IllegalAccessException; {:try_start_19 .. :try_end_24} :catch_46

    move-result-object v4

    .line 191
    .end local v0  # "field":Ljava/lang/reflect/Field;
    .end local v4  # "result":Ljava/lang/Object;
    :cond_25
    :goto_25
    return-object v4

    .line 186
    .restart local v4  # "result":Ljava/lang/Object;
    :catch_26
    move-exception v3

    .line 187
    .local v3, "no":Ljava/lang/NoSuchFieldException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getFieldFromSuperClass: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    .line 188
    .end local v3  # "no":Ljava/lang/NoSuchFieldException;
    :catch_46
    move-exception v2

    .line 189
    .local v2, "il":Ljava/lang/IllegalAccessException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getFieldFromSuperClass: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25
.end method

.method private static getMetrics()Landroid/util/DisplayMetrics;
    .registers 4

    .prologue
    .line 182
    invoke-static {}, Landroid/Utils/Utils;->createContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v3, "window"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 183
    .local v0, "display":Landroid/view/Display;
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 184
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 185
    return-object v1
.end method

.method public static getPrimSecTextColor(Z)I
    .registers 6
    .param p0, "primary"  # Z

    .prologue
    .line 103
    if-eqz p0, :cond_24

    const v1, 0x1010036

    .line 104
    .local v1, "resId":I
    :goto_5
    invoke-static {}, Landroid/Utils/Utils;->createContext()Landroid/content/Context;

    move-result-object v0

    .line 105
    .local v0, "context":Landroid/content/Context;
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 106
    .local v2, "tv":Landroid/util/TypedValue;
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v1, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 107
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget v4, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 106
    :goto_23
    return v3

    .line 103
    .end local v0  # "context":Landroid/content/Context;
    .end local v1  # "resId":I
    .end local v2  # "tv":Landroid/util/TypedValue;
    :cond_24
    const v1, 0x1010038

    goto :goto_5

    .line 107
    .restart local v0  # "context":Landroid/content/Context;
    .restart local v1  # "resId":I
    .restart local v2  # "tv":Landroid/util/TypedValue;
    :cond_28
    const/4 v3, 0x0

    goto :goto_23
.end method

.method public static getRealHeight()I
    .registers 2

    .prologue
    .line 189
    sget v0, Landroid/Utils/Utils;->sHeight:I

    const/16 v1, -0x64

    if-ne v0, v1, :cond_e

    .line 190
    invoke-static {}, Landroid/Utils/Utils;->getMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v0, Landroid/Utils/Utils;->sHeight:I

    .line 192
    :cond_e
    sget v0, Landroid/Utils/Utils;->sHeight:I

    return v0
.end method

.method public static getRealWidth()I
    .registers 2

    .prologue
    .line 196
    sget v0, Landroid/Utils/Utils;->sWidth:I

    const/16 v1, -0x64

    if-ne v0, v1, :cond_e

    .line 197
    invoke-static {}, Landroid/Utils/Utils;->getMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v0, Landroid/Utils/Utils;->sWidth:I

    .line 199
    :cond_e
    sget v0, Landroid/Utils/Utils;->sWidth:I

    return v0
.end method

.method public static getStatusBarHeight(Landroid/content/Context;)I
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/policy/SystemBarUtils;->getStatusBarHeight(Landroid/content/res/Resources;Landroid/view/DisplayCutout;)I

    move-result v0

    return v0
.end method

.method public static getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "name"  # Ljava/lang/String;

    .prologue
    .line 95
    :try_start_0
    invoke-static {p0, p1}, Landroid/Utils/Utils;->StringToID(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_9

    move-result-object v0

    .line 97
    :goto_8
    return-object v0

    .line 96
    :catch_9
    move-exception v0

    .line 97
    const-string v0, ""

    goto :goto_8
.end method

.method public static injectAndroidKeyEvent(IZZ)V
    .registers 21
    .param p0, "n"  # I
    .param p1, "upEvent"  # Z
    .param p2, "downEvent"  # Z

    .prologue
    .line 52
    invoke-static {}, Landroid/Utils/Utils;->createContext()Landroid/content/Context;

    move-result-object v4

    const-string v6, "input"

    invoke-virtual {v4, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 53
    .local v0, "inputManager":Landroid/hardware/input/InputManager;
    if-eqz v0, :cond_41

    .line 54
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 55
    .local v2, "uptimeMillis":J
    if-eqz p2, :cond_29

    .line 56
    new-instance v1, Landroid/view/KeyEvent;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/16 v13, 0x101

    move-wide v4, v2

    move/from16 v7, p0

    invoke-direct/range {v1 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 57
    .local v1, "keyEvent":Landroid/view/KeyEvent;
    const/4 v6, 0x0

    invoke-virtual {v0, v1, v6}, Landroid/hardware/input/InputManager;->injectInputEvent(Landroid/view/InputEvent;I)Z

    .line 59
    .end local v1  # "keyEvent":Landroid/view/KeyEvent;
    :cond_29
    if-eqz p1, :cond_41

    .line 60
    new-instance v5, Landroid/view/KeyEvent;

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, -0x1

    const/4 v15, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x101

    move-wide v6, v2

    move-wide v8, v2

    move/from16 v11, p0

    invoke-direct/range {v5 .. v17}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 61
    .local v5, "keyEvent2":Landroid/view/KeyEvent;
    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Landroid/hardware/input/InputManager;->injectInputEvent(Landroid/view/InputEvent;I)Z

    .line 64
    .end local v2  # "uptimeMillis":J
    .end local v5  # "keyEvent2":Landroid/view/KeyEvent;
    :cond_41
    return-void
.end method

.method public static injectKeyEvent(IZZ)V
    .registers 23
    .param p0, "n"  # I
    .param p1, "upEvent"  # Z
    .param p2, "downEvent"  # Z

    .prologue
    .line 17
    const-string v2, "SettingsHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "injectKeyEvent keyCode:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move/from16 v0, p0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 19
    .local v4, "uptimeMillis":J
    if-eqz p2, :cond_39

    .line 20
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v13, 0x0

    const/16 v14, 0x8

    const/16 v15, 0x101

    move-wide v6, v4

    move/from16 v9, p0

    invoke-direct/range {v3 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 21
    .local v3, "keyEvent":Landroid/view/KeyEvent;
    invoke-static {}, Landroid/hardware/input/InputManager;->getInstance()Landroid/hardware/input/InputManager;

    move-result-object v2

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Landroid/hardware/input/InputManager;->injectInputEvent(Landroid/view/InputEvent;I)Z

    .line 23
    .end local v3  # "keyEvent":Landroid/view/KeyEvent;
    :cond_39
    if-eqz p1, :cond_57

    .line 24
    new-instance v7, Landroid/view/KeyEvent;

    const/4 v12, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, -0x1

    const/16 v17, 0x0

    const/16 v18, 0x8

    const/16 v19, 0x101

    move-wide v8, v4

    move-wide v10, v4

    move/from16 v13, p0

    invoke-direct/range {v7 .. v19}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 25
    .local v7, "keyEvent2":Landroid/view/KeyEvent;
    invoke-static {}, Landroid/hardware/input/InputManager;->getInstance()Landroid/hardware/input/InputManager;

    move-result-object v2

    const/4 v6, 0x0

    invoke-virtual {v2, v7, v6}, Landroid/hardware/input/InputManager;->injectInputEvent(Landroid/view/InputEvent;I)Z

    .line 27
    .end local v7  # "keyEvent2":Landroid/view/KeyEvent;
    :cond_57
    return-void
.end method

.method public static isNightMode()Z
    .registers 2

    .prologue
    .line 103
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

.method public static registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 10
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "receiver"  # Landroid/content/BroadcastReceiver;
    .param p2, "filter"  # Landroid/content/IntentFilter;
    .param p3, "string"  # Ljava/lang/String;
    .param p4, "handler"  # Landroid/os/Handler;

    .prologue
    .line 76
    const/4 v0, 0x0

    .line 78
    .local v0, "bool":Z
    :try_start_1
    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {p0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_12

    move-result v2

    if-nez v2, :cond_10

    const/4 v0, 0x1

    .line 83
    :goto_a
    if-eqz v0, :cond_30

    .line 84
    invoke-static {p0, p1, p2, p3, p4}, Landroid/Utils/Utils;->MyRegisterReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)V

    .line 87
    :goto_f
    return-void

    .line 78
    :cond_10
    const/4 v0, 0x0

    goto :goto_a

    .line 80
    :catch_12
    move-exception v1

    .line 81
    .local v1, "e":Ljava/lang/Exception;
    const-class v2, Landroid/Utils/Utils;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "registerReceiverAsUser: not granted "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    .line 86
    .end local v1  # "e":Ljava/lang/Exception;
    :cond_30
    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_f
.end method

.method public static sendBroadcastAsUser(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "intent"  # Landroid/content/Intent;

    .prologue
    .line 35
    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method public static setFieldForSuperClass(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Z
    .registers 13
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "fieldName"  # Ljava/lang/String;
    .param p2, "value"  # Ljava/lang/Object;
    .param p3, "downClass"  # I

    .prologue
    .line 134
    const/4 v4, 0x0

    .line 135
    .local v4, "result":Z
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    .line 136
    .local v5, "superClass":Ljava/lang/Class;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    add-int/lit8 v6, p3, -0x1

    if-ge v1, v6, :cond_17

    .line 137
    if-eqz v5, :cond_14

    .line 138
    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    .line 136
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 141
    :cond_17
    if-eqz v5, :cond_25

    .line 143
    :try_start_19
    invoke-virtual {v5, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 144
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 145
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_24
    .catch Ljava/lang/NoSuchFieldException; {:try_start_19 .. :try_end_24} :catch_26
    .catch Ljava/lang/IllegalAccessException; {:try_start_19 .. :try_end_24} :catch_46

    .line 146
    const/4 v4, 0x1

    .line 153
    .end local v0  # "field":Ljava/lang/reflect/Field;
    :cond_25
    :goto_25
    return v4

    .line 147
    :catch_26
    move-exception v3

    .line 148
    .local v3, "no":Ljava/lang/NoSuchFieldException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "setFieldForSuperClass: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    .line 149
    .end local v3  # "no":Ljava/lang/NoSuchFieldException;
    :catch_46
    move-exception v2

    .line 150
    .local v2, "il":Ljava/lang/IllegalAccessException;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "setFieldForSuperClass: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25
.end method
