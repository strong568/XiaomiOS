.class Landroid/widget/ColorTextView$Sovereign;
.super Ljava/lang/Object;
.source "ColorTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/ColorTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Sovereign"
.end annotation


# instance fields
.field private intentFilter:Landroid/content/IntentFilter;

.field private final mAttachedViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/widget/ColorTextView;",
            ">;"
        }
    .end annotation
.end field

.field private mHandler:Landroid/os/Handler;

.field private final mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method private constructor <init>()V
    .registers 2

    .prologue
    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    .line 198
    new-instance v0, Landroid/widget/ColorTextView$Sovereign$1;

    invoke-direct {v0, p0}, Landroid/widget/ColorTextView$Sovereign$1;-><init>(Landroid/widget/ColorTextView$Sovereign;)V

    iput-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method synthetic constructor <init>(Landroid/widget/ColorTextView$1;)V
    .registers 2
    .param p1, "x0"  # Landroid/widget/ColorTextView$1;

    .prologue
    .line 194
    invoke-direct {p0}, Landroid/widget/ColorTextView$Sovereign;-><init>()V

    return-void
.end method

.method private getColorHandler()Landroid/os/Handler;
    .registers 4

    .prologue
    .line 230
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mHandler:Landroid/os/Handler;

    if-nez v1, :cond_19

    .line 231
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "color_text_view"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 232
    .local v0, "h":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 233
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mHandler:Landroid/os/Handler;

    .line 235
    .end local v0  # "h":Landroid/os/HandlerThread;
    :cond_19
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mHandler:Landroid/os/Handler;

    return-object v1
.end method


# virtual methods
.method public addView(Landroid/widget/ColorTextView;)V
    .registers 7
    .param p1, "param"  # Landroid/widget/ColorTextView;

    .prologue
    .line 216
    iget-object v2, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    monitor-enter v2

    .line 217
    :try_start_3
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    .line 218
    .local v0, "bool":Z
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    if-eqz v0, :cond_2b

    .line 220
    invoke-virtual {p1}, Landroid/widget/ColorTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p1, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Landroid/widget/ColorTextView$Sovereign;->register(Landroid/content/Context;Ljava/lang/String;I)V

    .line 225
    :goto_21
    iget-object v1, p1, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {p1, v1}, Landroid/widget/ColorTextView;->update(Ljava/lang/String;)V

    .line 226
    monitor-exit v2

    .line 227
    return-void

    .line 222
    :cond_2b
    invoke-virtual {p1}, Landroid/widget/ColorTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/ColorTextView$Sovereign;->unregister(Landroid/content/Context;)V

    .line 223
    invoke-virtual {p1}, Landroid/widget/ColorTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p1, Landroid/widget/ColorTextView;->mNameKey:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x1

    invoke-virtual {p0, v1, v3, v4}, Landroid/widget/ColorTextView$Sovereign;->register(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_21

    .line 226
    .end local v0  # "bool":Z
    :catchall_48
    move-exception v1

    monitor-exit v2
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_48

    throw v1
.end method

.method register(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 8
    .param p1, "paramContext"  # Landroid/content/Context;
    .param p2, "key"  # Ljava/lang/String;
    .param p3, "par"  # I

    .prologue
    .line 240
    if-nez p3, :cond_41

    .line 241
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    .line 242
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "my.settings.intent.battery_percent_zoom.CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "my.settings.intent.text_bat_color_0.CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "my.settings.intent.text_bat_color_1.CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 245
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "my.settings.intent.text_bat_color_2.CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "my.settings.intent.text_bat_color_3.CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "my.settings.intent.text_bat_color_4.CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 248
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 249
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 251
    :cond_41
    const-string v0, "none_color"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_67

    .line 252
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "my.settings.intent."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".CHANGE"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 254
    :cond_67
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->mReceiver:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->intentFilter:Landroid/content/IntentFilter;

    const/4 v2, 0x0

    invoke-direct {p0}, Landroid/widget/ColorTextView$Sovereign;->getColorHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-static {p1, v0, v1, v2, v3}, Landroid/Utils/Utils;->registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)V

    .line 256
    return-void
.end method

.method public removeView(Landroid/widget/ColorTextView;)V
    .registers 4
    .param p1, "param"  # Landroid/widget/ColorTextView;

    .prologue
    .line 260
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    monitor-enter v1

    .line 261
    :try_start_3
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 262
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 263
    invoke-virtual {p1}, Landroid/widget/ColorTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ColorTextView$Sovereign;->unregister(Landroid/content/Context;)V

    .line 265
    :cond_1b
    monitor-exit v1

    .line 266
    return-void

    .line 265
    :catchall_1d
    move-exception v0

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method unregister(Landroid/content/Context;)V
    .registers 3
    .param p1, "paramContext"  # Landroid/content/Context;

    .prologue
    .line 269
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 270
    return-void
.end method

.method updateAll(Ljava/lang/String;)V
    .registers 6
    .param p1, "s"  # Ljava/lang/String;

    .prologue
    .line 273
    iget-object v2, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    monitor-enter v2

    .line 274
    :try_start_3
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ColorTextView;

    .line 275
    .local v0, "colorTextView":Landroid/widget/ColorTextView;
    new-instance v3, Landroid/widget/ColorTextView$Sovereign$2;

    invoke-direct {v3, p0, v0, p1}, Landroid/widget/ColorTextView$Sovereign$2;-><init>(Landroid/widget/ColorTextView$Sovereign;Landroid/widget/ColorTextView;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/widget/ColorTextView;->post(Ljava/lang/Runnable;)Z

    goto :goto_9

    .line 282
    .end local v0  # "colorTextView":Landroid/widget/ColorTextView;
    :catchall_1e
    move-exception v1

    monitor-exit v2
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1e

    throw v1

    :cond_21
    :try_start_21
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_1e

    .line 283
    return-void
.end method

.method updateScreenState(Z)V
    .registers 6
    .param p1, "screenOn"  # Z

    .prologue
    .line 285
    iget-object v2, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    monitor-enter v2

    .line 286
    :try_start_3
    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign;->mAttachedViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ColorTextView;

    .line 287
    .local v0, "colorTextView":Landroid/widget/ColorTextView;
    new-instance v3, Landroid/widget/ColorTextView$Sovereign$3;

    invoke-direct {v3, p0, v0, p1}, Landroid/widget/ColorTextView$Sovereign$3;-><init>(Landroid/widget/ColorTextView$Sovereign;Landroid/widget/ColorTextView;Z)V

    invoke-virtual {v0, v3}, Landroid/widget/ColorTextView;->post(Ljava/lang/Runnable;)Z

    goto :goto_9

    .line 294
    .end local v0  # "colorTextView":Landroid/widget/ColorTextView;
    :catchall_1e
    move-exception v1

    monitor-exit v2
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1e

    throw v1

    :cond_21
    :try_start_21
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_1e

    .line 295
    return-void
.end method
