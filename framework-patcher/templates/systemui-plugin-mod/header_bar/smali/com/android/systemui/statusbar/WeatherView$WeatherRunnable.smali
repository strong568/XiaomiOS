.class Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/statusbar/WeatherView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WeatherRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/statusbar/WeatherView;


# direct methods
.method private constructor <init>(Lcom/android/systemui/statusbar/WeatherView;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/statusbar/WeatherView;Lcom/android/systemui/statusbar/WeatherView$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;-><init>(Lcom/android/systemui/statusbar/WeatherView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, ""

    const/16 v1, 0x64

    :try_start_0
    iget-object v2, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v2}, Lcom/android/systemui/statusbar/WeatherView;->access$500(Lcom/android/systemui/statusbar/WeatherView;)V

    invoke-static {v2}, Lcom/android/systemui/statusbar/WeatherView;->access$200(Lcom/android/systemui/statusbar/WeatherView;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {}, Lcom/android/systemui/statusbar/WeatherView;->access$100()Landroid/net/Uri;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v3, "city_name"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v3, ""

    const-string v4, "description"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "temperature"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v2

    goto :goto_1

    :catch_0
    move-exception v2

    :try_start_1
    iget-object v3, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v3}, Lcom/android/systemui/statusbar/WeatherView;->access$300(Lcom/android/systemui/statusbar/WeatherView;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v3

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_2
    iget-object v3, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v3}, Lcom/android/systemui/statusbar/WeatherView;->access$300(Lcom/android/systemui/statusbar/WeatherView;)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, v3

    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v2}, Lcom/android/systemui/statusbar/WeatherView;->access$400(Lcom/android/systemui/statusbar/WeatherView;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    iput v1, v2, Landroid/os/Message;->what:I

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v1}, Lcom/android/systemui/statusbar/WeatherView;->access$400(Lcom/android/systemui/statusbar/WeatherView;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    nop

    return-void

    :goto_1
    iget-object v3, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v3}, Lcom/android/systemui/statusbar/WeatherView;->access$400(Lcom/android/systemui/statusbar/WeatherView;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v3

    iput v1, v3, Landroid/os/Message;->what:I

    iput-object v0, v3, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/android/systemui/statusbar/WeatherView$WeatherRunnable;->this$0:Lcom/android/systemui/statusbar/WeatherView;

    invoke-static {v1}, Lcom/android/systemui/statusbar/WeatherView;->access$400(Lcom/android/systemui/statusbar/WeatherView;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    throw v2
.end method
