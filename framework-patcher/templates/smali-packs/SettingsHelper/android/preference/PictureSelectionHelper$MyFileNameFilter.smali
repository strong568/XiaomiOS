.class public Landroid/preference/PictureSelectionHelper$MyFileNameFilter;
.super Ljava/lang/Object;
.source "PictureSelectionHelper.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/preference/PictureSelectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MyFileNameFilter"
.end annotation


# instance fields
.field private ext:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "ext2"  # Ljava/lang/String;

    .prologue
    .line 228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 229
    iput-object p1, p0, Landroid/preference/PictureSelectionHelper$MyFileNameFilter;->ext:Ljava/lang/String;

    .line 230
    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 4
    .param p1, "dir"  # Ljava/io/File;
    .param p2, "name"  # Ljava/lang/String;

    .prologue
    .line 233
    iget-object v0, p0, Landroid/preference/PictureSelectionHelper$MyFileNameFilter;->ext:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
