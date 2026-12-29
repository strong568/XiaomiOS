.class Lcom/android/server/display/AutoBrightnessMinRangeController$1;
.super Ljava/lang/Object;
.source "AutoBrightnessMinRangeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/AutoBrightnessMinRangeController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field synthetic this$0:Lcom/android/server/display/AutoBrightnessMinRangeController;


# direct methods
.method constructor <init>(Lcom/android/server/display/AutoBrightnessMinRangeController;)V
    .registers 2
    .param p1, "this$0"  # Lcom/android/server/display/AutoBrightnessMinRangeController;

    .prologue
    .line 15
    iput-object p1, p0, Lcom/android/server/display/AutoBrightnessMinRangeController$1;->this$0:Lcom/android/server/display/AutoBrightnessMinRangeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 18
    iget-object v0, p0, Lcom/android/server/display/AutoBrightnessMinRangeController$1;->this$0:Lcom/android/server/display/AutoBrightnessMinRangeController;

    invoke-virtual {v0}, Lcom/android/server/display/AutoBrightnessMinRangeController;->updateMinValue()V

    .line 19
    return-void
.end method
