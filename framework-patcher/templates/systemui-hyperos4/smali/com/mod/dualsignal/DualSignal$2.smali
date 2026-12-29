.class Lcom/mod/dualsignal/DualSignal$2;
.super Landroid/database/ContentObserver;
.source "DualSignal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mod/dualsignal/DualSignal;->ensureObserver(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cr:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .locals 0

    .prologue
    .line 93
    iput-object p2, p0, Lcom/mod/dualsignal/DualSignal$2;->val$cr:Landroid/content/ContentResolver;

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/mod/dualsignal/DualSignal$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal;->access$200(Landroid/content/ContentResolver;)Z

    move-result v0

    invoke-static {v0}, Lcom/mod/dualsignal/DualSignal;->access$102(Z)Z

    .line 96
    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->refreshAll()V

    .line 97
    return-void
.end method
