.class Landroid/preference/MyFontStylePreference$LoadFile;
.super Landroid/os/AsyncTask;
.source "MyFontStylePreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/preference/MyFontStylePreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadFile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/util/List",
        "<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/preference/MyFontStylePreference;


# direct methods
.method private constructor <init>(Landroid/preference/MyFontStylePreference;)V
    .registers 2

    .prologue
    .line 99
    iput-object p1, p0, Landroid/preference/MyFontStylePreference$LoadFile;->this$0:Landroid/preference/MyFontStylePreference;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 100
    return-void
.end method

.method synthetic constructor <init>(Landroid/preference/MyFontStylePreference;Landroid/preference/MyFontStylePreference$1;)V
    .registers 3
    .param p1, "x0"  # Landroid/preference/MyFontStylePreference;
    .param p2, "x1"  # Landroid/preference/MyFontStylePreference$1;

    .prologue
    .line 98
    invoke-direct {p0, p1}, Landroid/preference/MyFontStylePreference$LoadFile;-><init>(Landroid/preference/MyFontStylePreference;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 98
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/preference/MyFontStylePreference$LoadFile;->doInBackground([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .param p1, "strings"  # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 103
    const/4 v1, 0x0

    .line 104
    .local v1, "i":I
    new-instance v0, Ljava/io/File;

    const/4 v5, 0x0

    aget-object v5, p1, v5

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 105
    .local v0, "file":Ljava/io/File;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .local v3, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2c

    .line 107
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 108
    .local v4, "listFiles":[Ljava/io/File;
    if-eqz v4, :cond_2c

    array-length v5, v4

    if-lez v5, :cond_2c

    .line 109
    array-length v2, v4

    .line 110
    .local v2, "length":I
    :goto_1e
    if-ge v1, v2, :cond_2c

    .line 111
    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 116
    .end local v2  # "length":I
    .end local v4  # "listFiles":[Ljava/io/File;
    :cond_2c
    return-object v3
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 98
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Landroid/preference/MyFontStylePreference$LoadFile;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 120
    .local p1, "strings":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 121
    const/4 v1, 0x0

    const-string v2, "STANDART"

    invoke-interface {p1, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 122
    iget-object v0, p0, Landroid/preference/MyFontStylePreference$LoadFile;->this$0:Landroid/preference/MyFontStylePreference;

    .line 123
    .local v0, "myFontStylePreference":Landroid/preference/MyFontStylePreference;
    new-instance v1, Landroid/preference/MyFontStylePreference$FileListAdapter;

    iget-object v2, p0, Landroid/preference/MyFontStylePreference$LoadFile;->this$0:Landroid/preference/MyFontStylePreference;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, v3}, Landroid/preference/MyFontStylePreference$FileListAdapter;-><init>(Landroid/preference/MyFontStylePreference;Ljava/util/List;Landroid/preference/MyFontStylePreference$1;)V

    invoke-static {v0, v1}, Landroid/preference/MyFontStylePreference;->access$402(Landroid/preference/MyFontStylePreference;Landroid/preference/MyFontStylePreference$FileListAdapter;)Landroid/preference/MyFontStylePreference$FileListAdapter;

    .line 124
    iget-object v1, p0, Landroid/preference/MyFontStylePreference$LoadFile;->this$0:Landroid/preference/MyFontStylePreference;

    invoke-static {v1}, Landroid/preference/MyFontStylePreference;->access$600(Landroid/preference/MyFontStylePreference;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 125
    iget-object v1, p0, Landroid/preference/MyFontStylePreference$LoadFile;->this$0:Landroid/preference/MyFontStylePreference;

    invoke-static {v1}, Landroid/preference/MyFontStylePreference;->access$700(Landroid/preference/MyFontStylePreference;)Landroid/widget/ListView;

    move-result-object v1

    iget-object v2, p0, Landroid/preference/MyFontStylePreference$LoadFile;->this$0:Landroid/preference/MyFontStylePreference;

    invoke-static {v2}, Landroid/preference/MyFontStylePreference;->access$400(Landroid/preference/MyFontStylePreference;)Landroid/preference/MyFontStylePreference$FileListAdapter;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 126
    return-void
.end method
