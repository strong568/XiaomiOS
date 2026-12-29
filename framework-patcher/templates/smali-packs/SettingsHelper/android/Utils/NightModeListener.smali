.class public abstract Landroid/Utils/NightModeListener;
.super Ljava/lang/Object;
.source "NightModeListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/Utils/NightModeListener$NightModeListenerI;,
        Landroid/Utils/NightModeListener$NightModeChangeListenr;
    }
.end annotation


# static fields
.field private static sNightModeListener:Landroid/Utils/NightModeListener;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Landroid/Utils/NightModeListener;
    .registers 2

    .prologue
    .line 14
    sget-object v0, Landroid/Utils/NightModeListener;->sNightModeListener:Landroid/Utils/NightModeListener;

    if-nez v0, :cond_c

    .line 15
    new-instance v0, Landroid/Utils/NightModeListener$NightModeListenerI;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/Utils/NightModeListener$NightModeListenerI;-><init>(Landroid/Utils/NightModeListener$1;)V

    sput-object v0, Landroid/Utils/NightModeListener;->sNightModeListener:Landroid/Utils/NightModeListener;

    .line 16
    :cond_c
    sget-object v0, Landroid/Utils/NightModeListener;->sNightModeListener:Landroid/Utils/NightModeListener;

    return-object v0
.end method


# virtual methods
.method public abstract removeNightModeChangeListener(Landroid/Utils/NightModeListener$NightModeChangeListenr;)V
.end method

.method public abstract setNightModeChangeListener(Landroid/Utils/NightModeListener$NightModeChangeListenr;)V
.end method
