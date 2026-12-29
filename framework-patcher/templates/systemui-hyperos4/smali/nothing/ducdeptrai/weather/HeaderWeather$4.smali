.class Lnothing/ducdeptrai/weather/HeaderWeather$4;
.super Ljava/lang/Object;
.source "HeaderWeather.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnothing/ducdeptrai/weather/HeaderWeather;->startQuery()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cr:Landroid/content/ContentResolver;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 170
    iput-object p1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4;->val$cr:Landroid/content/ContentResolver;

    iput-object p2, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 172
    .line 175
    :try_start_0
    iget-object v0, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4;->val$cr:Landroid/content/ContentResolver;

    iget-object v1, p0, Lnothing/ducdeptrai/weather/HeaderWeather$4;->val$uri:Landroid/net/Uri;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "city_name"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "description"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "temperature"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "temperature_unit"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 177
    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 178
    new-instance v0, Lnothing/ducdeptrai/weather/HeaderWeather$Info;

    invoke-direct {v0}, Lnothing/ducdeptrai/weather/HeaderWeather$Info;-><init>()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 179
    :try_start_2
    const-string v2, "city_name"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->city:Ljava/lang/String;

    .line 180
    const-string v2, "description"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->desc:Ljava/lang/String;

    .line 181
    const-string v2, "temperature"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v0, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->temp:I

    .line 182
    const-string v2, "temperature_unit"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v0, Lnothing/ducdeptrai/weather/HeaderWeather$Info;->unit:I
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 186
    :goto_0
    if-eqz v1, :cond_0

    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    .line 189
    :cond_0
    :goto_1
    invoke-static {}, Lnothing/ducdeptrai/weather/HeaderWeather;->access$500()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lnothing/ducdeptrai/weather/HeaderWeather$4$1;

    invoke-direct {v2, p0, v0}, Lnothing/ducdeptrai/weather/HeaderWeather$4$1;-><init>(Lnothing/ducdeptrai/weather/HeaderWeather$4;Lnothing/ducdeptrai/weather/HeaderWeather$Info;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 192
    return-void

    .line 184
    :catch_0
    move-exception v0

    move-object v1, v6

    move-object v0, v6

    .line 186
    :goto_2
    if-eqz v1, :cond_0

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v1, v6

    :goto_3
    if-eqz v1, :cond_1

    :try_start_5
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_3

    .line 187
    :cond_1
    :goto_4
    throw v0

    .line 186
    :catch_2
    move-exception v1

    goto :goto_1

    :catch_3
    move-exception v1

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_3

    .line 184
    :catch_4
    move-exception v0

    move-object v0, v6

    goto :goto_2

    :catch_5
    move-exception v2

    goto :goto_2

    :cond_2
    move-object v0, v6

    goto :goto_0
.end method
