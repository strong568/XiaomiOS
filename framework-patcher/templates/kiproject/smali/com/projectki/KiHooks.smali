.class public final Lcom/projectki/KiHooks;
.super Ljava/lang/Object;
.source "KiHooks.java"

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static enabled(Ljava/lang/String;)Z
    .registers 3
    const-string v0, "1"
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->native_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "0"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    xor-int/lit8 v0, v0, 0x1
    return v0
.end method

.method private static isPhotos()Z
    .registers 3
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_0
    const-string v1, "com.google.android.apps.photos"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
    :cond_0
    const/4 v0, 0x0
    return v0
.end method

.method public static spoofProp(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    if-eqz p0, :cond_null
    const-string v0, "persist.sys.ki.spoofbl"
    invoke-static {v0}, Lcom/projectki/KiHooks;->enabled(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_photos
    const-string v0, "ro.boot.flash.locked"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_1
    const-string v0, "1"
    return-object v0
    :cond_1
    const-string v0, "ro.boot.verifiedbootstate"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_green
    const-string v0, "vendor.boot.verifiedbootstate"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_2
    :cond_green
    const-string v0, "green"
    return-object v0
    :cond_2
    const-string v0, "ro.boot.vbmeta.device_state"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_locked
    const-string v0, "ro.secureboot.lockstate"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_3
    :cond_locked
    const-string v0, "locked"
    return-object v0
    :cond_3
    const-string v0, "ro.boot.warranty_bit"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_zero
    const-string v0, "ro.warranty_bit"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_zero
    const-string v0, "sys.oem_unlock_allowed"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_4
    :cond_zero
    const-string v0, "0"
    return-object v0
    :cond_4
    const-string v0, "ro.boot.veritymode"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_photos
    const-string v0, "enforcing"
    return-object v0
    :cond_photos
    invoke-static {}, Lcom/projectki/KiHooks;->isPhotos()Z
    move-result v0
    if-eqz v0, :cond_null
    const-string v0, "persist.sys.ki.photos"
    invoke-static {v0}, Lcom/projectki/KiHooks;->enabled(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_null
    const-string v0, "ro.product.model"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_pixel
    const-string v0, "ro.product.system.model"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_5
    :cond_pixel
    const-string v0, "Pixel XL"
    return-object v0
    :cond_5
    const-string v0, "ro.build.fingerprint"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_fp
    const-string v0, "ro.system.build.fingerprint"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_null
    :cond_fp
    const-string v0, "google/marlin/marlin:10/QP1A.191005.007.A3/5972272:user/release-keys"
    return-object v0
    :cond_null
    const/4 v0, 0x0
    return-object v0
.end method

.method public static spoofPropBool(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3
    invoke-static {p0}, Lcom/projectki/KiHooks;->spoofProp(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
    :cond_0
    const/4 v0, 0x0
    return-object v0
.end method

.method public static spoofPropInt(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3
    invoke-static {p0}, Lcom/projectki/KiHooks;->spoofProp(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_0
    :try_start
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v0
    return-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall
    :catchall
    move-exception v0
    :cond_0
    const/4 v0, 0x0
    return-object v0
.end method

.method public static spoofPropLong(Ljava/lang/String;)Ljava/lang/Long;
    .registers 3
    invoke-static {p0}, Lcom/projectki/KiHooks;->spoofProp(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_0
    :try_start
    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;
    move-result-object v0
    return-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall
    :catchall
    move-exception v0
    :cond_0
    const/4 v0, 0x0
    return-object v0
.end method

.method public static overrideSystemFeature(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4
    if-eqz p0, :cond_null
    invoke-static {}, Lcom/projectki/KiHooks;->isPhotos()Z
    move-result v0
    if-eqz v0, :cond_null
    const-string v0, "persist.sys.ki.photos"
    invoke-static {v0}, Lcom/projectki/KiHooks;->enabled(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_null
    const-string v0, "com.google.android.feature.PIXEL_"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_true
    const-string v0, "com.google.android.apps.photos."
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_null
    :cond_true
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    return-object v0
    :cond_null
    const/4 v0, 0x0
    return-object v0
.end method

.method public static hideDevSetting(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    if-eqz p0, :cond_null
    const-string v0, "persist.sys.ki.hidedev"
    invoke-static {v0}, Lcom/projectki/KiHooks;->enabled(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_null
    const-string v0, "adb_enabled"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_zero
    const-string v0, "development_settings_enabled"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_zero
    const-string v0, "adb_wifi_enabled"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_null
    :cond_zero
    const-string v0, "0"
    return-object v0
    :cond_null
    const/4 v0, 0x0
    return-object v0
.end method

.method public static onNewApplication(Landroid/content/Context;)V
    .registers 3
    if-eqz p0, :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_0
    const-string v1, "com.google.android.apps.photos"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_0
    const-string v0, "persist.sys.ki.photos"
    invoke-static {v0}, Lcom/projectki/KiHooks;->enabled(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cond_0
    :try_start
    const-string v0, "google"
    sput-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;
    const-string v0, "Google"
    sput-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
    const-string v0, "marlin"
    sput-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    const-string v0, "marlin"
    sput-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;
    const-string v0, "Pixel XL"
    sput-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;
    const-string v0, "marlin"
    sput-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;
    const-string v0, "QP1A.191005.007.A3"
    sput-object v0, Landroid/os/Build;->ID:Ljava/lang/String;
    const-string v0, "google/marlin/marlin:10/QP1A.191005.007.A3/5972272:user/release-keys"
    sput-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;
    :try_end
    .catchall {:try_start .. :try_end} :catchall
    goto :cond_0
    :catchall
    move-exception v0
    :cond_0
    return-void
.end method
