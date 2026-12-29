.class Lcom/miui/systemui/mi17/OwnerPrivacyHost$1;
.super Landroid/database/ContentObserver;
.source "OwnerPrivacyHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miui/systemui/mi17/OwnerPrivacyHost;->install(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0
    .param p1, "arg0"    # Landroid/os/Handler;

    .line 87
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1
    .param p1, "self"    # Z

    .line 87
    const-string/jumbo v0, "setting"

    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->-$$Nest$sminvalidate(Ljava/lang/String;)V

    return-void
.end method
