.class Landroid/Utils/NightModeListener$NightModeListenerI$1;
.super Landroid/database/ContentObserver;
.source "NightModeListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/Utils/NightModeListener$NightModeListenerI;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/Utils/NightModeListener$NightModeListenerI;


# direct methods
.method constructor <init>(Landroid/Utils/NightModeListener$NightModeListenerI;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"  # Landroid/Utils/NightModeListener$NightModeListenerI;
    .param p2, "x0"  # Landroid/os/Handler;

    .prologue
    .line 32
    iput-object p1, p0, Landroid/Utils/NightModeListener$NightModeListenerI$1;->this$0:Landroid/Utils/NightModeListener$NightModeListenerI;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3
    .param p1, "selfChange"  # Z

    .prologue
    .line 34
    iget-object v0, p0, Landroid/Utils/NightModeListener$NightModeListenerI$1;->this$0:Landroid/Utils/NightModeListener$NightModeListenerI;

    invoke-static {v0}, Landroid/Utils/NightModeListener$NightModeListenerI;->access$100(Landroid/Utils/NightModeListener$NightModeListenerI;)V

    .line 35
    return-void
.end method
