.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dismissAndExec(Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 361
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 365
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    .line 366
    :catchall_6
    move-exception v0

    :goto_7
    nop

    .line 367
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$8;->val$action:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 368
    return-void
.end method
