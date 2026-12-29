.class Landroid/preference/CustomUpdater$CustomUpdaterI$1;
.super Landroid/content/BroadcastReceiver;
.source "CustomUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/preference/CustomUpdater$CustomUpdaterI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/preference/CustomUpdater$CustomUpdaterI;


# direct methods
.method constructor <init>(Landroid/preference/CustomUpdater$CustomUpdaterI;)V
    .registers 2
    .param p1, "this$0"  # Landroid/preference/CustomUpdater$CustomUpdaterI;

    .prologue
    .line 56
    iput-object p1, p0, Landroid/preference/CustomUpdater$CustomUpdaterI$1;->this$0:Landroid/preference/CustomUpdater$CustomUpdaterI;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    .line 59
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 60
    .local v0, "S":Ljava/lang/String;
    if-eqz v0, :cond_1b

    .line 61
    const-string v1, "my.settings.intent."

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 62
    const-string v1, ".CHANGE"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 63
    iget-object v1, p0, Landroid/preference/CustomUpdater$CustomUpdaterI$1;->this$0:Landroid/preference/CustomUpdater$CustomUpdaterI;

    invoke-static {v1, v0}, Landroid/preference/CustomUpdater$CustomUpdaterI;->access$000(Landroid/preference/CustomUpdater$CustomUpdaterI;Ljava/lang/String;)V

    .line 65
    :cond_1b
    return-void
.end method
