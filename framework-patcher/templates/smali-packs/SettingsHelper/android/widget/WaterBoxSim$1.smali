.class Landroid/widget/WaterBoxSim$1;
.super Ljava/lang/Object;
.source "WaterBoxSim.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 620
    iput-object p1, p0, Landroid/widget/WaterBoxSim$1;->this$0:Landroid/widget/WaterBoxSim;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 623
    iget-object v0, p0, Landroid/widget/WaterBoxSim$1;->this$0:Landroid/widget/WaterBoxSim;

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/widget/WaterBoxSim;->onVisibilityChanged(Landroid/view/View;I)V

    .line 624
    return-void
.end method
