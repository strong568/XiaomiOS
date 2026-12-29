.class public Landroid/Utils/SaveImageHelper;
.super Ljava/lang/Object;
.source "SaveImageHelper.java"


# static fields
.field static TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-string v0, "SaveImageHelper"

    sput-object v0, Landroid/Utils/SaveImageHelper;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs checkDir([Ljava/lang/String;)Z
    .registers 9
    .param p0, "dir"  # [Ljava/lang/String;

    .line 19
    const/4 v0, 0x0

    .line 20
    .local v0, "result":Z
    sget-object v1, Landroid/preference/MiuiPictureSelection/PictureSelectionHelper;->SMALL_PATH:Ljava/lang/String;

    .line 21
    .local v1, "path":Ljava/lang/String;
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_6
    if-ge v4, v2, :cond_3a

    aget-object v5, p0, v4

    .line 22
    .local v5, "str":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 23
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 24
    .local v6, "file":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_35

    invoke-virtual {v6}, Ljava/io/File;->mkdir()Z

    move-result v7

    if-eqz v7, :cond_33

    goto :goto_35

    :cond_33
    move v7, v3

    goto :goto_36

    :cond_35
    :goto_35
    const/4 v7, 0x1

    :goto_36
    move v0, v7

    .line 21
    .end local v5  # "str":Ljava/lang/String;
    .end local v6  # "file":Ljava/io/File;
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 26
    :cond_3a
    return v0
.end method

.method public static checkFile(Ljava/lang/String;)Z
    .registers 6
    .param p0, "str"  # Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 31
    .local v0, "result":Ljava/util/concurrent/atomic/AtomicBoolean;
    :try_start_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Landroid/preference/MiuiPictureSelection/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    const/4 v3, 0x1

    new-array v1, v1, [Ljava/nio/file/FileVisitOption;

    invoke-static {v2, v3, v1}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object v1
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_26} :catch_42

    .line 32
    .local v1, "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :try_start_26
    new-instance v2, Landroid/Utils/-$$Lambda$SaveImageHelper$t2g5mX7PQpKPP7ITu9v_xi8aFhw;

    invoke-direct {v2, v0}, Landroid/Utils/-$$Lambda$SaveImageHelper$t2g5mX7PQpKPP7ITu9v_xi8aFhw;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_34

    .line 37
    if-eqz v1, :cond_33

    :try_start_30
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_42

    .line 39
    .end local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :cond_33
    goto :goto_5b

    .line 31
    .restart local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :catchall_34
    move-exception v2

    .end local v0  # "result":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .end local p0  # "str":Ljava/lang/String;
    :try_start_35
    throw v2
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    .line 37
    .restart local v0  # "result":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .restart local p0  # "str":Ljava/lang/String;
    :catchall_36
    move-exception v3

    if-eqz v1, :cond_41

    :try_start_39
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v4

    :try_start_3e
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0  # "result":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local p0  # "str":Ljava/lang/String;
    :cond_41
    :goto_41
    throw v3
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_42} :catch_42

    .end local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .restart local v0  # "result":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local p0  # "str":Ljava/lang/String;
    :catch_42
    move-exception v1

    .line 38
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Landroid/Utils/SaveImageHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkFile: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .end local v1  # "e":Ljava/lang/Exception;
    :goto_5b
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    return v1
.end method

.method public static deleteAll(Ljava/lang/String;)V
    .registers 5
    .param p0, "str"  # Ljava/lang/String;

    .line 61
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/preference/MiuiPictureSelection/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    const/4 v2, 0x1

    new-array v1, v1, [Ljava/nio/file/FileVisitOption;

    invoke-static {v0, v2, v1}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object v0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_3a

    .line 62
    .local v0, "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :try_start_21
    sget-object v1, Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;->INSTANCE:Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_2c

    .line 67
    if-eqz v0, :cond_2b

    :try_start_28
    invoke-interface {v0}, Ljava/util/stream/Stream;->close()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2b} :catch_3a

    .line 69
    .end local v0  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :cond_2b
    goto :goto_53

    .line 61
    .restart local v0  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :catchall_2c
    move-exception v1

    .end local v0  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .end local p0  # "str":Ljava/lang/String;
    :try_start_2d
    throw v1
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2e

    .line 67
    .restart local v0  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .restart local p0  # "str":Ljava/lang/String;
    :catchall_2e
    move-exception v2

    if-eqz v0, :cond_39

    :try_start_31
    invoke-interface {v0}, Ljava/util/stream/Stream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v3

    :try_start_36
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0  # "str":Ljava/lang/String;
    :cond_39
    :goto_39
    throw v2
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_3a} :catch_3a

    .end local v0  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .restart local p0  # "str":Ljava/lang/String;
    :catch_3a
    move-exception v0

    .line 68
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Landroid/Utils/SaveImageHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deleteAll1: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .end local v0  # "e":Ljava/lang/Exception;
    :goto_53
    return-void
.end method

.method public static getFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p0, "str"  # Ljava/lang/String;

    .line 44
    const-string v0, ""

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 45
    .local v0, "result":[Ljava/lang/String;
    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    aput v3, v2, v3

    .line 46
    .local v2, "i":[I
    :try_start_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/preference/MiuiPictureSelection/PictureSelectionHelper;->PATH:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/String;

    invoke-static {v4, v5}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    new-array v5, v3, [Ljava/nio/file/FileVisitOption;

    invoke-static {v4, v1, v5}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object v1
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_2b} :catch_47

    .line 47
    .local v1, "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :try_start_2b
    new-instance v4, Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;

    invoke-direct {v4, v2, v0}, Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;-><init>([I[Ljava/lang/String;)V

    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_39

    .line 54
    if-eqz v1, :cond_38

    :try_start_35
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_47

    .line 56
    .end local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :cond_38
    goto :goto_60

    .line 46
    .restart local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    :catchall_39
    move-exception v4

    .end local v0  # "result":[Ljava/lang/String;
    .end local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .end local v2  # "i":[I
    .end local p0  # "str":Ljava/lang/String;
    :try_start_3a
    throw v4
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_3b

    .line 54
    .restart local v0  # "result":[Ljava/lang/String;
    .restart local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .restart local v2  # "i":[I
    .restart local p0  # "str":Ljava/lang/String;
    :catchall_3b
    move-exception v5

    if-eqz v1, :cond_46

    :try_start_3e
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v6

    :try_start_43
    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0  # "result":[Ljava/lang/String;
    .end local v2  # "i":[I
    .end local p0  # "str":Ljava/lang/String;
    :cond_46
    :goto_46
    throw v5
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_47} :catch_47

    .end local v1  # "filePathStream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/nio/file/Path;>;"
    .restart local v0  # "result":[Ljava/lang/String;
    .restart local v2  # "i":[I
    .restart local p0  # "str":Ljava/lang/String;
    :catch_47
    move-exception v1

    .line 55
    .local v1, "e":Ljava/lang/Exception;
    sget-object v4, Landroid/Utils/SaveImageHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getFileName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .end local v1  # "e":Ljava/lang/Exception;
    :goto_60
    aget-object v1, v0, v3

    return-object v1
.end method

.method static synthetic lambda$checkFile$0(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/nio/file/Path;)V
    .registers 3
    .param p0, "result"  # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p1, "filePath"  # Ljava/nio/file/Path;

    .line 33
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p1, v0}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 34
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 36
    :cond_d
    return-void
.end method

.method static synthetic lambda$deleteAll$2(Ljava/nio/file/Path;)V
    .registers 3
    .param p0, "filePath"  # Ljava/nio/file/Path;

    .line 63
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 64
    new-instance v0, Ljava/io/File;

    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 66
    :cond_15
    return-void
.end method

.method static synthetic lambda$getFileName$1([I[Ljava/lang/String;Ljava/nio/file/Path;)V
    .registers 6
    .param p0, "i"  # [I
    .param p1, "result"  # [Ljava/lang/String;
    .param p2, "filePath"  # Ljava/nio/file/Path;

    .line 48
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p2, v1}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 49
    aget v1, p0, v0

    if-nez v1, :cond_14

    invoke-interface {p2}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    goto :goto_20

    .line 50
    :cond_14
    new-instance v1, Ljava/io/File;

    invoke-interface {p2}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 51
    :goto_20
    aget v1, p0, v0

    add-int/lit8 v1, v1, 0x1

    aput v1, p0, v0

    .line 53
    :cond_26
    return-void
.end method
