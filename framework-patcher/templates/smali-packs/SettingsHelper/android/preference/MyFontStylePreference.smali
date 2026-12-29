.class public Landroid/preference/MyFontStylePreference;
.super Landroid/preference/DialogPreference;
.source "MyFontStylePreference.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/preference/MyFontStylePreference$LoadFile;,
        Landroid/preference/MyFontStylePreference$FileListAdapter;
    }
.end annotation


# instance fields
.field TAG:Ljava/lang/String;

.field private mAppListAdapter:Landroid/preference/MyFontStylePreference$FileListAdapter;

.field private mContext:Landroid/content/Context;

.field private mIntent:Ljava/lang/String;

.field private mKey:Ljava/lang/String;

.field private mListView:Landroid/widget/ListView;

.field private mLoadFile:Landroid/preference/MyFontStylePreference$LoadFile;

.field private mPath:Ljava/lang/String;

.field private mProgressBar:Landroid/widget/LinearLayout;

.field private mSummary:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "set"  # Landroid/util/AttributeSet;

    .prologue
    const/4 v1, 0x0

    .line 130
    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 30
    const-string v0, "filename"

    iput-object v0, p0, Landroid/preference/MyFontStylePreference;->TAG:Ljava/lang/String;

    .line 131
    iput-object p1, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    .line 132
    const-string v0, "key"

    invoke-interface {p2, v1, v0}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/preference/MyFontStylePreference;->mKey:Ljava/lang/String;

    .line 133
    const-string/jumbo v0, "path"

    invoke-interface {p2, v1, v0}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/preference/MyFontStylePreference;->mPath:Ljava/lang/String;

    .line 134
    const-string v0, "intent"

    invoke-interface {p2, v1, v0}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/preference/MyFontStylePreference;->mIntent:Ljava/lang/String;

    .line 135
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mPath:Ljava/lang/String;

    if-eqz v0, :cond_2a

    .line 136
    invoke-direct {p0}, Landroid/preference/MyFontStylePreference;->initialization()V

    .line 138
    :cond_2a
    return-void
.end method

.method private IDtoID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 203
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private LayoutToID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 207
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$000(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)I
    .registers 3
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Landroid/preference/MyFontStylePreference;->LayoutToID(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$100(Landroid/preference/MyFontStylePreference;)Landroid/content/Context;
    .registers 2
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;

    .prologue
    .line 29
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)I
    .registers 3
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Landroid/preference/MyFontStylePreference;->IDtoID(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$300(Landroid/preference/MyFontStylePreference;Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 3
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Landroid/preference/MyFontStylePreference;->getTypeFase(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Landroid/preference/MyFontStylePreference;)Landroid/preference/MyFontStylePreference$FileListAdapter;
    .registers 2
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;

    .prologue
    .line 29
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mAppListAdapter:Landroid/preference/MyFontStylePreference$FileListAdapter;

    return-object v0
.end method

.method static synthetic access$402(Landroid/preference/MyFontStylePreference;Landroid/preference/MyFontStylePreference$FileListAdapter;)Landroid/preference/MyFontStylePreference$FileListAdapter;
    .registers 2
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;
    .param p1, "x1"  # Landroid/preference/MyFontStylePreference$FileListAdapter;

    .prologue
    .line 29
    iput-object p1, p0, Landroid/preference/MyFontStylePreference;->mAppListAdapter:Landroid/preference/MyFontStylePreference$FileListAdapter;

    return-object p1
.end method

.method static synthetic access$600(Landroid/preference/MyFontStylePreference;)Landroid/widget/LinearLayout;
    .registers 2
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;

    .prologue
    .line 29
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mProgressBar:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$700(Landroid/preference/MyFontStylePreference;)Landroid/widget/ListView;
    .registers 2
    .param p0, "x0"  # Landroid/preference/MyFontStylePreference;

    .prologue
    .line 29
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mListView:Landroid/widget/ListView;

    return-object v0
.end method

.method private createList()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 169
    new-instance v0, Landroid/preference/MyFontStylePreference$LoadFile;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/preference/MyFontStylePreference$LoadFile;-><init>(Landroid/preference/MyFontStylePreference;Landroid/preference/MyFontStylePreference$1;)V

    .line 170
    .local v0, "loadFile":Landroid/preference/MyFontStylePreference$LoadFile;
    iput-object v0, p0, Landroid/preference/MyFontStylePreference;->mLoadFile:Landroid/preference/MyFontStylePreference$LoadFile;

    .line 171
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    iget-object v2, p0, Landroid/preference/MyFontStylePreference;->mPath:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/preference/MyFontStylePreference$LoadFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 172
    iget-object v1, p0, Landroid/preference/MyFontStylePreference;->mProgressBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 173
    return-void
.end method

.method private getTypeFase(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 6
    .param p1, "name"  # Ljava/lang/String;

    .prologue
    .line 89
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 91
    .local v1, "stringBuilder":Ljava/lang/String;
    invoke-static {v1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_16} :catch_18

    move-result-object v2

    .line 94
    .end local v1  # "stringBuilder":Ljava/lang/String;
    :goto_17
    return-object v2

    .line 92
    :catch_18
    move-exception v0

    .line 93
    .local v0, "e":Ljava/lang/RuntimeException;
    iget-object v2, p0, Landroid/preference/MyFontStylePreference;->TAG:Ljava/lang/String;

    const-string v3, "getTypeFase : fonts not found"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    const/4 v2, 0x0

    goto :goto_17
.end method

.method private initialization()V
    .registers 2

    .prologue
    .line 141
    const v0, 0x1090014

    invoke-virtual {p0, v0}, Landroid/preference/MyFontStylePreference;->setDialogLayoutResource(I)V

    .line 142
    return-void
.end method

.method private setSummary()V
    .registers 6

    .prologue
    .line 222
    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mSummary:Landroid/widget/TextView;

    if-nez v3, :cond_5

    .line 241
    :goto_4
    return-void

    .line 224
    :cond_5
    const/4 v0, 0x0

    .line 226
    .local v0, "name":Ljava/lang/String;
    :try_start_6
    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Landroid/preference/MyFontStylePreference;->mKey:Ljava/lang/String;

    invoke-static {v3, v4}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11} :catch_45

    move-result-object v0

    .line 228
    :goto_12
    if-nez v0, :cond_16

    .line 229
    const-string v0, "STANDART"

    .line 230
    :cond_16
    const-string v3, "STANDART"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 231
    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mSummary:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-static {v4}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 232
    invoke-virtual {p0, v0}, Landroid/preference/MyFontStylePreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 234
    :cond_2c
    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mPath:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 235
    .local v1, "name2":Ljava/lang/String;
    invoke-direct {p0, v1}, Landroid/preference/MyFontStylePreference;->getTypeFase(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    .line 236
    .local v2, "typeface":Landroid/graphics/Typeface;
    if-eqz v2, :cond_41

    .line 237
    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mSummary:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 239
    :cond_41
    invoke-virtual {p0, v1}, Landroid/preference/MyFontStylePreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 227
    .end local v1  # "name2":Ljava/lang/String;
    .end local v2  # "typeface":Landroid/graphics/Typeface;
    :catch_45
    move-exception v3

    goto :goto_12
.end method


# virtual methods
.method public StringtoID(Ljava/lang/String;)I
    .registers 5
    .param p1, "mName"  # Ljava/lang/String;

    .prologue
    .line 211
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string/jumbo v1, "string"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected onBindDialogView(Landroid/view/View;)V
    .registers 5
    .param p1, "view"  # Landroid/view/View;

    .prologue
    const/4 v2, 0x0

    .line 155
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onBindDialogView(Landroid/view/View;)V

    .line 156
    const v1, 0x102000a

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Landroid/preference/MyFontStylePreference;->mListView:Landroid/widget/ListView;

    .line 157
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mListView:Landroid/widget/ListView;

    .line 158
    .local v0, "mListView":Landroid/widget/ListView;
    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 159
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    .line 160
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setFadingEdgeLength(I)V

    .line 161
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 162
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 163
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setScrollingCacheEnabled(Z)V

    .line 164
    const-string/jumbo v1, "progressContainer"

    invoke-direct {p0, v1}, Landroid/preference/MyFontStylePreference;->IDtoID(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Landroid/preference/MyFontStylePreference;->mProgressBar:Landroid/widget/LinearLayout;

    .line 165
    invoke-direct {p0}, Landroid/preference/MyFontStylePreference;->createList()V

    .line 166
    return-void
.end method

.method protected onBindView(Landroid/view/View;)V
    .registers 3
    .param p1, "view"  # Landroid/view/View;

    .prologue
    .line 216
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onBindView(Landroid/view/View;)V

    .line 217
    const v0, 0x1020010

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/preference/MyFontStylePreference;->mSummary:Landroid/widget/TextView;

    .line 218
    invoke-direct {p0}, Landroid/preference/MyFontStylePreference;->setSummary()V

    .line 219
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 6
    .param p1, "dialogInterface"  # Landroid/content/DialogInterface;

    .prologue
    const/4 v3, 0x0

    .line 145
    iget-object v0, p0, Landroid/preference/MyFontStylePreference;->mLoadFile:Landroid/preference/MyFontStylePreference$LoadFile;

    .line 146
    .local v0, "loadFile":Landroid/preference/MyFontStylePreference$LoadFile;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/preference/MyFontStylePreference$LoadFile;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v1

    sget-object v2, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v1, v2, :cond_15

    .line 147
    iget-object v1, p0, Landroid/preference/MyFontStylePreference;->mLoadFile:Landroid/preference/MyFontStylePreference$LoadFile;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/preference/MyFontStylePreference$LoadFile;->cancel(Z)Z

    .line 148
    iput-object v3, p0, Landroid/preference/MyFontStylePreference;->mLoadFile:Landroid/preference/MyFontStylePreference$LoadFile;

    .line 150
    :cond_15
    iput-object v3, p0, Landroid/preference/MyFontStylePreference;->mAppListAdapter:Landroid/preference/MyFontStylePreference$FileListAdapter;

    .line 151
    iput-object v3, p0, Landroid/preference/MyFontStylePreference;->mListView:Landroid/widget/ListView;

    .line 152
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 10
    .param p2, "view"  # Landroid/view/View;
    .param p3, "position"  # I
    .param p4, "id"  # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 184
    .local p1, "adapterView":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v2, p0, Landroid/preference/MyFontStylePreference;->mAppListAdapter:Landroid/preference/MyFontStylePreference$FileListAdapter;

    iget-object v2, v2, Landroid/preference/MyFontStylePreference$FileListAdapter;->mList:Ljava/util/List;

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 185
    .local v0, "name":Ljava/lang/String;
    const-string v2, "STANDART"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    .line 186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 188
    :cond_25
    iget-object v2, p0, Landroid/preference/MyFontStylePreference;->mKey:Ljava/lang/String;

    if-eqz v2, :cond_34

    .line 190
    :try_start_29
    iget-object v2, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Landroid/preference/MyFontStylePreference;->mKey:Ljava/lang/String;

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_34} :catch_4d

    .line 194
    :cond_34
    :goto_34
    iget-object v1, p0, Landroid/preference/MyFontStylePreference;->mIntent:Ljava/lang/String;

    .line 195
    .local v1, "str":Ljava/lang/String;
    if-eqz v1, :cond_42

    .line 196
    iget-object v2, p0, Landroid/preference/MyFontStylePreference;->mContext:Landroid/content/Context;

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 198
    :cond_42
    invoke-direct {p0}, Landroid/preference/MyFontStylePreference;->setSummary()V

    .line 199
    invoke-virtual {p0}, Landroid/preference/MyFontStylePreference;->getDialog()Landroid/app/Dialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    .line 200
    return-void

    .line 191
    .end local v1  # "str":Ljava/lang/String;
    :catch_4d
    move-exception v2

    goto :goto_34
.end method

.method protected showDialog(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "bundle"  # Landroid/os/Bundle;

    .prologue
    .line 176
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->showDialog(Landroid/os/Bundle;)V

    .line 177
    invoke-virtual {p0}, Landroid/preference/MyFontStylePreference;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    .line 178
    .local v0, "alertDialog":Landroid/app/AlertDialog;
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 179
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 180
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 181
    return-void
.end method
