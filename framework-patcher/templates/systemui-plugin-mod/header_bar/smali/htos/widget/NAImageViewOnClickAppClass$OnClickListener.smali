.class Lhtos/widget/NAImageViewOnClickAppClass$OnClickListener;
.super Ljava/lang/Object;
.source "NAImageViewOnClickAppClass.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhtos/widget/NAImageViewOnClickAppClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "OnClickListener"
.end annotation


# instance fields
.field private final this$0:Lhtos/widget/NAImageViewOnClickAppClass;


# direct methods
.method constructor <init>(Lhtos/widget/NAImageViewOnClickAppClass;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhtos/widget/NAImageViewOnClickAppClass$OnClickListener;->this$0:Lhtos/widget/NAImageViewOnClickAppClass;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lhtos/widget/NAImageViewOnClickAppClass$OnClickListener;->this$0:Lhtos/widget/NAImageViewOnClickAppClass;

    invoke-virtual {v0}, Lhtos/widget/NAImageViewOnClickAppClass;->nabilKlik()V

    return-void
.end method
