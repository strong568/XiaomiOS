.class public final synthetic Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>([I[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;->f$0:[I

    iput-object p2, p0, Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;->f$0:[I

    iget-object v1, p0, Landroid/Utils/-$$Lambda$SaveImageHelper$oIOnDSE3TIyArGCMuV6rsmFgh8Y;->f$1:[Ljava/lang/String;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, v1, p1}, Landroid/Utils/SaveImageHelper;->lambda$getFileName$1([I[Ljava/lang/String;Ljava/nio/file/Path;)V

    return-void
.end method
