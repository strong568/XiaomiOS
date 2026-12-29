.class Landroid/widget/ColorTextView$Sovereign$2;
.super Ljava/lang/Object;
.source "ColorTextView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/widget/ColorTextView$Sovereign;->updateAll(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/widget/ColorTextView$Sovereign;

.field final synthetic val$colorTextView:Landroid/widget/ColorTextView;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/ColorTextView$Sovereign;Landroid/widget/ColorTextView;Ljava/lang/String;)V
    .registers 4
    .param p1, "this$0"  # Landroid/widget/ColorTextView$Sovereign;

    .prologue
    .line 275
    iput-object p1, p0, Landroid/widget/ColorTextView$Sovereign$2;->this$0:Landroid/widget/ColorTextView$Sovereign;

    iput-object p2, p0, Landroid/widget/ColorTextView$Sovereign$2;->val$colorTextView:Landroid/widget/ColorTextView;

    iput-object p3, p0, Landroid/widget/ColorTextView$Sovereign$2;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 278
    iget-object v0, p0, Landroid/widget/ColorTextView$Sovereign$2;->val$colorTextView:Landroid/widget/ColorTextView;

    iget-object v1, p0, Landroid/widget/ColorTextView$Sovereign$2;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ColorTextView;->update(Ljava/lang/String;)V

    .line 279
    return-void
.end method
