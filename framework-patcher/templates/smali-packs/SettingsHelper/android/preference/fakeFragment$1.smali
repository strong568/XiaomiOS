.class Landroid/preference/fakeFragment$1;
.super Landroid/preference/PictureSelectionHelper;
.source "fakeFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/preference/fakeFragment;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/preference/fakeFragment;


# direct methods
.method constructor <init>(Landroid/preference/fakeFragment;)V
    .registers 2
    .param p1, "this$0"  # Landroid/preference/fakeFragment;

    .prologue
    .line 33
    iput-object p1, p0, Landroid/preference/fakeFragment$1;->this$0:Landroid/preference/fakeFragment;

    invoke-direct {p0}, Landroid/preference/PictureSelectionHelper;-><init>()V

    return-void
.end method


# virtual methods
.method goCropImage(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"  # Landroid/content/Intent;

    .prologue
    .line 53
    :try_start_0
    iget-object v1, p0, Landroid/preference/fakeFragment$1;->this$0:Landroid/preference/fakeFragment;

    const/4 v2, 0x2

    invoke-virtual {v1, p1, v2}, Landroid/preference/fakeFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_6
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    .line 57
    :goto_6
    return-void

    .line 54
    :catch_7
    move-exception v0

    .line 55
    .local v0, "anfe":Landroid/content/ActivityNotFoundException;
    invoke-virtual {p0}, Landroid/preference/fakeFragment$1;->cropNotFound()V

    goto :goto_6
.end method

.method goSelectImage(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"  # Landroid/content/Intent;

    .prologue
    .line 44
    :try_start_0
    iget-object v1, p0, Landroid/preference/fakeFragment$1;->this$0:Landroid/preference/fakeFragment;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Landroid/preference/fakeFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_6
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    .line 48
    :goto_6
    return-void

    .line 45
    :catch_7
    move-exception v0

    .line 46
    .local v0, "anfe":Landroid/content/ActivityNotFoundException;
    invoke-virtual {p0}, Landroid/preference/fakeFragment$1;->cameraNotFound()V

    goto :goto_6
.end method

.method onResult(Z)V
    .registers 3
    .param p1, "result"  # Z

    .prologue
    .line 36
    invoke-static {}, Landroid/preference/fakeFragment;->access$000()Landroid/preference/fakeFragment$OnImageCreatedListener;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 37
    invoke-static {}, Landroid/preference/fakeFragment;->access$000()Landroid/preference/fakeFragment$OnImageCreatedListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/preference/fakeFragment$OnImageCreatedListener;->onImageCreated(Z)V

    .line 39
    :cond_d
    return-void
.end method
