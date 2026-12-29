.class Landroid/widget/WaterBox$2;
.super Ljava/lang/Object;
.source "WaterBox.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 701
    iput-object p1, p0, Landroid/widget/WaterBox$2;->this$0:Landroid/widget/WaterBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 704
    iget-object v0, p0, Landroid/widget/WaterBox$2;->this$0:Landroid/widget/WaterBox;

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/widget/WaterBox;->onVisibilityChanged(Landroid/view/View;I)V

    .line 705
    return-void
.end method
