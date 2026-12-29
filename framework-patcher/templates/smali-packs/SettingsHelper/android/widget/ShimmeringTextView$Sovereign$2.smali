.class Landroid/widget/ShimmeringTextView$Sovereign$2;
.super Ljava/lang/Object;
.source "ShimmeringTextView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/widget/ShimmeringTextView$Sovereign;->updateAll(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/widget/ShimmeringTextView$Sovereign;

.field final synthetic val$colorTextView:Landroid/widget/ShimmeringTextView;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/ShimmeringTextView$Sovereign;Landroid/widget/ShimmeringTextView;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Landroid/widget/ShimmeringTextView$Sovereign$2;->this$0:Landroid/widget/ShimmeringTextView$Sovereign;

    iput-object p2, p0, Landroid/widget/ShimmeringTextView$Sovereign$2;->val$colorTextView:Landroid/widget/ShimmeringTextView;

    iput-object p3, p0, Landroid/widget/ShimmeringTextView$Sovereign$2;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Landroid/widget/ShimmeringTextView$Sovereign$2;->val$colorTextView:Landroid/widget/ShimmeringTextView;

    iget-object v1, p0, Landroid/widget/ShimmeringTextView$Sovereign$2;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ShimmeringTextView;->update(Ljava/lang/String;)V

    return-void
.end method
