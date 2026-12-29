.class Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;
.super Ljava/lang/Object;
.source "XiaomiOSPowerMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->show(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/app/Application;

.field final synthetic val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;


# direct methods
.method constructor <init>(Landroid/app/Application;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;->val$app:Landroid/app/Application;

    iput-object p2, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;->val$app:Landroid/app/Application;

    iget-object v1, p0, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu$1;->val$component:Lcom/android/systemui/globalactions/GlobalActionsComponent;

    # invokes: Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->showOnMainThread(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V
    invoke-static {v0, v1}, Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->access$000(Landroid/content/Context;Lcom/android/systemui/globalactions/GlobalActionsComponent;)V

    .line 81
    return-void
.end method
