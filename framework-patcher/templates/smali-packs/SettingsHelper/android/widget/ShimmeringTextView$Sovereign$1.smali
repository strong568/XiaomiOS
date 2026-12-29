.class Landroid/widget/ShimmeringTextView$Sovereign$1;
.super Landroid/content/BroadcastReceiver;
.source "ShimmeringTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/ShimmeringTextView$Sovereign;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/widget/ShimmeringTextView$Sovereign;


# direct methods
.method constructor <init>(Landroid/widget/ShimmeringTextView$Sovereign;)V
    .registers 2

    iput-object p1, p0, Landroid/widget/ShimmeringTextView$Sovereign$1;->this$0:Landroid/widget/ShimmeringTextView$Sovereign;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "my.settings.intent."

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".CHANGE"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/ShimmeringTextView$Sovereign$1;->this$0:Landroid/widget/ShimmeringTextView$Sovereign;

    invoke-virtual {v1, v0}, Landroid/widget/ShimmeringTextView$Sovereign;->updateAll(Ljava/lang/String;)V

    return-void
.end method
