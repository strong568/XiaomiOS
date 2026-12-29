.class Landroid/widget/WaterBox$1;
.super Landroid/content/BroadcastReceiver;
.source "WaterBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/WaterBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/widget/WaterBox;


# direct methods
.method constructor <init>(Landroid/widget/WaterBox;)V
    .registers 2
    .param p1, "this$0"  # Landroid/widget/WaterBox;

    .prologue
    .line 97
    iput-object p1, p0, Landroid/widget/WaterBox$1;->this$0:Landroid/widget/WaterBox;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    const/4 v5, -0x1

    .line 100
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 101
    const-string v3, "level"

    invoke-virtual {p2, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 102
    .local v0, "rawlevel":I
    const-string v3, "scale"

    invoke-virtual {p2, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 103
    .local v1, "scale":I
    const-string/jumbo v3, "status"

    invoke-virtual {p2, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 104
    .local v2, "status":I
    iget-object v4, p0, Landroid/widget/WaterBox$1;->this$0:Landroid/widget/WaterBox;

    const/4 v3, 0x2

    if-eq v2, v3, :cond_28

    const/4 v3, 0x5

    if-ne v2, v3, :cond_39

    :cond_28
    const/4 v3, 0x1

    :goto_29
    invoke-static {v4, v3}, Landroid/widget/WaterBox;->access$002(Landroid/widget/WaterBox;Z)Z

    .line 107
    if-ltz v0, :cond_38

    if-lez v1, :cond_38

    .line 108
    iget-object v3, p0, Landroid/widget/WaterBox$1;->this$0:Landroid/widget/WaterBox;

    mul-int/lit8 v4, v0, 0x64

    div-int/2addr v4, v1

    invoke-static {v3, v4}, Landroid/widget/WaterBox;->access$100(Landroid/widget/WaterBox;I)V

    .line 113
    .end local v0  # "rawlevel":I
    .end local v1  # "scale":I
    .end local v2  # "status":I
    :cond_38
    :goto_38
    return-void

    .line 104
    .restart local v0  # "rawlevel":I
    .restart local v1  # "scale":I
    .restart local v2  # "status":I
    :cond_39
    const/4 v3, 0x0

    goto :goto_29

    .line 111
    .end local v0  # "rawlevel":I
    .end local v1  # "scale":I
    .end local v2  # "status":I
    :cond_3b
    iget-object v3, p0, Landroid/widget/WaterBox$1;->this$0:Landroid/widget/WaterBox;

    invoke-static {v3}, Landroid/widget/WaterBox;->access$200(Landroid/widget/WaterBox;)V

    goto :goto_38
.end method
