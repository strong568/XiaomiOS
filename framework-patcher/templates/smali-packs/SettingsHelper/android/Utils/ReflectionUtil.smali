.class public Landroid/Utils/ReflectionUtil;
.super Ljava/lang/Object;
.source "ReflectionUtil.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFieldFromClass(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 8
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "fieldName"  # Ljava/lang/String;

    .prologue
    .line 75
    const/4 v2, 0x0

    .line 77
    .local v2, "result":Ljava/lang/Object;
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 78
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 79
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_10} :catch_12
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_10} :catch_32

    move-result-object v2

    .line 83
    .end local v0  # "field":Ljava/lang/reflect/Field;
    .end local v2  # "result":Ljava/lang/Object;
    :goto_11
    return-object v2

    .line 80
    .restart local v2  # "result":Ljava/lang/Object;
    :catch_12
    move-exception v1

    .line 81
    .local v1, "no":Ljava/lang/ReflectiveOperationException;
    :goto_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getFieldFromSuperClass: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    .line 80
    .end local v1  # "no":Ljava/lang/ReflectiveOperationException;
    :catch_32
    move-exception v1

    goto :goto_13
.end method

.method public static getFieldFromSuperClass(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;
    .registers 11
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "fieldName"  # Ljava/lang/String;
    .param p2, "downClass"  # I

    .prologue
    .line 57
    const/4 v3, 0x0

    .line 58
    .local v3, "result":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    .line 59
    .local v4, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    add-int/lit8 v5, p2, -0x1

    if-ge v1, v5, :cond_17

    .line 60
    if-eqz v4, :cond_14

    .line 61
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    .line 59
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 63
    :cond_17
    if-eqz v4, :cond_25

    .line 65
    :try_start_19
    invoke-virtual {v4, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 66
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/NoSuchFieldException; {:try_start_19 .. :try_end_24} :catch_26
    .catch Ljava/lang/IllegalAccessException; {:try_start_19 .. :try_end_24} :catch_46

    move-result-object v3

    .line 71
    .end local v0  # "field":Ljava/lang/reflect/Field;
    .end local v3  # "result":Ljava/lang/Object;
    :cond_25
    :goto_25
    return-object v3

    .line 68
    .restart local v3  # "result":Ljava/lang/Object;
    :catch_26
    move-exception v2

    .line 69
    .local v2, "no":Ljava/lang/ReflectiveOperationException;
    :goto_27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getFieldFromSuperClass: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    .line 68
    .end local v2  # "no":Ljava/lang/ReflectiveOperationException;
    :catch_46
    move-exception v2

    goto :goto_27
.end method

.method public static varargs invokeInClass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "metodName"  # Ljava/lang/String;
    .param p2, "field"  # [Ljava/lang/Object;

    .prologue
    .line 88
    const/4 v10, 0x0

    .line 89
    .local v10, "result":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 90
    .local v1, "TAG":Ljava/lang/String;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    .line 91
    .local v11, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    move-object/from16 v0, p2

    array-length v12, v0

    new-array v9, v12, [Ljava/lang/Class;

    .line 92
    .local v9, "parameterTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    .line 93
    .local v3, "i":I
    move-object/from16 v0, p2

    array-length v13, v0

    const/4 v12, 0x0

    :goto_17
    if-ge v12, v13, :cond_26

    aget-object v2, p2, v12

    .line 94
    .local v2, "f":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v9, v3

    .line 95
    add-int/lit8 v3, v3, 0x1

    .line 93
    add-int/lit8 v12, v12, 0x1

    goto :goto_17

    .line 97
    .end local v2  # "f":Ljava/lang/Object;
    :cond_26
    const/4 v6, 0x0

    .line 99
    .local v6, "method":Ljava/lang/reflect/Method;
    :try_start_27
    move-object/from16 v0, p1

    invoke-virtual {v11, v0, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_2c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_27 .. :try_end_2c} :catch_3a

    move-result-object v6

    .line 111
    :cond_2d
    :goto_2d
    if-eqz v6, :cond_39

    .line 113
    const/4 v12, 0x1

    :try_start_30
    invoke-virtual {v6, v12}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 114
    move-object/from16 v0, p2

    invoke-virtual {v6, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_38
    .catch Ljava/lang/IllegalAccessException; {:try_start_30 .. :try_end_38} :catch_6c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_30 .. :try_end_38} :catch_84

    move-result-object v10

    .line 119
    .end local v10  # "result":Ljava/lang/Object;
    :cond_39
    :goto_39
    return-object v10

    .line 101
    .restart local v10  # "result":Ljava/lang/Object;
    :catch_3a
    move-exception v8

    .line 102
    .local v8, "ns":Ljava/lang/NoSuchMethodException;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "runInSuperClass: error "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-virtual {v11}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v7

    .line 104
    .local v7, "methods":[Ljava/lang/reflect/Method;
    array-length v13, v7

    const/4 v12, 0x0

    :goto_57
    if-ge v12, v13, :cond_2d

    aget-object v5, v7, v12

    .line 105
    .local v5, "m":Ljava/lang/reflect/Method;
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_69

    .line 106
    move-object v6, v5

    .line 107
    goto :goto_2d

    .line 104
    :cond_69
    add-int/lit8 v12, v12, 0x1

    goto :goto_57

    .line 115
    .end local v5  # "m":Ljava/lang/reflect/Method;
    .end local v7  # "methods":[Ljava/lang/reflect/Method;
    .end local v8  # "ns":Ljava/lang/NoSuchMethodException;
    :catch_6c
    move-exception v4

    .line 116
    .local v4, "ls":Ljava/lang/ReflectiveOperationException;
    :goto_6d
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "runInSuperClass: error "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    .line 115
    .end local v4  # "ls":Ljava/lang/ReflectiveOperationException;
    :catch_84
    move-exception v4

    goto :goto_6d
.end method

.method public static varargs invokeInSuperClass(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 19
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "metodName"  # Ljava/lang/String;
    .param p2, "downClass"  # I
    .param p3, "field"  # [Ljava/lang/Object;

    .prologue
    .line 123
    const/4 v10, 0x0

    .line 124
    .local v10, "result":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 125
    .local v1, "TAG":Ljava/lang/String;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v11

    .line 126
    .local v11, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_12
    add-int/lit8 v12, p2, -0x1

    if-ge v3, v12, :cond_1f

    .line 127
    if-eqz v11, :cond_1c

    .line 128
    invoke-virtual {v11}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v11

    .line 126
    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 130
    :cond_1f
    if-eqz v11, :cond_4d

    .line 131
    move-object/from16 v0, p3

    array-length v12, v0

    new-array v9, v12, [Ljava/lang/Class;

    .line 132
    .local v9, "parameterTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    .line 133
    move-object/from16 v0, p3

    array-length v13, v0

    const/4 v12, 0x0

    :goto_2b
    if-ge v12, v13, :cond_3a

    aget-object v2, p3, v12

    .line 134
    .local v2, "f":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v9, v3

    .line 135
    add-int/lit8 v3, v3, 0x1

    .line 133
    add-int/lit8 v12, v12, 0x1

    goto :goto_2b

    .line 137
    .end local v2  # "f":Ljava/lang/Object;
    :cond_3a
    const/4 v6, 0x0

    .line 139
    .local v6, "method":Ljava/lang/reflect/Method;
    :try_start_3b
    move-object/from16 v0, p1

    invoke-virtual {v11, v0, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_40
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3b .. :try_end_40} :catch_4e

    move-result-object v6

    .line 151
    :cond_41
    :goto_41
    if-eqz v6, :cond_4d

    .line 153
    const/4 v12, 0x1

    :try_start_44
    invoke-virtual {v6, v12}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 154
    move-object/from16 v0, p3

    invoke-virtual {v6, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4c
    .catch Ljava/lang/IllegalAccessException; {:try_start_44 .. :try_end_4c} :catch_80
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_44 .. :try_end_4c} :catch_98

    move-result-object v10

    .line 160
    .end local v6  # "method":Ljava/lang/reflect/Method;
    .end local v9  # "parameterTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v10  # "result":Ljava/lang/Object;
    :cond_4d
    :goto_4d
    return-object v10

    .line 141
    .restart local v6  # "method":Ljava/lang/reflect/Method;
    .restart local v9  # "parameterTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v10  # "result":Ljava/lang/Object;
    :catch_4e
    move-exception v8

    .line 142
    .local v8, "ns":Ljava/lang/NoSuchMethodException;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "runInSuperClass: error "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-virtual {v11}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v7

    .line 144
    .local v7, "methods":[Ljava/lang/reflect/Method;
    array-length v13, v7

    const/4 v12, 0x0

    :goto_6b
    if-ge v12, v13, :cond_41

    aget-object v5, v7, v12

    .line 145
    .local v5, "m":Ljava/lang/reflect/Method;
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7d

    .line 146
    move-object v6, v5

    .line 147
    goto :goto_41

    .line 144
    :cond_7d
    add-int/lit8 v12, v12, 0x1

    goto :goto_6b

    .line 155
    .end local v5  # "m":Ljava/lang/reflect/Method;
    .end local v7  # "methods":[Ljava/lang/reflect/Method;
    .end local v8  # "ns":Ljava/lang/NoSuchMethodException;
    :catch_80
    move-exception v4

    .line 156
    .local v4, "ls":Ljava/lang/ReflectiveOperationException;
    :goto_81
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "runInSuperClass: error "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    .line 155
    .end local v4  # "ls":Ljava/lang/ReflectiveOperationException;
    :catch_98
    move-exception v4

    goto :goto_81
.end method

.method public static isEnableMethodInSuperClass(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 9
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "methodName"  # Ljava/lang/String;

    .prologue
    .line 11
    const/4 v0, 0x0

    .line 12
    .local v0, "enable":Z
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    .line 13
    .local v3, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eqz v3, :cond_20

    .line 14
    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    .line 15
    .local v2, "methods":[Ljava/lang/reflect/Method;
    array-length v5, v2

    const/4 v4, 0x0

    :goto_11
    if-ge v4, v5, :cond_20

    aget-object v1, v2, v4

    .line 16
    .local v1, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21

    .line 17
    const/4 v0, 0x1

    .line 19
    .end local v0  # "enable":Z
    .end local v1  # "method":Ljava/lang/reflect/Method;
    .end local v2  # "methods":[Ljava/lang/reflect/Method;
    :cond_20
    return v0

    .line 15
    .restart local v0  # "enable":Z
    .restart local v1  # "method":Ljava/lang/reflect/Method;
    .restart local v2  # "methods":[Ljava/lang/reflect/Method;
    :cond_21
    add-int/lit8 v4, v4, 0x1

    goto :goto_11
.end method

.method public static setFieldForClass(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 9
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "fieldName"  # Ljava/lang/String;
    .param p2, "value"  # Ljava/lang/Object;

    .prologue
    .line 23
    const/4 v2, 0x0

    .line 25
    .local v2, "result":Z
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 26
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 27
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_10
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_10} :catch_12
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_10} :catch_32

    .line 28
    const/4 v2, 0x1

    .line 32
    .end local v0  # "field":Ljava/lang/reflect/Field;
    :goto_11
    return v2

    .line 29
    :catch_12
    move-exception v1

    .line 30
    .local v1, "no":Ljava/lang/ReflectiveOperationException;
    :goto_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setFieldForSuperClass: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    .line 29
    .end local v1  # "no":Ljava/lang/ReflectiveOperationException;
    :catch_32
    move-exception v1

    goto :goto_13
.end method

.method public static setFieldForSuperClass(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Z
    .registers 12
    .param p0, "instance"  # Ljava/lang/Object;
    .param p1, "fieldName"  # Ljava/lang/String;
    .param p2, "value"  # Ljava/lang/Object;
    .param p3, "downClass"  # I

    .prologue
    .line 37
    const/4 v3, 0x0

    .line 38
    .local v3, "result":Z
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    .line 39
    .local v4, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    add-int/lit8 v5, p3, -0x1

    if-ge v1, v5, :cond_17

    .line 40
    if-eqz v4, :cond_14

    .line 41
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    .line 39
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 43
    :cond_17
    if-eqz v4, :cond_25

    .line 45
    :try_start_19
    invoke-virtual {v4, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 46
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 47
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_24
    .catch Ljava/lang/NoSuchFieldException; {:try_start_19 .. :try_end_24} :catch_26
    .catch Ljava/lang/IllegalAccessException; {:try_start_19 .. :try_end_24} :catch_46

    .line 48
    const/4 v3, 0x1

    .line 53
    .end local v0  # "field":Ljava/lang/reflect/Field;
    :cond_25
    :goto_25
    return v3

    .line 49
    :catch_26
    move-exception v2

    .line 50
    .local v2, "no":Ljava/lang/ReflectiveOperationException;
    :goto_27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "setFieldForSuperClass: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    .line 49
    .end local v2  # "no":Ljava/lang/ReflectiveOperationException;
    :catch_46
    move-exception v2

    goto :goto_27
.end method
