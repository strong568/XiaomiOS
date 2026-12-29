.class final Lcom/mod/dualsignal/DualSignal$Dark;
.super Ljava/lang/Object;
.source "DualSignal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mod/dualsignal/DualSignal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Dark"
.end annotation


# instance fields
.field final color:I

.field final light:Z

.field final useTint:Z


# direct methods
.method constructor <init>(ZZI)V
    .locals 0

    .prologue
    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/mod/dualsignal/DualSignal$Dark;->useTint:Z

    iput-boolean p2, p0, Lcom/mod/dualsignal/DualSignal$Dark;->light:Z

    iput p3, p0, Lcom/mod/dualsignal/DualSignal$Dark;->color:I

    return-void
.end method
