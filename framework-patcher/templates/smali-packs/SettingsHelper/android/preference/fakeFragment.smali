.class public Landroid/preference/fakeFragment;
.super Landroid/app/Fragment;
.source "fakeFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/preference/fakeFragment$OnImageCreatedListener;
    }
.end annotation


# static fields
.field private static mApeX:I

.field private static mApeY:I

.field private static mContext:Landroid/content/Context;

.field private static mHeight:I

.field private static mListener:Landroid/preference/fakeFragment$OnImageCreatedListener;

.field private static mName:Ljava/lang/String;

.field private static mType:Ljava/lang/String;

.field private static mWidth:I


# instance fields
.field private pictureSelectionHelper:Landroid/preference/PictureSelectionHelper;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/preference/fakeFragment$OnImageCreatedListener;
    .registers 1

    .prologue
    .line 10
    sget-object v0, Landroid/preference/fakeFragment;->mListener:Landroid/preference/fakeFragment$OnImageCreatedListener;

    return-object v0
.end method

.method public static fakeFragment(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IIIILandroid/preference/fakeFragment$OnImageCreatedListener;)V
    .registers 8
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "name"  # Ljava/lang/String;
    .param p2, "type"  # Ljava/lang/String;
    .param p3, "apex"  # I
    .param p4, "apey"  # I
    .param p5, "width"  # I
    .param p6, "height"  # I
    .param p7, "listener"  # Landroid/preference/fakeFragment$OnImageCreatedListener;

    .prologue
    .line 19
    sput-object p1, Landroid/preference/fakeFragment;->mName:Ljava/lang/String;

    .line 20
    sput-object p2, Landroid/preference/fakeFragment;->mType:Ljava/lang/String;

    .line 21
    sput p3, Landroid/preference/fakeFragment;->mApeX:I

    .line 22
    sput p4, Landroid/preference/fakeFragment;->mApeY:I

    .line 23
    sput p5, Landroid/preference/fakeFragment;->mWidth:I

    .line 24
    sput p6, Landroid/preference/fakeFragment;->mHeight:I

    .line 25
    sput-object p7, Landroid/preference/fakeFragment;->mListener:Landroid/preference/fakeFragment$OnImageCreatedListener;

    .line 26
    sput-object p0, Landroid/preference/fakeFragment;->mContext:Landroid/content/Context;

    .line 27
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5
    .param p1, "requestCode"  # I
    .param p2, "resultCode"  # I
    .param p3, "data"  # Landroid/content/Intent;

    .prologue
    .line 73
    iget-object v0, p0, Landroid/preference/fakeFragment;->pictureSelectionHelper:Landroid/preference/PictureSelectionHelper;

    invoke-virtual {v0, p1, p2, p3}, Landroid/preference/PictureSelectionHelper;->onActivityResult(IILandroid/content/Intent;)V

    .line 74
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 10
    .param p1, "savedInstanceState"  # Landroid/os/Bundle;

    .prologue
    .line 32
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 33
    new-instance v0, Landroid/preference/fakeFragment$1;

    invoke-direct {v0, p0}, Landroid/preference/fakeFragment$1;-><init>(Landroid/preference/fakeFragment;)V

    iput-object v0, p0, Landroid/preference/fakeFragment;->pictureSelectionHelper:Landroid/preference/PictureSelectionHelper;

    .line 59
    const/4 v3, 0x3

    .line 60
    .local v3, "i":I
    sget-object v0, Landroid/preference/fakeFragment;->mType:Ljava/lang/String;

    const-string v1, "portrait"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 61
    const/4 v3, 0x0

    .line 62
    :cond_16
    sget-object v0, Landroid/preference/fakeFragment;->mType:Ljava/lang/String;

    const-string v1, "landscape"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 63
    const/4 v3, 0x1

    .line 64
    :cond_21
    sget-object v0, Landroid/preference/fakeFragment;->mType:Ljava/lang/String;

    const-string/jumbo v1, "square"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 65
    const/4 v3, 0x2

    .line 66
    :cond_2d
    iget-object v0, p0, Landroid/preference/fakeFragment;->pictureSelectionHelper:Landroid/preference/PictureSelectionHelper;

    sget-object v1, Landroid/preference/fakeFragment;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/preference/fakeFragment;->mName:Ljava/lang/String;

    sget v4, Landroid/preference/fakeFragment;->mApeX:I

    sget v5, Landroid/preference/fakeFragment;->mApeY:I

    sget v6, Landroid/preference/fakeFragment;->mWidth:I

    sget v7, Landroid/preference/fakeFragment;->mHeight:I

    invoke-virtual/range {v0 .. v7}, Landroid/preference/PictureSelectionHelper;->cropImage(Landroid/content/Context;Ljava/lang/String;IIIII)V

    .line 68
    return-void
.end method
