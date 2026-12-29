.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->showOnMainThread(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$root:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/widget/FrameLayout;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;->val$root:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 141
    iget-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;->val$dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$2;->val$root:Landroid/widget/FrameLayout;

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->dismissAnimated(Landroid/app/Dialog;Landroid/view/View;)V
    invoke-static {p1, v0}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$100(Landroid/app/Dialog;Landroid/view/View;)V

    .line 142
    return-void
.end method
