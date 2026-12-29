.class Landroid/preference/MyFontStylePreference$FileListAdapter;
.super Landroid/widget/BaseAdapter;
.source "MyFontStylePreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/preference/MyFontStylePreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileListAdapter"
.end annotation


# instance fields
.field mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Landroid/preference/MyFontStylePreference;


# direct methods
.method private constructor <init>(Landroid/preference/MyFontStylePreference;Ljava/util/List;)V
    .registers 3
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
    .line 45
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->this$0:Landroid/preference/MyFontStylePreference;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 46
    iput-object p2, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->mList:Ljava/util/List;

    .line 47
    return-void
.end method

.method synthetic constructor <init>(Landroid/preference/MyFontStylePreference;Ljava/util/List;Landroid/preference/MyFontStylePreference$1;)V
    .registers 4
    .param p1, "x0"  # Landroid/preference/MyFontStylePreference;
    .param p2, "x1"  # Ljava/util/List;
    .param p3, "x2"  # Landroid/preference/MyFontStylePreference$1;

    .prologue
    .line 42
    invoke-direct {p0, p1, p2}, Landroid/preference/MyFontStylePreference$FileListAdapter;-><init>(Landroid/preference/MyFontStylePreference;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 3

    .prologue
    .line 50
    iget-object v0, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->mList:Ljava/util/List;

    .line 51
    .local v0, "list":Ljava/util/List;
    if-eqz v0, :cond_9

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    :goto_8
    return v1

    :cond_9
    const/4 v1, 0x0

    goto :goto_8
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 4
    .param p1, "position"  # I

    .prologue
    .line 55
    iget-object v0, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->mList:Ljava/util/List;

    .line 56
    .local v0, "list":Ljava/util/List;
    if-eqz v0, :cond_b

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_a
    return-object v1

    :cond_b
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public getItemId(I)J
    .registers 4
    .param p1, "position"  # I

    .prologue
    .line 60
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10
    .param p1, "position"  # I
    .param p2, "convertView"  # Landroid/view/View;
    .param p3, "parent"  # Landroid/view/ViewGroup;

    .prologue
    .line 64
    if-nez p2, :cond_1a

    .line 65
    iget-object v3, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->this$0:Landroid/preference/MyFontStylePreference;

    invoke-static {v3}, Landroid/preference/MyFontStylePreference;->access$100(Landroid/preference/MyFontStylePreference;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    iget-object v4, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->this$0:Landroid/preference/MyFontStylePreference;

    const-string/jumbo v5, "simple_list_item_2"

    invoke-static {v4, v5}, Landroid/preference/MyFontStylePreference;->access$000(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, p3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 67
    :cond_1a
    iget-object v3, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->mList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 68
    .local v1, "s":Ljava/lang/String;
    iget-object v3, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->this$0:Landroid/preference/MyFontStylePreference;

    const-string/jumbo v4, "text1"

    invoke-static {v3, v4}, Landroid/preference/MyFontStylePreference;->access$200(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v3, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->this$0:Landroid/preference/MyFontStylePreference;

    const-string/jumbo v4, "text2"

    invoke-static {v3, v4}, Landroid/preference/MyFontStylePreference;->access$200(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 70
    .local v0, "mPrimer":Landroid/widget/TextView;
    const-string v3, "STANDART"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 71
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    const/4 v3, 0x1

    invoke-static {v3}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 80
    :cond_56
    :goto_56
    const/high16 v3, 0x41600000  # 14.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 81
    return-object p2

    .line 74
    :cond_5c
    const-string v3, "Font semple! Образец шрифта 123"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v4, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->this$0:Landroid/preference/MyFontStylePreference;

    iget-object v3, p0, Landroid/preference/MyFontStylePreference$FileListAdapter;->mList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v4, v3}, Landroid/preference/MyFontStylePreference;->access$300(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    .line 76
    .local v2, "typeface":Landroid/graphics/Typeface;
    if-eqz v2, :cond_56

    .line 77
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_56
.end method
