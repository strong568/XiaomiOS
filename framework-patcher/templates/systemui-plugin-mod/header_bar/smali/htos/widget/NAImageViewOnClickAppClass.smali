.class public Lhtos/widget/NAImageViewOnClickAppClass;
.super Landroid/widget/ImageView;
.source "NAImageViewOnClickAppClass.java"


# instance fields
.field nabilaba_app:Ljava/lang/String;

.field nabilaba_class:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 1
    new-instance v1, Ljava/lang/String;

    const-string v3, "bmFiaWxhYmFfdG9hcHA="

    invoke-static {v3, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([B)V

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lhtos/widget/NAImageViewOnClickAppClass;->nabilaba_app:Ljava/lang/String;

    .line 2
    new-instance v1, Ljava/lang/String;

    const-string v3, "bmFiaWxhYmFfdG9jbGFzcw=="

    invoke-static {v3, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([B)V

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lhtos/widget/NAImageViewOnClickAppClass;->nabilaba_class:Ljava/lang/String;

    new-instance v0, Lhtos/widget/NAImageViewOnClickAppClass$OnClickListener;

    invoke-direct {v0, p0}, Lhtos/widget/NAImageViewOnClickAppClass$OnClickListener;-><init>(Lhtos/widget/NAImageViewOnClickAppClass;)V

    invoke-virtual {p0, v0}, Lhtos/widget/NAImageViewOnClickAppClass;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public nabilKlik()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lhtos/widget/NAImageViewOnClickAppClass;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v1, "statusbar"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/StatusBarManager;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/app/StatusBarManager;->collapsePanels()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    :try_start_1
    iget-object v1, p0, Lhtos/widget/NAImageViewOnClickAppClass;->nabilaba_app:Ljava/lang/String;

    iget-object v2, p0, Lhtos/widget/NAImageViewOnClickAppClass;->nabilaba_class:Ljava/lang/String;

    if-eqz v1, :cond_2

    const-string v3, "com.systemui.restart"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    if-nez v2, :cond_2

    :cond_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void

    :cond_2
    if-eqz v1, :cond_3

    if-eqz v2, :cond_3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v3, 0x10000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v3, p0, Lhtos/widget/NAImageViewOnClickAppClass;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_3
    return-void
.end method
