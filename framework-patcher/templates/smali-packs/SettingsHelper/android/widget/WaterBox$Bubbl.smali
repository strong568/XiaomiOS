.class Landroid/widget/WaterBox$Bubbl;
.super Ljava/lang/Object;
.source "WaterBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/WaterBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Bubbl"
.end annotation


# instance fields
.field alpha:F

.field r:F

.field speed:F

.field final synthetic this$0:Landroid/widget/WaterBox;

.field x:F

.field y:F


# direct methods
.method private constructor <init>(Landroid/widget/WaterBox;)V
    .registers 2

    .prologue
    .line 202
    iput-object p1, p0, Landroid/widget/WaterBox$Bubbl;->this$0:Landroid/widget/WaterBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/widget/WaterBox;Landroid/widget/WaterBox$1;)V
    .registers 3
    .param p1, "x0"  # Landroid/widget/WaterBox;
    .param p2, "x1"  # Landroid/widget/WaterBox$1;

    .prologue
    .line 202
    invoke-direct {p0, p1}, Landroid/widget/WaterBox$Bubbl;-><init>(Landroid/widget/WaterBox;)V

    return-void
.end method
