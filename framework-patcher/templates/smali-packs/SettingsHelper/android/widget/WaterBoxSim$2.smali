.class Landroid/widget/WaterBoxSim$2;
.super Landroid/content/BroadcastReceiver;
.source "WaterBoxSim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/WaterBoxSim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/widget/WaterBoxSim;


# direct methods
.method constructor <init>(Landroid/widget/WaterBoxSim;)V
    .registers 2
    .param p1, "this$0"  # Landroid/widget/WaterBoxSim;

    .prologue
    .line 690
    iput-object p1, p0, Landroid/widget/WaterBoxSim$2;->this$0:Landroid/widget/WaterBoxSim;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    .line 693
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 694
    .local v0, "action":Ljava/lang/String;
    if-eqz v0, :cond_1b

    .line 695
    const-string v1, "my.settings.intent.sim_one_color.CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "my.settings.intent.sim_two_color.CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 696
    :cond_16
    iget-object v1, p0, Landroid/widget/WaterBoxSim$2;->this$0:Landroid/widget/WaterBoxSim;

    invoke-static {v1}, Landroid/widget/WaterBoxSim;->access$000(Landroid/widget/WaterBoxSim;)V

    .line 701
    :cond_1b
    :goto_1b
    return-void

    .line 697
    :cond_1c
    const-string v1, "my.settings.intent.sim_level.CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 698
    iget-object v1, p0, Landroid/widget/WaterBoxSim$2;->this$0:Landroid/widget/WaterBoxSim;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sim_level_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/widget/WaterBoxSim$2;->this$0:Landroid/widget/WaterBoxSim;

    invoke-static {v3}, Landroid/widget/WaterBoxSim;->access$100(Landroid/widget/WaterBoxSim;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroid/widget/WaterBoxSim;->access$200(Landroid/widget/WaterBoxSim;F)V

    goto :goto_1b
.end method
